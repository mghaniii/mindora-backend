import express from 'express';
import {
  changePassword,
  createPassword,
  linkGoogleAccount,
  login,
  loginWithGoogle,
  logout,
  me,
  register,
  requestPasswordReset,
  resetPassword,
} from '../controllers/auth.controller.js';
import { verifyToken } from '../middlewares/auth.middleware.js';
import {
  changePasswordRateLimit,
  loginRateLimit,
  passwordRateLimit,
  registerRateLimit,
} from '../middlewares/authRateLimit.middleware.js';
import { normalizeOrigin, parseAllowedOrigins } from '../utils/corsOrigin.js';

const router = express.Router();

const requireGooglePopupRequest = (req, res, next) => {
  const { isWildcard, origins } = parseAllowedOrigins();
  const requestOrigin = normalizeOrigin(req.get('Origin'));
  const requestedWith = req.get('X-Requested-With');

  if (isWildcard || origins.length === 0) {
    return res.status(503).json({
      success: false,
      message: 'Login Google belum dikonfigurasi dengan aman.',
    });
  }

  if (!requestOrigin || !origins.includes(requestOrigin) || requestedWith !== 'XMLHttpRequest') {
    return res.status(403).json({
      success: false,
      message: 'Permintaan autentikasi Google tidak valid.',
    });
  }

  return next();
};

router.post('/register', registerRateLimit, register);
router.post('/login', loginRateLimit, login);
router.post('/google', loginRateLimit, requireGooglePopupRequest, loginWithGoogle);
router.post('/google/link', verifyToken, loginRateLimit, requireGooglePopupRequest, linkGoogleAccount);
router.post('/logout', verifyToken, logout);
router.get('/me', verifyToken, me);
router.post('/create-password', verifyToken, changePasswordRateLimit, createPassword);
router.post('/change-password', verifyToken, changePasswordRateLimit, changePassword);
router.post('/forgot-password', passwordRateLimit, requestPasswordReset);
router.post('/reset-password', passwordRateLimit, resetPassword);

export default router;
