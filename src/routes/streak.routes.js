import express from 'express';
import { verifyToken } from '../middlewares/auth.middleware.js';
import {
  getStreakOverview,
  getStreakWeekly,
  getStreakAchievements,
} from '../controllers/streak.controller.js';

const router = express.Router();

router.use(verifyToken);
router.get('/overview', getStreakOverview);
router.get('/weekly', getStreakWeekly);
router.get('/achievements', getStreakAchievements);

export default router;
