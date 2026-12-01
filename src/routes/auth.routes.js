import express from 'express';
import {
  changePassword,
  forgotPassword,
  login,
  me,
  register,
  resetPassword,
} from '../controllers/auth.controller.js';
import { verifyToken } from '../middlewares/auth.middleware.js';
import {
  changePasswordRateLimit,
  loginRateLimit,
  passwordRateLimit,
  registerRateLimit,
} from '../middlewares/authRateLimit.middleware.js';

const router = express.Router();

router.post('/register', registerRateLimit, register);
router.post('/login', loginRateLimit, login);
router.get('/me', verifyToken, me);
router.post('/change-password', verifyToken, changePasswordRateLimit, changePassword);
router.post('/forgot-password', passwordRateLimit, forgotPassword);
router.post('/reset-password', passwordRateLimit, resetPassword);

export default router;
