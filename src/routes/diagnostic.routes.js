import express from 'express';
import { verifyToken } from '../middlewares/auth.middleware.js';
import { getDiagnosticQuestions, submitDiagnostic } from '../controllers/diagnostic.controller.js';
import {
  getDiagnosticActivities,
  getDiagnosticSummary,
  getDiagnosticTopicMastery,
} from '../controllers/diagnostic-history.controller.js';

const router = express.Router();

router.use(verifyToken);
router.get('/questions', getDiagnosticQuestions);
router.post('/submit', submitDiagnostic);
router.get('/summary', getDiagnosticSummary);
router.get('/topic-mastery', getDiagnosticTopicMastery);
router.get('/activities', getDiagnosticActivities);

export default router;
