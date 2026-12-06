import express from 'express';
import { verifyToken } from '../middlewares/auth.middleware.js';
import { getProfile, patchPreferences, patchProfile } from '../controllers/profile.controller.js';

const router = express.Router();

router.use(verifyToken);
router.get('/', getProfile);
router.patch('/', patchProfile);
router.patch('/preferences', patchPreferences);

export default router;
