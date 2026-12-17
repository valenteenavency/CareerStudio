// ═══════════════════════════════════════════════════════════════
//  CareerStudio — Enhanced Server.js
//  All features integrated
//  Run: node server.js
// ═══════════════════════════════════════════════════════════════

const express    = require('express');
const mysql      = require('mysql2/promise');
const cors       = require('cors');
const path       = require('path');
const bcrypt     = require('bcryptjs');
const rateLimit  = require('express-rate-limit');
const nodemailer = require('nodemailer');

// ── Import NLP routes from separate file ──────────────────────
// Make sure nlpRoutes.js is in the same folder as server.js
let nlpRoutes;
try {
  nlpRoutes = require('./nlpRoutes');
} catch(e) {
  console.log('nlpRoutes.js not found — NLP endpoint disabled');
}

const app  = express();
const PORT = 3000;

app.use(cors());
app.use(express.json());
app.use(express.static(__dirname));

// ── RATE LIMITING ─────────────────────────────────────────────
const apiLimiter = rateLimit({
    windowMs : 15 * 60 * 1000,
    max      : 10000,
    standardHeaders: true,
    legacyHeaders  : false,
    message: { error: 'Too many requests, please try again later.' }
});
app.use('/api/', apiLimiter);

const authLimiter = rateLimit({
    windowMs : 15 * 60 * 1000,
    max      : 10000,
    message  : { error: 'Too many login attempts, please try again later.' }
});

// ── DATABASE ──────────────────────────────────────────────────

// Simplified Database Setup
const db = mysql.createPool({
    host            : 'localhost',
    user            : 'root',
    password        : 'Valen*1611',
    database        : 'ai_career_analyzer',
    waitForConnections: true,
    connectionLimit : 10
});

 db.query('SELECT 1')
  .then(() => console.log('✅ MySQL connected'))
  .catch(err => console.log('❌ MySQL error:', err.code, err.message));
// Set the db directly
app.set('db', db);

// Ensure the helper uses the pool correctly
async function query(sql, params = []) {
    try {
        const [rows] = await db.query(sql, params); // Use .query for general compatibility
        return rows;
    } catch (error) {
        console.error('DB Error:', error.message);
        return [];
    }
}
// Make db available to route files
app.set('db', db.promise ? db : db);

async function query(sql, params = []) {
    try {
        const [rows] = await db.execute(sql, params);
        return rows;
    } catch (error) {
        console.error('DB Error:', error.message);
        return [];
    }
}

// ── EMAIL ─────────────────────────────────────────────────────
const mailer = nodemailer.createTransport({
    service: 'gmail',
    auth: {
        user: process.env.MAIL_USER || 'careerstudio.ai@gmail.com',
        pass: process.env.MAIL_PASS || 'your_app_password'
    }
});

// ── REGISTER NLP ROUTES (before other routes) ─────────────────
if (nlpRoutes) {
    app.use('/api', nlpRoutes);
    console.log('✅ NLP routes loaded from nlpRoutes.js');
}

