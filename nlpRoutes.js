// ============================================================
//  nlpRoutes.js  — NLP Questions API for CareerStudio
//  Place this file in the SAME folder as server.js
//  server.js already requires it automatically
// ============================================================

const express = require('express');
const router  = express.Router();

// GET /api/nlp-questions?roleId=5&domainId=2
router.get('/nlp-questions', async (req, res) => {
  const { roleId, domainId } = req.query;
  const db = req.app.get('db');

  try {
    let questions = [];

    // Step 1: role-specific questions
    if (roleId) {
      const [rows] = await db.execute(
        `SELECT id, domain_id, role_id, level, question_order, icon,
                question_text AS q, example_good, correct_answer AS correctAnswer
         FROM nlp_questions WHERE role_id = ?
         ORDER BY question_order ASC LIMIT 3`,
        [roleId]
      );
      questions = rows;
    }

    // Step 2: domain-level fallback
    if (questions.length < 3 && domainId) {
      const [rows] = await db.execute(
        `SELECT id, domain_id, role_id, level, question_order, icon,
                question_text AS q, example_good, correct_answer AS correctAnswer
         FROM nlp_questions WHERE domain_id = ? AND role_id IS NULL
         ORDER BY question_order ASC LIMIT 3`,
        [domainId]
      );
      questions = rows;
    }

    // Step 3: attach hints and keywords to each question
    for (const q of questions) {
      const [hints] = await db.execute(
        `SELECT hint_text FROM nlp_hints WHERE question_id = ? ORDER BY hint_order ASC LIMIT 5`,
        [q.id]
      );
      q.hints = hints.map(h => h.hint_text);

      const [kws] = await db.execute(
        `SELECT keyword, weight FROM nlp_keywords WHERE question_id = ? ORDER BY weight DESC`,
        [q.id]
      );
      q.keywords = {
        high:   kws.filter(k => k.weight === 'high').map(k => k.keyword),
        medium: kws.filter(k => k.weight === 'medium').map(k => k.keyword)
      };
    }

    res.json({ success: true, questions });

  } catch (err) {
    console.error('NLP questions error:', err.message);
    res.status(500).json({ success: false, error: 'Failed to fetch NLP questions' });
  }
});

module.exports = router;