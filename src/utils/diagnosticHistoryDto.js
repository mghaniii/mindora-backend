const dateFormatter = new Intl.DateTimeFormat('id-ID', {
  day: 'numeric',
  month: 'long',
  year: 'numeric',
});

const dateTimeFormatter = new Intl.DateTimeFormat('id-ID', {
  day: 'numeric',
  month: 'short',
  year: 'numeric',
  hour: '2-digit',
  minute: '2-digit',
});

const toDate = (value) => {
  if (!value) return null;
  const date = new Date(value);
  return Number.isNaN(date.getTime()) ? null : date;
};

const toPercentage = (value) => {
  const number = Number(value);
  return Number.isFinite(number) ? Math.min(100, Math.max(0, Math.round(number))) : 0;
};

const toReadiness = (score) => {
  if (score >= 90) return 'Sangat Siap';
  if (score >= 80) return 'Siap';
  if (score >= 70) return 'Cukup Siap';
  return 'Perlu Pendampingan';
};

const formatDomainLabel = (value) => {
  const label = String(value || '').trim().toLowerCase();
  return label ? label.charAt(0).toUpperCase() + label.slice(1) : 'Domain tidak diketahui';
};

const toTopicInsight = (row) => row ? ({
  id: row.category,
  label: formatDomainLabel(row.category),
  percent: toPercentage(row.percent),
  correctCount: Number(row.correct_count) || 0,
  answeredCount: Number(row.answered_count) || 0,
  totalQuestions: Number(row.total_questions) || 0,
}) : null;

export const toDiagnosticSummaryDTO = (row, diagnosticDomainRows = []) => {
  if (!row) return null;

  const domains = diagnosticDomainRows
    .map(toTopicInsight)
    .filter(Boolean)
    .sort((a, b) => b.percent - a.percent || a.label.localeCompare(b.label));
  const strength = domains.find((domain) => domain.percent >= 80) || null;
  const weakness = [...domains].reverse().find((domain) => domain.percent < 80) || null;
  const score = toPercentage(row.score);
  const readiness = toReadiness(score);
  const completedAt = toDate(row.created_at);

  return {
    score,
    maxScore: 100,
    readiness,
    phase: 'Fase F',
    levelTitle: readiness,
    totalQuestions: Number(row.total_questions) || 0,
    answeredCount: Number(row.answered_count) || 0,
    correctCount: Number(row.correct_count) || 0,
    timeSpentSeconds: Number(row.total_time_spent_seconds) || 0,
    lastCompletedAt: completedAt ? dateFormatter.format(completedAt) : 'Belum diketahui',
    strength,
    weakness,
    domains,
    recommendation: weakness
      ? {
          label: weakness.label,
          note: `Fokus pada ${weakness.label}: ${weakness.correctCount}/${weakness.totalQuestions} jawaban benar.`,
        }
      : {
          label: domains.length > 0 ? 'Pertahankan capaian' : 'Lengkapi diagnostik',
          note: domains.length > 0
            ? 'Semua domain mencapai minimal 80%. Lanjutkan latihan untuk mempertahankan capaian.'
            : 'Jawaban per domain belum tersedia. Ulangi diagnostik untuk mendapatkan rekomendasi.',
        },
  };
};

export const toTopicMasteryDTO = (rows) => {
  const items = rows.map((row) => {
    const percent = toPercentage(row.percent);
    const needsImprovement = percent < 80;

    return {
      id: row.topic_slug,
      label: row.topic_label,
      percent,
      status: percent >= 90 ? 'Tuntas Mahir' : needsImprovement ? 'Perlu Ditingkatkan' : 'Baik',
      tone: needsImprovement ? 'warning' : 'primary',
    };
  });

  const attemptCount = rows.reduce((total, row) => total + Number(row.attempt_count || 0), 0);

  return {
    standard: 'Standar Capaian Pembelajaran Fase F (Kelas 11 SMA)',
    semester: 'Semester Genap',
    items,
    calibratedNote: attemptCount > 0
      ? `Dihitung dari ${attemptCount} latihan/kuis selesai berdasarkan total jawaban benar.`
      : 'Belum ada latihan/kuis yang selesai.',
  };
};

export const toDiagnosticActivityDTO = (row) => {
  const scoreValue = Number(row.score_value) || 0;
  const scoreMax = Number(row.score_max) || 0;
  const percentage = scoreMax > 0 ? Math.round((scoreValue / scoreMax) * 100) : 0;
  const isDiagnostic = row.source_type === 'diagnostic';
  const isDailyQuiz = row.icon_type === 'kuis-harian';
  const completedAt = toDate(row.finished_at);
  const isStrong = percentage >= 80;

  return {
    id: `${row.source_type}-${row.id}`,
    iconType: row.icon_type,
    title: row.title,
    subtitle: row.subtitle,
    category: row.category,
    scoreLabel: `${scoreValue} / ${scoreMax}`,
    scoreTone: isStrong ? 'primary' : 'muted',
    finishedAt: completedAt ? dateTimeFormatter.format(completedAt) : 'Belum diketahui',
    statusLabel: isStrong ? 'Tuntas' : 'Selesai',
    statusTone: isStrong ? 'primary' : 'neutral',
    actionLabel: isDiagnostic ? 'Lihat Rapor' : isDailyQuiz ? 'Lihat Pembahasan' : 'Lihat Detail',
    actionVariant: isDiagnostic || isDailyQuiz ? 'primary' : 'neutral',
  };
};

export const toDiagnosticActivitiesDTO = ({ items, total, page, pageSize }) => ({
  items: items.map(toDiagnosticActivityDTO),
  total,
  page,
  pageSize,
  totalPages: Math.max(1, Math.ceil(total / pageSize)),
});
