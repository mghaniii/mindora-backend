const toNumber = (value) => {
  const number = Number(value);
  return Number.isFinite(number) ? number : 0;
};

const toNonNegativeNumber = (value) => Math.max(0, toNumber(value));

const toPercentage = (value) => Math.min(100, toNonNegativeNumber(value));

const DAY_LABELS = ['Min', 'Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab'];

const MONTH_LABELS = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'];

/**
 * Tanggal "hari ini" menurut server database. Seluruh backend (dashboard,
 * latihan, profil) memakai CURDATE() MySQL sebagai sumber kebenaran hari ini,
 * sehingga streak harus mengikuti tanggal server, bukan zona waktu Node.
 *
 * serverDate membentuk tanggal awal minggu; defaultnya diisi konstanta agar
 * pengujian dapat menyuntik tanggal server yang diketahui.
 */
const buildWeekDates = (serverDate) => {
  const today = serverDate ? new Date(serverDate) : new Date();
  today.setHours(0, 0, 0, 0);

  const dates = [];
  for (let offset = 6; offset >= 0; offset -= 1) {
    const date = new Date(today);
    date.setDate(today.getDate() - offset);
    dates.push(date);
  }
  return { today, dates };
};

const formatRangeLabel = (dates) => {
  if (dates.length === 0) return '';
  const first = dates[0];
  const last = dates[dates.length - 1];
  const pad = (value) => String(value).padStart(2, '0');
  const sameMonth = first.getMonth() === last.getMonth();
  const monthLabel = (date) => `${pad(date.getDate())} ${MONTH_LABELS[date.getMonth()]}`;
  if (first.getTime() === last.getTime()) return monthLabel(first);
  return sameMonth
    ? `${pad(first.getDate())} - ${pad(last.getDate())} ${MONTH_LABELS[first.getMonth()]}`
    : `${monthLabel(first)} - ${monthLabel(last)}`;
};

export const toStreakOverviewDTO = (row, classRows, currentUserId) => {
  if (!row) return null;

  const streakDays = toNonNegativeNumber(row.streak_days);
  const totalMinutes = toNonNegativeNumber(row.daily_goal_minutes);
  const spentMinutes = Math.round(toNonNegativeNumber(row.today_seconds) / 60);
  const remainingMinutes = Math.max(0, totalMinutes - spentMinutes);
  const progressPct = totalMinutes > 0
    ? Math.min(100, Math.round((spentMinutes / totalMinutes) * 100))
    : 0;
  const targetReached = totalMinutes > 0 && spentMinutes >= totalMinutes;

  const weekXp = toNonNegativeNumber(row.week_xp);

  let percentile = 0;
  const peers = classRows.map((peer) => toNonNegativeNumber(peer.week_xp));
  if (peers.length > 1) {
    const behind = peers.filter((xp) => xp < weekXp).length;
    percentile = Math.round((behind / (peers.length - 1)) * 100);
  }

  const headline = targetReached
    ? 'Runtutan Aman & Target Tercapai!'
    : 'Runtutan Aman, Target Hampir Tuntas!';

  const subtext = `Konsistensimu ${streakDays} hari melampaui ${percentile}% pembelajar matematika minggu ini.`;

  return {
    streakDays,
    dailyTarget: {
      spentMinutes,
      totalMinutes,
    },
    remainingMinutes,
    progressPct,
    freezeActive: false,
    freezeCount: 0,
    banner: {
      headline,
      xp: weekXp,
      subtext,
    },
  };
};

export const toStreakWeeklyDTO = (rows, serverDate) => {
  const { today, dates } = buildWeekDates(serverDate);

  const activeDates = new Set(
    rows.map((row) => {
      const date = new Date(row.activity_date);
      date.setHours(0, 0, 0, 0);
      return date.getTime();
    })
  );

  const days = dates.map((date) => {
    const isToday = date.getTime() === today.getTime();
    const active = activeDates.has(date.getTime());
    return {
      dayLabel: DAY_LABELS[date.getDay()],
      date: String(date.getDate()),
      status: isToday ? 'today' : active ? 'active' : 'missed',
    };
  });

  return {
    weekLabel: formatRangeLabel(dates),
    days,
  };
};

const ACHIEVEMENT_TIERS = [
  { targetDays: 7, title: '7 Hari Konsisten', icon: 'medal', description: 'Membentuk kebiasaan belajar harian tanpa bolong.' },
  { targetDays: 14, title: '14 Hari Tangguh', icon: 'trophy', description: 'Ketahanan sinapsis matematika dua pekan penuh.' },
  { targetDays: 21, title: '21 Hari Fokus', icon: 'brain', description: 'Kekuatan neuroplastisitas terstruktur terbentuk alami.' },
  { targetDays: 30, title: '30 Hari Juara', icon: 'crown', description: 'Penguasaan disiplin belajar sebulan penuh.' },
];

export const toStreakAchievementsDTO = (streakDays) => {
  const safeStreakDays = toNonNegativeNumber(streakDays);

  const activeIndex = ACHIEVEMENT_TIERS.findIndex(
    (tier, index) => safeStreakDays >= tier.targetDays
      && (index === ACHIEVEMENT_TIERS.length - 1
        || safeStreakDays < ACHIEVEMENT_TIERS[index + 1].targetDays)
  );

  return ACHIEVEMENT_TIERS.map((tier, index) => {
    const unlocked = safeStreakDays >= tier.targetDays;
    const progressPct = toPercentage(Math.round((safeStreakDays / tier.targetDays) * 100));
    const remainingDays = Math.max(0, tier.targetDays - safeStreakDays);
    const isActive = index === activeIndex;

    return {
      id: `streak-${tier.targetDays}`,
      title: tier.title,
      description: tier.description,
      icon: tier.icon,
      status: unlocked ? (isActive ? 'active' : 'unlocked') : 'locked',
      currentDays: safeStreakDays,
      targetDays: tier.targetDays,
      progressPct: unlocked ? 100 : progressPct,
      remainingDays,
      remainingLabel: unlocked ? null : `Sisa ${remainingDays} hari lagi`,
      achievedLabel: unlocked ? (isActive ? 'Tercapai Hari Ini' : 'Tercapai') : null,
    };
  });
};
