import { verifyToken as verifyJwt } from '../utils/jwtHelper.js';
import { findUserById } from '../models/user.model.js';

export const verifyToken = async (req, res, next) => {
  const header = req.headers.authorization || '';
  const token = header.startsWith('Bearer ') ? header.slice(7) : null;

  if (!token) {
    return res.status(401).json({ success: false, message: 'Token tidak ditemukan. Silakan login.' });
  }

  let payload;
  try {
    payload = verifyJwt(token);
  } catch {
    return res.status(401).json({ success: false, message: 'Token tidak valid atau kedaluwarsa. Silakan login kembali.' });
  }

  try {
    const userId = Number(payload.id);
    const tokenVersion = payload.tv ?? payload.tokenVersion;
    if (!Number.isSafeInteger(userId) || userId <= 0 || !Number.isSafeInteger(tokenVersion)) {
      return res.status(401).json({ success: false, message: 'Sesi tidak valid. Silakan login kembali.' });
    }
    const user = await findUserById(userId);
    if (!user || Number(user.token_version) !== tokenVersion) {
      return res.status(401).json({ success: false, message: 'Sesi tidak valid. Silakan login kembali.' });
    }
    req.user = { id: userId };
    next();
  } catch (error) {
    next(error);
  }
};
