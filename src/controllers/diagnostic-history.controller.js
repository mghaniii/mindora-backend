import {
  DIAGNOSTIC_ACTIVITY_PAGE_SIZE,
  getDiagnosticActivityRows,
  getLatestDiagnosticDomainRows,
  getLatestDiagnosticRow,
  getTopicMasteryRows,
} from '../models/diagnostic-history.model.js';
import {
  toDiagnosticActivitiesDTO,
  toDiagnosticSummaryDTO,
  toTopicMasteryDTO,
} from '../utils/diagnosticHistoryDto.js';
import { httpError } from '../utils/activityValidation.js';

const ACTIVITY_CATEGORIES = new Set([
  'all',
  'Kuis Harian',
  'Tes Diagnostik',
  'Latihan Mandiri',
]);

const parsePage = (value) => {
  if (value === undefined) return 1;
  if (typeof value !== 'string' || !/^[1-9]\d*$/.test(value)) {
    throw httpError(400, 'page harus berupa bilangan bulat positif.');
  }

  const page = Number(value);
  if (!Number.isSafeInteger(page)) {
    throw httpError(400, 'page harus berupa bilangan bulat positif.');
  }
  return page;
};

const parseCategory = (value) => {
  if (value === undefined) return 'all';
  if (typeof value !== 'string' || !ACTIVITY_CATEGORIES.has(value)) {
    throw httpError(400, 'Kategori aktivitas tidak valid.');
  }
  return value;
};

export const getDiagnosticSummary = async (req, res, next) => {
  try {
    const [latestDiagnostic, diagnosticDomainRows] = await Promise.all([
      getLatestDiagnosticRow(req.user.id),
      getLatestDiagnosticDomainRows(req.user.id),
    ]);

    return res.status(200).json({
      success: true,
      data: toDiagnosticSummaryDTO(latestDiagnostic, diagnosticDomainRows),
    });
  } catch (error) {
    next(error);
  }
};

export const getDiagnosticTopicMastery = async (req, res, next) => {
  try {
    const rows = await getTopicMasteryRows(req.user.id);
    return res.status(200).json({ success: true, data: toTopicMasteryDTO(rows) });
  } catch (error) {
    next(error);
  }
};

export const getDiagnosticActivities = async (req, res, next) => {
  try {
    const page = parsePage(req.query.page);
    const category = parseCategory(req.query.category);
    const result = await getDiagnosticActivityRows({ userId: req.user.id, page, category });

    return res.status(200).json({
      success: true,
      data: toDiagnosticActivitiesDTO({
        ...result,
        page,
        pageSize: DIAGNOSTIC_ACTIVITY_PAGE_SIZE,
      }),
    });
  } catch (error) {
    next(error);
  }
};
