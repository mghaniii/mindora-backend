import pool from '../config/database.js';
import { httpError } from '../utils/activityValidation.js';

const DAILY_QUIZ_SIZE = 10;
const DIFFICULTIES = ['mudah', 'menengah', 'sulit'];
const quizDateFormatter = new Intl.DateTimeFormat('en-CA', {
  timeZone: 'Asia/Jakarta',
  year: 'numeric',
  month: '2-digit',
  day: '2-digit',
});

const asJson = (value) => {
  if (value === null || value === undefined) return null;
  return typeof value === 'string' ? JSON.parse(value) : value;
};

export const getQuizDate = () => {
  const parts = quizDateFormatter.formatToParts(new Date());
  const values = Object.fromEntries(parts.map((part) => [part.type, part.value]));
  return `${values.year}-${values.month}-${values.day}`;
};

const hashString = (value) => {
  let hash = 2166136261;
  for (let index = 0; index < value.length; index += 1) {
    hash ^= value.charCodeAt(index);
    hash = Math.imul(hash, 16777619);
  }
  return hash >>> 0;
};

const stableSort = (items, seed) => [...items].sort((left, right) => {
  const difference = hashString(`${seed}:${left.id}`) - hashString(`${seed}:${right.id}`);
  return difference || String(left.id).localeCompare(String(right.id));
});

const getTopicPerformanceRows = async (userId) => {
  const [rows] = await pool.query(
    `SELECT e.topic_slug, e.topic_label,
            AVG(CASE WHEN answers.selected_option IS NULL THEN 0 ELSE answers.is_correct * 100 END) AS percent,
            COUNT(DISTINCT attempts.id) AS attempt_count
     FROM user_quiz_answers answers
     JOIN user_quiz_attempts attempts ON attempts.id = answers.attempt_id
     JOIN quiz_questions questions ON questions.id = answers.question_id
     JOIN exercises e ON e.id = questions.exercise_id
     WHERE attempts.user_id = ? AND attempts.status = 'completed'
     GROUP BY e.topic_slug, e.topic_label`,
    [userId]
  );
  return rows;
};

const getLatestDiagnosticScore = async (userId) => {
  const [rows] = await pool.query(
    `SELECT score
     FROM diagnostic_history
     WHERE user_id = ?
     ORDER BY created_at DESC, id DESC
     LIMIT 1`,
    [userId]
  );
  return rows[0] ? Number(rows[0].score) : null;
};

const getQuestionBank = async () => {
  const [rows] = await pool.query(
    `SELECT q.id, q.difficulty, e.topic_slug, e.topic_label
     FROM quiz_questions q
     JOIN exercises e ON e.id = q.exercise_id
     WHERE e.is_active = 1 AND e.exercise_type = 'latihan'
     ORDER BY q.id ASC`
  );
  return rows;
};

const getDifficultyTargets = (accuracy) => {
  if (accuracy < 60) return { mudah: 5, menengah: 4, sulit: 1 };
  if (accuracy < 80) return { mudah: 4, menengah: 4, sulit: 2 };
  return { mudah: 3, menengah: 4, sulit: 3 };
};

const countDifficulties = (questions) => Object.fromEntries(
  DIFFICULTIES.map((difficulty) => [
    difficulty,
    questions.filter((question) => question.difficulty === difficulty).length,
  ])
);

const parseAssignment = (row) => {
  if (!row) return null;
  return {
    ...row,
    quiz_date: row.quiz_date instanceof Date ? quizDateFormatter.format(row.quiz_date) : row.quiz_date,
    questionIds: asJson(row.question_ids),
    difficultyMix: asJson(row.difficulty_mix),
  };
};

export const getDailyQuizAssignment = async ({
  userId,
  exerciseId,
  quizDate,
}, executor = pool) => {
  const [rows] = await executor.query(
    `SELECT id, user_id, quiz_date, exercise_id, topic_slug, topic_label,
            question_ids, difficulty_mix, selection_reason
     FROM daily_quiz_assignments
     WHERE user_id = ? AND exercise_id = ? AND quiz_date = ?
     LIMIT 1`,
    [userId, exerciseId, quizDate]
  );
  return parseAssignment(rows[0] || null);
};

export const getDailyQuizAssignmentById = async ({
  assignmentId,
  userId,
  exerciseId,
}, executor = pool) => {
  const [rows] = await executor.query(
    `SELECT id, user_id, quiz_date, exercise_id, topic_slug, topic_label,
            question_ids, difficulty_mix, selection_reason
     FROM daily_quiz_assignments
     WHERE id = ? AND user_id = ? AND exercise_id = ?
     LIMIT 1`,
    [assignmentId, userId, exerciseId]
  );
  return parseAssignment(rows[0] || null);
};

