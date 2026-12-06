import { getExerciseQuiz, submitExercise } from '../models/exercise.model.js';
import {
  getLatihanCatalogRows,
  getLatihanDailyStatsRow,
  getLatihanPerformanceRows,
} from '../models/latihan-stats.model.js';
import { findUserById } from '../models/user.model.js';
import { httpError, requireNonNegativeInteger, requireUuid } from '../utils/activityValidation.js';

const toQuizConfigDTO = (exercise) => ({
  id: exercise.id,
  title: exercise.title,
  phase: exercise.phase,
  durationSeconds: Number(exercise.duration_minutes) * 60,
  xpReward: exercise.xp_reward === null ? null : Number(exercise.xp_reward),
  formula: {
    title: exercise.formula_title,
    expression: exercise.formula_expression,
  },
  adaptive: exercise.adaptive || null,
  questions: exercise.questions.map((question) => ({
    id: question.id,
    difficulty: question.difficulty,
    points: Number(question.points),
    text: question.text,
    options: question.options,
    visual: question.visual,
  })),
});

const toQuizResultDTO = ({ attempt, answers }) => {
  return {
    attemptId: Number(attempt.id),
    submissionId: attempt.submission_id,
    exerciseId: attempt.exercise_id,
    totalQuestions: Number(attempt.total_questions),
    answeredCount: Number(attempt.answered_count),
    correctCount: Number(attempt.correct_count),
    earnedPoints: Number(attempt.earned_points),
    totalPoints: Number(attempt.total_points),
    accuracyPercent: Number(attempt.accuracy_percent),
    xpEarned: Number(attempt.xp_earned),
    timeSpentSeconds: Number(attempt.time_spent_seconds),
    completedAt: attempt.completed_at,
    review: answers.map((answer) => ({
      number: answer.questionSnapshot?.number ?? null,
      questionId: answer.questionId,
      text: answer.questionSnapshot?.text ?? null,
      points: answer.questionSnapshot?.points ?? 0,
      selectedOption: answer.selectedOption,
      correctOption: answer.questionSnapshot?.correctOption ?? null,
      isCorrect: answer.isCorrect,
      isDoubtful: answer.isDoubtful,
      pointsEarned: answer.pointsEarned,
    })),
  };
};

const requireSessionUser = async (userId) => {
  const user = await findUserById(userId);
  if (!user) throw httpError(401, 'Sesi tidak valid. Silakan login kembali.');
  return user;
};

const toLatihanCatalogDTO = (row) => ({
  id: row.id,
  exerciseType: row.exercise_type,
  topicSlug: row.topic_slug,
  topicLabel: row.topic_label,
  title: row.title,
  description: row.description,
  questionsCount: Number(row.questions_count),
  questionsLabel: row.questions_label,
  durationMinutes: Number(row.duration_minutes),
  xpReward: row.xp_reward === null ? null : Number(row.xp_reward),
  tag: row.tag_label ? { label: row.tag_label, variant: row.tag_variant } : null,
  iconType: row.icon_type,
  phase: row.phase,
  createdAt: row.created_at,
});

export const getLatihanCatalog = async (req, res, next) => {
  try {
    await requireSessionUser(req.user.id);
    const rows = await getLatihanCatalogRows();
    return res.status(200).json({
      success: true,
      data: rows.map(toLatihanCatalogDTO),
    });
  } catch (error) {
    next(error);
  }
};

export const getLatihanDailyStats = async (req, res, next) => {
  try {
    const data = await getLatihanDailyStatsRow(req.user.id);
    return res.status(200).json({ success: true, data });
  } catch (error) {
    next(error);
  }
};

export const getLatihanPerformance = async (req, res, next) => {
  try {
    const data = await getLatihanPerformanceRows(req.user.id);
    return res.status(200).json({ success: true, data });
  } catch (error) {
    next(error);
  }
};

export const getLatihanQuiz = async (req, res, next) => {
  try {
    const exercise = await getExerciseQuiz(req.params.itemId, req.user.id);
    if (!exercise) throw httpError(404, 'Latihan tidak ditemukan atau belum tersedia.');
    return res.status(200).json({ success: true, data: toQuizConfigDTO(exercise) });
  } catch (error) {
    next(error);
  }
};

export const submitLatihanQuiz = async (req, res, next) => {
  try {
    const body = req.body || {};
    const submissionId = requireUuid(body.submissionId);
    const timeSpentSeconds = requireNonNegativeInteger(body.timeSpentSeconds, 'timeSpentSeconds');
    if (!Array.isArray(body.answers)) throw httpError(400, 'answers harus berupa array.');

    const result = await submitExercise({
      userId: req.user.id,
      exerciseId: req.params.itemId,
      submissionId,
      assignmentId: body.assignmentId,
      answers: body.answers,
      timeSpentSeconds,
    });
    return res.status(200).json({ success: true, data: toQuizResultDTO(result) });
  } catch (error) {
    next(error);
  }
};
