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

const toTopicInsight = (row) => ({
  label: row?.topic_label || 'Belum ada data',
  percent: toPercentage(row?.percent),
});

export const toDiagnosticSummaryDTO = (row, topicRows = []) => {
  if (!row) return null;

  const sortedTopics = [...topicRows].sort((a, b) => Number(b.percent) - Number(a.percent));
  const strength = toTopicInsight(sortedTopics[0]);
  const weakness = toTopicInsight(sortedTopics.at(-1));
  const completedAt = toDate(row.created_at);

  return {
    score: toPercentage(row.score),
    maxScore: 100,
    readiness: toReadiness(toPercentage(row.score)),
    phase: 'Fase F',
    levelTitle: row.status_level,
    lastCompletedAt: completedAt ? dateFormatter.format(completedAt) : 'Belum diketahui',
    strength,
    weakness,
    recommendation: {
      label: weakness.label,
      note: sortedTopics.length > 0
        ? `Fokus pada ${weakness.label}`
        : 'Selesaikan latihan untuk mendapatkan rekomendasi.',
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
      ? `Data terkalibrasi otomatis melalui ${attemptCount} latihan adaptif.`
      : 'Belum ada latihan adaptif yang selesai.',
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