export const buildAdaptiveSelection = ({
  bank,
  performanceRows,
  diagnosticScore,
  dailyTopicSlug,
  seed,
}) => {
  const topicLabels = new Map(bank.map((question) => [question.topic_slug, question.topic_label]));
  const availableTopics = new Set(topicLabels.keys());
  const rankedPerformance = performanceRows
    .filter((row) => availableTopics.has(row.topic_slug))
    .sort((left, right) => (
      Number(left.percent) - Number(right.percent)
      || Number(left.attempt_count) - Number(right.attempt_count)
      || String(left.topic_label).localeCompare(String(right.topic_label))
    ));
  const selectedPerformance = rankedPerformance[0] || null;
  const topicSlug = selectedPerformance?.topic_slug
    || (availableTopics.has(dailyTopicSlug) ? dailyTopicSlug : [...availableTopics][0]);
  const topicLabel = topicLabels.get(topicSlug);
  const accuracy = selectedPerformance
    ? Number(selectedPerformance.percent)
    : (diagnosticScore === null ? 70 : diagnosticScore);
  const targets = getDifficultyTargets(accuracy);
  const sortedBank = stableSort(bank, seed);
  const topicQuestions = sortedBank.filter((question) => question.topic_slug === topicSlug);
  const selected = [];
  const selectedIds = new Set();

  const append = (question) => {
    if (selected.length >= DAILY_QUIZ_SIZE || selectedIds.has(question.id)) return;
    selected.push(question);
    selectedIds.add(question.id);
  };

  DIFFICULTIES.forEach((difficulty) => {
    topicQuestions
      .filter((question) => question.difficulty === difficulty)
      .slice(0, targets[difficulty])
      .forEach(append);

    const deficit = targets[difficulty]
      - selected.filter((question) => question.difficulty === difficulty).length;
    sortedBank
      .filter((question) => question.difficulty === difficulty && !selectedIds.has(question.id))
      .slice(0, Math.max(0, deficit))
      .forEach(append);
  });
  topicQuestions.forEach(append);
  sortedBank.forEach(append);

  const questions = stableSort(selected, `${seed}:order`).slice(0, DAILY_QUIZ_SIZE);
  const selectionReason = selectedPerformance
    ? `Fokus pada ${topicLabel} karena akurasi terendah ${Math.round(accuracy)}%.`
    : diagnosticScore === null
      ? 'Belum ada riwayat; mulai dengan komposisi seimbang.'
      : `Komposisi disesuaikan dengan skor diagnostik ${Math.round(accuracy)}%.`;

  return {
    topicSlug,
    topicLabel,
    questionIds: questions.map((question) => question.id),
    difficultyMix: countDifficulties(questions),
    selectionReason,
  };
};

export const getOrCreateDailyQuizAssignment = async ({
  userId,
  exerciseId,
  topicSlug,
  quizDate = getQuizDate(),
}) => {
  const existing = await getDailyQuizAssignment({ userId, exerciseId, quizDate });
  if (existing) return existing;

  const [bank, performanceRows, diagnosticScore] = await Promise.all([
    getQuestionBank(),
    getTopicPerformanceRows(userId),
    getLatestDiagnosticScore(userId),
  ]);
  if (bank.length === 0) throw httpError(404, 'Bank soal latihan belum tersedia.');

  const selection = buildAdaptiveSelection({
    bank,
    performanceRows,
    diagnosticScore,
    dailyTopicSlug: topicSlug,
    seed: `${quizDate}:${userId}:${exerciseId}`,
  });

  await pool.query(
    `INSERT INTO daily_quiz_assignments
       (user_id, quiz_date, exercise_id, topic_slug, topic_label,
        question_ids, difficulty_mix, selection_reason)
     VALUES (?, ?, ?, ?, ?, ?, ?, ?)
     ON DUPLICATE KEY UPDATE id = LAST_INSERT_ID(id)`,
    [
      userId,
      quizDate,
      exerciseId,
      selection.topicSlug,
      selection.topicLabel,
      JSON.stringify(selection.questionIds),
      JSON.stringify(selection.difficultyMix),
      selection.selectionReason,
    ]
  );

  return getDailyQuizAssignment({ userId, exerciseId, quizDate });
};

export const loadDailyQuizQuestions = async (questionIds, executor = pool) => {
  if (!Array.isArray(questionIds) || questionIds.length === 0) return [];
  const [rows] = await executor.query(
    `SELECT id, question_no, difficulty, points, text, options, correct_option, visual
     FROM quiz_questions
     WHERE id IN (${questionIds.map(() => '?').join(',')})`,
    questionIds
  );
  const questionMap = new Map(rows.map((question) => [question.id, question]));
  return questionIds.map((questionId) => questionMap.get(questionId)).filter(Boolean);
};
