export const normalizeOrigin = (value) => String(value || '').trim().replace(/\/+$/, '');

export const parseAllowedOrigins = (raw = process.env.CORS_ORIGIN) => {
  const trimmed = String(raw || '').trim();
  if (!trimmed || trimmed === '*') {
    return { isWildcard: true, origins: [] };
  }

  const origins = trimmed
    .split(',')
    .map(normalizeOrigin)
    .filter(Boolean);

  if (origins.length === 0 || origins.includes('*')) {
    return { isWildcard: true, origins: [] };
  }

  return { isWildcard: false, origins };
};