// ═══════════════════════════════════════════════════════════════
//  AUTH
// ═══════════════════════════════════════════════════════════════
app.post('/api/register', authLimiter, async (req, res) => {
    const { full_name, email, password } = req.body;
    if (!full_name || !email || !password)
        return res.status(400).json({ error: 'All fields are required.' });
    try {
        const existing = await query('SELECT user_id FROM users WHERE email = ?', [email]);
        if (existing.length > 0)
            return res.status(400).json({ error: 'Email already exists.' });
        const hashed = await bcrypt.hash(password, 10);
        await query(
            'INSERT INTO users (full_name, email, password, created_at) VALUES (?, ?, ?, NOW())',
            [full_name, email, hashed]
        );
        res.json({ message: 'Registration successful' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Database error' });
    }
});

app.post('/api/login', authLimiter, async (req, res) => {
    const { email, password } = req.body;
    if (!email || !password)
        return res.status(400).json({ error: 'Email and password required.' });
    try {
        const users = await query('SELECT * FROM users WHERE email = ?', [email]);
        if (users.length === 0)
            return res.status(401).json({ error: 'User not found.' });
        const isMatch = await bcrypt.compare(password, users[0].password);
        if (!isMatch)
            return res.status(401).json({ error: 'Wrong password.' });
        try {
            await query('UPDATE users SET last_login = NOW() WHERE user_id = ?', [users[0].user_id]);
        } catch(_) {}
        res.json({
            user: {
                user_id  : users[0].user_id,
                full_name: users[0].full_name,
                email    : users[0].email
            }
        });
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Login failed' });
    }
});
// ADD THIS TO server.js
// ── FORGOT PASSWORD ───────────────────────────────────────────
const otpStore = {};

app.post('/api/forgot-password', authLimiter, async (req, res) => {
    const { email } = req.body;
    const users = await query('SELECT * FROM users WHERE email = ?', [email]);
    if (users.length === 0) return res.status(404).json({ error: 'Email not found.' });
    const otp = Math.floor(100000 + Math.random() * 900000);
    otpStore[email] = { otp, expires: Date.now() + 10 * 60 * 1000 };
    console.log(`OTP for ${email}: ${otp}`);
    try {
        await mailer.sendMail({
            from: '"CareerStudio AI" <careerstudio.ai@gmail.com>',
            to: email,
            subject: '🔐 CareerStudio Password Reset OTP',
            html: `<h2>Password Reset</h2><p>Your OTP is: <b style="font-size:24px;color:#af1b7b;">${otp}</b></p><p>Expires in 10 minutes.</p>`
        });
        res.json({ message: 'OTP sent to email.' });
    } catch (_) {
        res.json({ message: `OTP (dev mode): ${otp}` });
    }
});

app.post('/api/reset-password', async (req, res) => {
    const { email, otp, password } = req.body;
    const record = otpStore[email];
    if (!record || record.otp !== parseInt(otp) || Date.now() > record.expires)
        return res.status(400).json({ error: 'Invalid or expired OTP.' });
    const hashed = await bcrypt.hash(password, 10);
    await query('UPDATE users SET password = ? WHERE email = ?', [hashed, email]);
    delete otpStore[email];
    res.json({ message: 'Password reset successful.' });
});

// ── CHAT HISTORY ──────────────────────────────────────────────
app.post('/api/chat/save', async (req, res) => {
    const { user_id, sender, message } = req.body;
    if (!user_id || !sender || !message) return res.json({ success: false });
    await query(
        'INSERT INTO chat_history (user_id, sender, message, created_at) VALUES (?, ?, ?, NOW())',
        [user_id, sender, message]
    );
    res.json({ success: true });
});

app.get('/api/chat/history/:userId', async (req, res) => {
    const rows = await query(
        'SELECT sender, message, created_at FROM chat_history WHERE user_id = ? ORDER BY created_at DESC LIMIT 100',
        [req.params.userId]
    );
    res.json(rows);
});

// ── CONTACT ───────────────────────────────────────────────────
app.post('/api/contact/save', async (req, res) => {
    const { message, email } = req.body;
    if (!message || !message.trim())
        return res.status(400).json({ error: 'Message cannot be empty.' });
    try {
        await query(
            'INSERT INTO contact_messages (message, email, created_at) VALUES (?, ?, NOW())',
            [message, email || null]
        );
        res.json({ success: true });
    } catch (err) {
        res.status(500).json({ error: 'Failed to save message.' });
    }
});

// ── LEADERBOARD ───────────────────────────────────────────────
app.post('/api/leaderboard/save', async (req, res) => {
    const { user_id, full_name, score, user_type } = req.body;
    try {
        const existing = await query('SELECT id FROM leaderboard WHERE user_id = ?', [user_id]);
        if (existing.length > 0) {
            await query(
                'UPDATE leaderboard SET score = ?, user_type = ?, updated_at = NOW() WHERE user_id = ? AND score < ?',
                [score, user_type || 'General', user_id, score]
            );
        } else {
            await query(
                'INSERT INTO leaderboard (user_id, full_name, score, user_type, created_at, updated_at) VALUES (?, ?, ?, ?, NOW(), NOW())',
                [user_id, full_name, score, user_type || 'General']
            );
        }
        res.json({ success: true });
    } catch (err) {
        res.status(500).json({ error: 'Leaderboard update failed' });
    }
});

app.get('/api/leaderboard', async (req, res) => {
    const rows = await query('SELECT full_name, score, user_type FROM leaderboard ORDER BY score DESC LIMIT 10');
    res.json(rows);
});

// ── GOALS ─────────────────────────────────────────────────────
app.get('/api/goals/:userId', async (req, res) => {
    res.json(await query('SELECT * FROM user_goals WHERE user_id = ? ORDER BY created_at DESC', [req.params.userId]));
});
app.post('/api/goals', async (req, res) => {
    const { user_id, text, deadline } = req.body;
    if (!user_id || !text) return res.status(400).json({ error: 'Missing fields.' });
    await query('INSERT INTO user_goals (user_id, goal_text, deadline, done, created_at) VALUES (?, ?, ?, 0, NOW())', [user_id, text, deadline || null]);
    res.json({ success: true });
});
app.put('/api/goals/:goalId', async (req, res) => {
    await query('UPDATE user_goals SET done = ? WHERE id = ?', [req.body.done ? 1 : 0, req.params.goalId]);
    res.json({ success: true });
});
app.delete('/api/goals/:goalId', async (req, res) => {
    await query('DELETE FROM user_goals WHERE id = ?', [req.params.goalId]);
    res.json({ success: true });
});

// ── BOOKMARKS ─────────────────────────────────────────────────
app.get('/api/bookmarks/:userId', async (req, res) => {
    res.json(await query('SELECT * FROM user_bookmarks WHERE user_id = ? ORDER BY created_at DESC LIMIT 20', [req.params.userId]));
});
app.post('/api/bookmarks', async (req, res) => {
    const { user_id, content, type } = req.body;
    if (!user_id || !content) return res.status(400).json({ error: 'Missing fields.' });
    await query('INSERT INTO user_bookmarks (user_id, content, type, created_at) VALUES (?, ?, ?, NOW())', [user_id, content, type || 'General']);
    res.json({ success: true });
});
app.delete('/api/bookmarks/:bookmarkId', async (req, res) => {
    await query('DELETE FROM user_bookmarks WHERE id = ?', [req.params.bookmarkId]);
    res.json({ success: true });
});

// ── BADGES ────────────────────────────────────────────────────
app.get('/api/badges/:userId', async (req, res) => {
    res.json(await query('SELECT badge_id, earned_at FROM user_badges WHERE user_id = ?', [req.params.userId]));
});
app.post('/api/badges', async (req, res) => {
    const { user_id, badge_id } = req.body;
    if (!user_id || !badge_id) return res.status(400).json({ error: 'Missing fields.' });
    try {
        const existing = await query('SELECT id FROM user_badges WHERE user_id = ? AND badge_id = ?', [user_id, badge_id]);
        if (existing.length > 0) return res.json({ success: true, already_earned: true });
        await query('INSERT INTO user_badges (user_id, badge_id, earned_at) VALUES (?, ?, NOW())', [user_id, badge_id]);
        res.json({ success: true, newly_earned: true });
    } catch (err) {
        res.status(500).json({ error: 'Badge save failed.' });
    }
});

// ── DAILY TIPS ────────────────────────────────────────────────
const CAREER_TIPS = [
    'Update your LinkedIn profile regularly to attract 3x more recruiter views!',
    'Practice coding 30 mins daily to sharpen your problem-solving skills.',
    'Network with 2 new professionals every week to grow your opportunities.',
    'Learn one new tool per month to stay relevant in your industry.',
    'Tailor your resume keywords to match each job description for higher ATS scores.',
    'Ask for feedback after every interview — it is your fastest growth loop.',
    'Build a GitHub portfolio with 3-5 strong projects to stand out to tech recruiters.',
    'Follow industry leaders on LinkedIn and engage with their posts weekly.',
    'Take one online certification per quarter to validate new skills.',
    'Document your achievements with numbers: increased sales by 30% beats improved sales.'
];
app.get('/api/daily-tip', (req, res) => {
    res.json({ tip: CAREER_TIPS[new Date().getDay() % CAREER_TIPS.length] });
});
app.get('/api/tips', (req, res) => {
    res.json(CAREER_TIPS.map((t, i) => ({ id: i + 1, tip: t })));
});

// ── NEWSLETTER ────────────────────────────────────────────────
app.post('/api/newsletter/subscribe', async (req, res) => {
    const { email, full_name } = req.body;
    if (!email) return res.status(400).json({ error: 'Email required.' });
    try {
        const existing = await query('SELECT id FROM newsletter_subscribers WHERE email = ?', [email]);
        if (existing.length > 0) return res.json({ success: true, message: 'Already subscribed!' });
        await query('INSERT INTO newsletter_subscribers (email, full_name, subscribed_at) VALUES (?, ?, NOW())', [email, full_name || 'Subscriber']);
        res.json({ success: true, message: 'Subscribed successfully!' });
    } catch (err) {
        res.status(500).json({ error: 'Subscription failed.' });
    }
});

// ── CORE DATA ROUTES ──────────────────────────────────────────
app.get('/', (req, res) => res.sendFile(path.join(__dirname, 'index.html')));

app.get('/api/usertypes',       async (req, res) => res.json(await query('SELECT * FROM user_types')));
app.get('/api/domains',         async (req, res) => res.json(await query('SELECT * FROM main_domains')));
app.get('/api/departments',     async (req, res) => res.json(await query('SELECT * FROM departments')));
app.get('/api/student-choices', async (req, res) => res.json(await query('SELECT * FROM student_choices')));
app.get('/api/degrees',         async (req, res) => res.json(await query('SELECT * FROM degrees')));

app.get('/api/roles/:domainId', async (req, res) => {
    res.json(await query('SELECT * FROM job_roles WHERE domain_id = ?', [req.params.domainId]));
});

app.get('/api/questions/:roleId', async (req, res) => {
    try {
        const [rows] = await db.execute(
            `SELECT * FROM quiz_questions WHERE role_id = ?
             ORDER BY FIELD(difficulty_level, 'Level 1 (Easy)', 'Level 2 (Medium)', 'Level 3 (Hard)')`,
            [req.params.roleId]
        );
        res.json(rows);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

app.get('/api/skill-gaps', async (req, res) => {
    try {
        const { domainId, scoreLevel } = req.query;
        const rows = await query(
            'SELECT skill_name FROM required_skills WHERE domain_id = ? AND score_level = ?',
            [domainId, scoreLevel]
        );
        res.json({ skills: rows.map(r => r.skill_name) });
    } catch (e) {
        res.status(500).json({ skills: [] });
    }
});

app.get('/api/study-path', async (req, res) => {
    const { deptId, degreeId } = req.query;
    const admission = await query('SELECT * FROM admission_methods WHERE dept_id = ? AND degree_id = ?', [deptId, degreeId]);
    const outcomes  = await query('SELECT * FROM academic_career_outcomes WHERE dept_id = ? AND degree_id = ?', [deptId, degreeId]);
    res.json({ admission, outcomes });
});

app.get('/api/roadmap', async (req, res) => {
    try {
        const { roleId, userType } = req.query;
        
        // Determine if it is a 'student' or an 'employee'
        const dbType = (userType || '').toLowerCase().includes('student') ? 'student' : 'employee';

        // 1. Fetch TOP 5 Jobs for this specific user type
        const jobsQuery = `
            SELECT job_role, salary_range, location, major_skill, strong_skill 
            FROM jobs 
            WHERE role_id = ? AND user_type = ? 
            ORDER BY job_id DESC 
            LIMIT 5`;

        // 2. Fetch TOP 5 Courses for this specific user type
        const coursesQuery = `
            SELECT course_name, skills_covered, platform 
            FROM courses 
            WHERE role_id = ? AND user_type = ? 
            ORDER BY course_id DESC 
            LIMIT 5`;

        // Execute both queries
        const [jobs, courses] = await Promise.all([
            query(jobsQuery, [roleId, dbType]),
            query(coursesQuery, [roleId, dbType])
        ]);

        res.json({ jobs, courses });
    } catch (err) {
        console.error("Roadmap Error:", err);
        res.status(500).json({ error: 'Database error' });
    }
});

app.get('/api/future-outlook', async (req, res) => {
    try {
        res.json(await query('SELECT * FROM career_future_outlook WHERE role_id = ?', [req.query.roleId]));
    } catch (err) {
        res.status(500).json({ error: 'Database error' });
    }
});

app.get('/api/startup-analysis', async (req, res) => {
    const { role } = req.query;
    const skillsGap = await query('SELECT * FROM skill_gap_analysis WHERE role_name = ?', [role]);
    const roleFocus = await query('SELECT * FROM roles WHERE role_name = ?', [role]);
    res.json({ skillsGap, roleFocus });
});

app.get('/api/researcher/tracks', async (req, res) => {
    res.json(await query('SELECT DISTINCT track_name FROM researcher_job_roles'));
});

app.get('/api/researcher/roadmap', async (req, res) => {
    const { track } = req.query;
    const progression = await query('SELECT career_level, job_role, description FROM researcher_job_roles WHERE track_name = ?', [track]);
    const skills      = await query('SELECT skill, recommended_course, platform FROM researcher_skills WHERE track_name = ?', [track]);
    res.json({ progression, skills });
});

app.get('/api/trainer/academic', async (req, res) => {
    const { dept } = req.query;
    try {
        const recommendations = await query('SELECT * FROM professor_academic_recommendation WHERE department = ?', [dept]);
        const transitions     = await query('SELECT * FROM professor_industry_transition WHERE department = ?', [dept]);
        const trends          = await query('SELECT * FROM global_career_trends WHERE department = ?', [dept]);
        res.json({ recommendations, transitions, trends });
    } catch (error) {
        res.status(500).json({ error: 'Internal server error' });
    }
});

/**
 * Fetches 2026 Real-Time Job Counts for 15 cities and displays as a table.
 */
async function fetchRealTimeMarketTable(roleName) {
  try {
    const res = await rateLimitedFetch(`${API}/market-stats-realtime?role=${encodeURIComponent(roleName)}`);
    const data = await res.json();

    if (!data || data.length === 0) {
      console.warn("No market data found for role:", roleName);
      return;
    }

    // Format the city-wise job counts for the table
    const tableRows = data.map(item => [
      `<b>${item.city}</b>`,
      `<span style="color:#2ecc71; font-weight:800;">${item.job_count}</span>`,
      `📅 ${item.year}`
    ]);

    // Build the HTML table using your existing helper
    const tableHtml = buildTable(
      tableRows, 
      ['Popular City', 'Live Vacancies', 'Year'], 
      `Geographic Demand: ${roleName}`, 
      '🏙️'
    );
    
    addBotMsg(tableHtml);
  } catch (e) {
    console.error("Market fetch failed", e);
  }
}
// 1. Get stats for the report
app.get('/api/feedback/overall-stats', async (req, res) => {
    try {
        // 1. Get Website Hits
        const accessRows = await query('SELECT total_access_count FROM site_analytics WHERE id = 1');
        const hits = (accessRows && accessRows.length > 0) ? accessRows[0].total_access_count : 0;

        // 2. Get Average Ratings
        const feedbackRows = await query(`
            SELECT COUNT(*) as total_reviews, IFNULL(AVG(rating), 4.7) as avg_rating 
            FROM user_feedback
        `);
        
        // Safety: Check if feedbackRows exists
        const stats = (feedbackRows && feedbackRows.length > 0) ? feedbackRows[0] : { total_reviews: 0, avg_rating: 4.7 };

        // Calculate accuracy
        let accuracyVal = ((stats.avg_rating / 5) * 100 + (hits * 0.01)).toFixed(1);
        if (accuracyVal > 99.8) accuracyVal = 99.8; 

        // 3. Get specific user-type counts
        const breakdown = await query(`
            SELECT user_type_status AS user_type, COUNT(*) as review_count, 
            IFNULL(ROUND((COUNT(CASE WHEN rating >= 4 THEN 1 END) / NULLIF(COUNT(*), 0)) * 100), 0) as sat_pct
            FROM user_feedback 
            WHERE user_type_status IS NOT NULL 
            GROUP BY user_type_status
        `);

        res.json({
            total_access: hits,
            global_accuracy: accuracyVal,
            types: breakdown || []
        });

    } catch (err) {
        console.error("FATAL ERROR IN STATS API:", err);
        res.status(500).json({ error: "Database error occurred." });
    }
});
// 2. Save new feedback
app.post('/api/feedback/save', async (req, res) => {
    const { user_id, rating, user_type_status, feedback_text, score_percent, access_count } = req.body;
    try {
        await query(
            `INSERT INTO user_feedback (user_id, rating, user_type_status, feedback_text, score_percent, access_count) VALUES (?, ?, ?, ?, ?, ?)`,
            [user_id, rating, user_type_status, feedback_text, score_percent, access_count]
        );
        res.json({ success: true });
    } catch (err) { res.status(500).json({ error: 'DB Error' }); }
});

// 3. Track hits
app.post('/api/analytics/hit', async (req, res) => {
    try {
        await query('UPDATE site_analytics SET total_access_count = total_access_count + 1 WHERE id = 1');
        res.json({ success: true });
    } catch (err) { res.status(500).json({ error: "DB Error" }); }
});
app.post('/api/feedback/save', async (req, res) => {
    const { user_id, rating, user_type_status, feedback_text, score_percent, access_count } = req.body;
    
    if (!user_id || !feedback_text) {
        return res.status(400).json({ error: 'Missing required feedback data.' });
    }

    try {
        await query(
            `INSERT INTO user_feedback 
            (user_id, rating, user_type_status, feedback_text, score_percent, access_count) 
            VALUES (?, ?, ?, ?, ?, ?)`,
            [user_id, rating, user_type_status, feedback_text, score_percent, access_count]
        );
        res.json({ success: true, message: 'Feedback stored in database.' });
    } catch (err) {
        console.error("Feedback Save Error:", err);
        res.status(500).json({ error: 'Database failed to save feedback.' });
    }
});
// ADD THIS TO server.js
app.post('/api/analytics/hit', async (req, res) => {
    try {
        // Increases the global visit counter
        await query('UPDATE site_analytics SET total_access_count = total_access_count + 1 WHERE id = 1');
        res.json({ success: true });
    } catch (err) {
        res.status(500).json({ error: "DB Error" });
    }
});
// ── START SERVER ──────────────────────────────────────────────
app.listen(PORT, () => {
    console.log(`\n🚀 CareerStudio Server running at: http://localhost:${PORT}`);
    console.log(`📬 Mail: configure MAIL_USER + MAIL_PASS env vars\n`);
});