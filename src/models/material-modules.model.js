import pool from '../config/database.js';
import { getMaterialsWithProgress } from './material.model.js';

/**
 * Daftar sub-bab (modul) sebuah materi beserta status penyelesaian pengguna.
 *
 * `completed` diturunkan dari `completed_subtopics` pada user_material_progress
 * sehingga tetap konsisten dengan PATCH /materials/:id/progress.
 */
export const getMaterialModules = async (userId, materialId) => {
  const materials = await getMaterialsWithProgress(userId);
  const material = materials.find((item) => item.id === materialId);
  if (!material) return null;

  const [modules] = await pool.query(
    `SELECT module_index, title, summary, key_formula, example_problem, example_solution, duration_minutes
     FROM material_modules
     WHERE material_id = ?
     ORDER BY module_index ASC`,
    [materialId],
  );

  const completedSubtopics = Number(material.completed_subtopics) || 0;
  const isLocked = material.status === 'locked_prerequisite' || material.status === 'locked_level';
  const lockMessage = material.status === 'locked_prerequisite'
    ? 'Selesaikan materi prasyarat terlebih dahulu.'
    : material.status === 'locked_level'
      ? 'Materi terbuka setelah level belajarmu meningkat.'
      : '';

  return {
    material: {
      id: material.id,
      title: material.title,
      description: material.description,
      chapter: material.chapter,
      category: material.category,
      categoryFilter: material.category_filter,
      durationMinutes: material.duration_minutes,
      xpReward: material.xp_reward,
      status: material.status,
      isLocked,
      lockMessage,
      totalModules: Number(material.total_modules),
      completedSubtopics,
      progress: Number(material.progress),
    },
    modules: modules.map((row) => ({
      index: Number(row.module_index),
      title: row.title,
      summary: row.summary,
      keyFormula: row.key_formula || '',
      exampleProblem: row.example_problem,
      exampleSolution: row.example_solution,
      durationMinutes: Number(row.duration_minutes),
      completed: Number(row.module_index) <= completedSubtopics,
    })),
  };
};
