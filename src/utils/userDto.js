export const toUserDTO = (user) => ({
  id: String(user.id),
  name: user.name,
  email: user.email,
  kelas: user.kelas,
  avatar: user.avatar || null,
  bio: user.bio || '',
  dailyGoalTarget: Number(user.daily_goal_target ?? 0),
  dailyGoalMinutes: Number(user.daily_goal_minutes ?? 0),
  reminderEnabled: Boolean(user.reminder_enabled),
  reminderTime: user.reminder_time || '16:00',
  hasCompletedDiagnostic: Boolean(user.has_completed_diagnostic),
});
