import express from 'express';
import {
  register,
  login,
  loginWithGoogle,
  linkGoogleAccount,
  me,
  requestPasswordReset,
  resetPassword,
} from '../controllers/auth.controller.js';
import { verifyToken } from '../middlewares/auth.middleware.js';

const router = express.Router();

const requireGooglePopupRequest = (req, res, next) => {
  const allowedOrigin = process.env.CORS_ORIGIN;
  const requestOrigin = req.get('Origin');
  const requestedWith = req.get('X-Requested-With');

  if (!allowedOrigin || allowedOrigin === '*') {
    return res.status(503).json({
      success: false,
      message: 'Login Google belum dikonfigurasi dengan aman.',
    });
  }

  if (requestOrigin !== allowedOrigin || requestedWith !== 'XMLHttpRequest') {
    return res.status(403).json({
      success: false,
      message: 'Permintaan autentikasi Google tidak valid.',
    });
  }

  return next();
};

router.post('/register', register);
router.post('/login', login);
router.post('/google', requireGooglePopupRequest, loginWithGoogle);
router.post('/google/link', verifyToken, requireGooglePopupRequest, linkGoogleAccount);
router.post('/forgot-password', requestPasswordReset);
router.post('/reset-password', resetPassword);
router.get('/me', verifyToken, me);

export default router;
