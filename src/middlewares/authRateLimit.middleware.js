import rateLimit from 'express-rate-limit';

const jsonMessage = (message) => (req, res) => {
  res.status(429).json({ success: false, message });
};

export const loginRateLimit = rateLimit({
  windowMs: 15 * 60 * 1000,
  limit: 30,
  standardHeaders: 'draft-8',
  legacyHeaders: false,
  message: jsonMessage('Terlalu banyak percobaan login. Coba lagi dalam 15 menit.'),
});

export const registerRateLimit = rateLimit({
  windowMs: 60 * 60 * 1000,
  limit: 20,
  standardHeaders: 'draft-8',
  legacyHeaders: false,
  message: jsonMessage('Terlalu banyak percobaan registrasi. Coba lagi nanti.'),
});

export const passwordRateLimit = rateLimit({
  windowMs: 15 * 60 * 1000,
  limit: 15,
  standardHeaders: 'draft-8',
  legacyHeaders: false,
  message: jsonMessage('Terlalu banyak permintaan reset password. Coba lagi dalam 15 menit.'),
});

export const changePasswordRateLimit = rateLimit({
  windowMs: 15 * 60 * 1000,
  limit: 20,
  standardHeaders: 'draft-8',
  legacyHeaders: false,
  message: jsonMessage('Terlalu banyak percobaan ubah password. Coba lagi dalam 15 menit.'),
});
