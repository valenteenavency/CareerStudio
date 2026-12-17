DROP DATABASE IF EXISTS ai_career_analyzer;
CREATE DATABASE ai_career_analyzer;
USE ai_career_analyzer;

-- 1. Base Tables
CREATE TABLE user_types (usertype_id INT AUTO_INCREMENT PRIMARY KEY, user_type VARCHAR(50) UNIQUE);
CREATE TABLE departments (department_id INT AUTO_INCREMENT PRIMARY KEY, department_name VARCHAR(50) UNIQUE);
CREATE TABLE student_choices (choice_id INT AUTO_INCREMENT PRIMARY KEY, choice_name VARCHAR(50) UNIQUE);
CREATE TABLE main_domains (domain_id INT AUTO_INCREMENT PRIMARY KEY, domain_name VARCHAR(100) UNIQUE);
CREATE TABLE trainer_categories (category_id INT AUTO_INCREMENT PRIMARY KEY, category_name VARCHAR(50) UNIQUE);
CREATE TABLE degrees (degree_id INT AUTO_INCREMENT PRIMARY KEY, degree_name VARCHAR(50) UNIQUE);
-- 3. Career Content
CREATE TABLE job_roles (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(100),
    domain_id INT,
    FOREIGN KEY (domain_id) REFERENCES main_domains(domain_id)
);
ALTER TABLE quiz_questions 
ADD COLUMN domain_id INT,
ADD FOREIGN KEY (domain_id) REFERENCES main_domains(domain_id);

ALTER TABLE courses 
ADD COLUMN domain_id INT,
ADD FOREIGN KEY (domain_id) REFERENCES main_domains(domain_id);

ALTER TABLE jobs 
ADD COLUMN domain_id INT,
ADD FOREIGN KEY (domain_id) REFERENCES main_domains(domain_id);
CREATE TABLE quiz_questions (
    question_id INT AUTO_INCREMENT PRIMARY KEY,
    domain_id INT,
    role_id INT,
    question TEXT,
    option_a VARCHAR(200),
    option_b VARCHAR(200),
    option_c VARCHAR(200),
    option_d VARCHAR(200),
    correct_answer VARCHAR(200),
    FOREIGN KEY (domain_id) REFERENCES main_domains(domain_id),
    FOREIGN KEY (role_id) REFERENCES job_roles(role_id)
);
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    domain_id INT,
    role_id INT,
    user_type VARCHAR(20),
    course_name VARCHAR(200),
    skills_covered VARCHAR(200),
    platform VARCHAR(100),
    FOREIGN KEY (domain_id) REFERENCES main_domains(domain_id),
    FOREIGN KEY (role_id) REFERENCES job_roles(role_id)
);
CREATE TABLE jobs (
    job_id INT AUTO_INCREMENT PRIMARY KEY,
    domain_id INT,
    role_id INT,
    user_type VARCHAR(20),
    job_role VARCHAR(200),
    salary_range VARCHAR(50),
    location VARCHAR(200),
    major_skill VARCHAR(100),
    strong_skill VARCHAR(100),
    FOREIGN KEY (domain_id) REFERENCES main_domains(domain_id),
    FOREIGN KEY (role_id) REFERENCES job_roles(role_id)
);
-- 4. ACADEMIC & STUDY TABLES (New!)
-- ==========================================
CREATE TABLE study_programs (
    program_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_id INT,
    study_name VARCHAR(50), -- e.g., M.Tech, PhD
    FOREIGN KEY (dept_id) REFERENCES departments(department_id)
);

CREATE TABLE admission_methods (
    admission_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_id INT,
    degree_id INT, 
    method_name VARCHAR(100),
    eligibility TEXT,
    required_exams VARCHAR(100),
    study_mode VARCHAR(50),
    institutions TEXT,
    suitable_for TEXT,
    FOREIGN KEY (dept_id) REFERENCES departments(department_id),
    FOREIGN KEY (degree_id) REFERENCES degrees(degree_id)
);
CREATE TABLE academic_career_outcomes (
    outcome_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_id INT,
    degree_id INT,
    job_role VARCHAR(100),
    salary_range VARCHAR(50),
    work_location VARCHAR(100),
    major_skills TEXT,
    expert_skills TEXT,
    suitable_for TEXT,
    FOREIGN KEY (dept_id) REFERENCES departments(department_id),
    FOREIGN KEY (degree_id) REFERENCES degrees(degree_id)
);
-- 4. Data Insertion
INSERT INTO user_types (user_type) VALUES ('Student'), ('IT Employee'), ('Trainer/Teaching'), ('Researcher'), ('Startup');
INSERT INTO departments (department_name) VALUES ('CSE'), ('ECE'), ('MECH'), ('EEE');
INSERT INTO student_choices (choice_name) VALUES ('Job'), ('Higher Study');
INSERT INTO main_domains (domain_name) VALUES ('Artificial Intelligence'), ('Data Science'), ('Development'), ('Cybersecurity'), ('Cloud Computing'),('UI / UX Design'),('Database Management'),
('Digital Marketing'),('Networking'),('Software Testig');
INSERT INTO trainer_categories (category_name) VALUES ('Academic'), ('Industry');
INSERT INTO degrees (degree_id, degree_name) VALUES (1, 'M.Tech'), (2, 'PhD');
UPDATE departments SET department_name = 'CSE' WHERE department_id = 1;
-- M.Tech CSE
INSERT INTO admission_methods (dept_id, degree_id, method_name, eligibility, required_exams, study_mode, institutions, suitable_for) VALUES
(1,1,'GATE-Based Admission','B.E/B.Tech CSE','GATE','Full-time','IITs, NITs','Students targeting top tech research programs'),
(1,1,'State Entrance Exam','B.E/B.Tech CSE','TANCET / PGCET','Full-time','State Universities','Students preferring regional universities'),
(1,1,'University Entrance Test','B.E/B.Tech CSE','University Exam','Full-time','Private Universities','Students targeting private institutions'),
(1,1,'Sponsored M.Tech','B.E/B.Tech + Work Experience','Interview + Sponsorship','Part-time','IITs,NITs','Working software engineers'),
(1,1,'M.S Abroad','B.E/B.Tech','GRE / TOEFL / IELTS','Full-time','USA, UK, Germany','Students seeking global tech careers');
INSERT INTO academic_career_outcomes (dept_id, degree_id, job_role, salary_range, work_location, major_skills, expert_skills) VALUES
(1,1,'Software Engineer','₹6–25 LPA','Bangalore','Programming, DSA','System Design','Students seeking industry jobs'),
(1,1,'AI Engineer','₹10–35 LPA',' Hyderabad','Machine Learning','Deep Learning','Students specializing in AI'),
(1,1,'Data Scientist','₹8–30 LPA',' Mumbai','Statistics, Python','ML Models','Data-focused careers'),
(1,1,'Embedded Engineer','₹6–18 LPA',' Chennai','Embedded C, Microcontrollers','RTOS, Hardware Integration','Students interested in embedded systems'),
(1,1,'Automobile Engineer','₹6–18 LPA',' Pune','Mechanical Design','Vehicle Dynamics','Students interested in automotive industry');
-- PhD CSE
INSERT INTO admission_methods (dept_id, degree_id, method_name, eligibility, required_exams, study_mode, institutions) VALUES
(1,2,'PhD Entrance Exam','M.Tech in CSE','GATE / UGC NET','Full-time','IITs, NITs'),
(1,2,'Direct PhD After B.Tech','B.Tech CSE with High CGPA','Written Test + Interview','Full-time','IITs'),
(1,2,'University PhD Entrance','M.Tech CSE','University Entrance Exam','Full-time','Central Universities'),
(1,2,'Sponsored PhD','Industry Experience + M.Tech','Interview','Part-time','Engineering Universities'),
(1,2,'PhD Abroad','M.Tech / B.Tech','GRE / TOEFL','Full-time','USA, UK, Germany');
INSERT INTO academic_career_outcomes (dept_id, degree_id, job_role, salary_range, work_location, major_skills, expert_skills) VALUES
(1,2,'AI Research Scientist','₹20–50 LPA','Google, Meta AI Labs','Machine Learning, Deep Learning','Advanced Mathematics, AI Research'),
(1,2,'Assistant Professor (Computer Science)','₹6–18 LPA','Universities, IITs, NITs','Teaching, Programming','Research Methodology, Academic Writing'),
(1,2,'Data Scientist','₹12–35 LPA','Bangalore, Hyderabad','Python, Data Analysis','Machine Learning, Statistics'),
(1,2,'Software Architect','₹25–60 LPA','Product Companies','System Design, Software Engineering','Scalable Architecture, Cloud Computing'),
(1,2,'Cybersecurity Analyst','₹8–25 LPA','Tech Companies, Security Firms','Network Security, Ethical Hacking','Penetration Testing, Threat Analysis');
DELETE FROM academic_career_outcomes WHERE dept_id = 1;
-- 2. Insert Career Outcomes for CSE M.Tech (Degree 1)
INSERT INTO academic_career_outcomes (dept_id, degree_id, job_role, salary_range, work_location, major_skills, expert_skills) VALUES
(1, 1, 'Senior Software Engineer', '₹12–25 LPA', 'Bangalore, Remote', 'Java, Python, System Design', 'Microservices'),
(1, 1, 'AI Solutions Architect', '₹18–35 LPA', 'Hyderabad, Mumbai', 'Machine Learning, Cloud AI', 'Deep Learning'),
(1, 1, 'Data Science Lead', '₹15–30 LPA', 'Pune, Bangalore', 'Statistics, Big Data', 'MLOps'),
(1, 1, 'Blockchain Developer', '₹10–22 LPA', 'Chennai, Remote', 'Solidity, Cryptography', 'Smart Contracts'),
(1, 1, 'Cloud Infrastructure Eng', '₹12–28 LPA', 'Gurgaon, Bangalore', 'AWS/Azure, Kubernetes', 'DevOps');
-- AI Roles
USE ai_career_analyzer;
-- 1. DISABLE FOREIGN KEYS TO ALLOW RESTRUCTURING
SET FOREIGN_KEY_CHECKS = 0;
-- 2. CLEAR EXISTING ROLES TO PREVENT DUPLICATES
TRUNCATE TABLE job_roles; 
-- 3. INSERT ALL 50 ROLES WITH EXPLICIT IDs
-- =========================================================
-- Domain 1: Artificial Intelligence (IDs 1-5)
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES (1, 'AI Engineer', 1),(2, 'Deep Learning Engineer', 1),(3, 'NLP Engineer', 1),(4, 'Computer Vision Engineer', 1),(5, 'AI Researcher', 1);
-- Domain 2: Data Science (IDs 6-10)
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES (6, 'Data Analyst', 2),(7, 'Data Scientist', 2),(8, 'Data Engineer', 2),(9, 'ML Engineer', 2),(10, 'Business Analyst Intelligent', 2);
-- Domain 3: Development (IDs 11-15)
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES (11, 'Software Developer', 3),(12, 'Web Developer', 3),(13, 'Full Stack Developer', 3),(14, 'Mobile App Developer', 3),(15, 'Software Architect', 3);
-- Domain 4: Cybersecurity (IDs 16-20)
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES (16, 'Ethical Hacker', 4),(17, 'Security Analyst', 4),(18, 'Penetration Tester', 4),(19, 'SOC Analyst', 4),(20, 'Security Engineer', 4);
-- Domain 5: Cloud Computing (IDs 21-25)
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES (21, 'Cloud Engineer', 5),(22, 'Cloud Architect', 5),(23, 'AWS Engineer', 5),(24, 'Azure Administrator', 5),(25, 'Cloud Security Engineer', 5);
-- Domain 6: UI / UX Design (IDs 26-30)
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES (26, 'UI Designer', 6),(27, 'UX Designer', 6),(28, 'Product Designer', 6),(29, 'Interaction Designer', 6), (30, 'UX Researcher', 6);
-- Domain 7: Database Management (IDs 31-35)
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES (31, 'Database Administrator', 7),(32, 'SQL Developer', 7),(33, 'Data Architect', 7),(34, 'ETL Developer', 7),(35, 'Database Engineer', 7);
-- Domain 8: Digital Marketing (IDs 36-40)
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES (36, 'SEO Specialist', 8),(37, 'Social Media Manager', 8),(38, 'Content Strategist', 8),(39, 'PPC Analyst', 8),(40, 'Digital Marketing Manager', 8);
-- Domain 9: Networking (IDs 41-45)
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES (41, 'Network Engineer', 9),(42, 'Network Administrator', 9),(43, 'Network Security Engineer', 9),(44, 'NOC Engineer', 9),(45, 'Telecom Engineer', 9);
-- Domain 10: Software Testing (IDs 46-50)
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES (46, 'QA Engineer', 10),(47, 'Automation Tester', 10),(48, 'Manual Tester', 10),(49, 'Performance Tester', 10),(50, 'Test Lead', 10);
-- 4. RE-ENABLE FOREIGN KEYS
SET FOREIGN_KEY_CHECKS = 1;
-- M.Tech ECE
INSERT INTO admission_methods (dept_id, degree_id, method_name, eligibility, required_exams, study_mode, institutions, suitable_for) VALUES
(2,1,'GATE ECE','B.E/B.Tech ECE','GATE','Full-time','IIT Bombay, IIT Madras, NIT Trichy','Core Electronics Specialization'),
(2,1,'State Entrance Exam','B.E/B.Tech ECE','TANCET / PGCET','Full-time','Anna University, State Universities','Students preferring state colleges'),
(2,1,'University Entrance Test','B.E/B.Tech ECE','University Exam','Full-time','VIT, SRM, Private Universities','Students targeting private institutions'),
(2,1,'Sponsored M.Tech','B.E/B.Tech + Work Experience','Interview','Part-time','IITs, NITs','Working electronics professionals'),
(2,1,'MS Abroad (Electronics)','B.E/B.Tech','GRE / IELTS','Full-time','Germany, Taiwan, USA','Students focusing on semiconductor industry');
INSERT INTO academic_career_outcomes (dept_id, degree_id, job_role, salary_range, work_location, major_skills, expert_skills) VALUES
(2,1,'VLSI Design Engineer','₹10–25 LPA','Bangalore','Verilog, VHDL','ASIC Design'),
(2,1,'Embedded Systems Engineer','₹8–20 LPA','Pune','C, RTOS','Microcontrollers'),
(2,1,'IoT Engineer','₹8–22 LPA','Chennai','Sensors, Networking','IoT Architecture'),
(2,1,'Telecommunication Engineer','₹6–18 LPA','Delhi','Signal Processing','Wireless Networks'),
(2,1,'Robotics Engineer','₹10–28 LPA','Bangalore','Control Systems','Robot Programming');
INSERT INTO admission_methods 
(dept_id, degree_id, method_name, eligibility, required_exams, study_mode, institutions, suitable_for) 
VALUES
(2,2,'GATE / NET Based PhD','M.Tech / B.E/B.Tech ECE','GATE / UGC NET','Full-time','IIT Madras, IIT Bombay, NIT Trichy','Students interested in electronics research'),
(2,2,'Direct PhD After B.Tech','B.Tech ECE with high CGPA','Written Test + Interview','Full-time','IITs, IISc Bangalore','Top-performing undergraduates'),
(2,2,'University PhD Entrance','M.Tech ECE','University Entrance Exam','Full-time','Anna University, Central Universities','Students targeting academic research'),
(2,2,'Sponsored / Part-Time PhD','M.Tech + Industry Experience','Interview','Part-time','Engineering Universities','Working electronics professionals'),
(2,2,'PhD Abroad (Electronics)','M.Tech / B.Tech','GRE / TOEFL / IELTS','Full-time','USA, Germany, Taiwan','Students interested in semiconductor and communication research');
-- PhD ECE
INSERT INTO academic_career_outcomes (dept_id, degree_id, job_role, salary_range, work_location, major_skills) VALUES
(2,2,'Semiconductor Research Scientist','₹18–45 LPA','Intel, Samsung Research Labs','Nano-electronics'),
(2,2,'Communication Systems Researcher','₹15–35 LPA','Telecom Research Labs','Signal Processing'),
(2,2,'Embedded Systems Scientist','₹15–32 LPA','Electronics R&D Centers','Embedded Systems'),
(2,2,'Assistant Professor (ECE)','₹6–18 LPA','Universities, Engineering Colleges','Teaching and Research'),
(2,2,'IoT Research Engineer','₹16–38 LPA','Tech Companies, Research Labs','IoT Systems Research');


-- M.Tech EEE
INSERT INTO admission_methods (dept_id, degree_id, method_name, eligibility, required_exams, study_mode, institutions, suitable_for) VALUES
(3,1,'GATE EEE','B.E/B.Tech EEE','GATE','Full-time','IIT Delhi, IIT Madras','Power Systems Specialization'),
(3,1,'State Entrance Exam','B.E/B.Tech EEE','TANCET / PGCET','Full-time','Anna University, State Universities','Students preferring state colleges'),
(3,1,'University Entrance Test','B.E/B.Tech EEE','University Exam','Full-time','VIT, SRM, Private Universities','Private engineering colleges'),
(3,1,'Sponsored M.Tech','B.E/B.Tech + Work Experience','Interview','Part-time','IITs, NITs','Working electrical engineers'),
(3,1,'MS Abroad (Energy Systems)','B.E/B.Tech','GRE / IELTS','Full-time','Germany, Netherlands','Renewable energy specialization');
INSERT INTO academic_career_outcomes (dept_id, degree_id, job_role, salary_range, work_location, major_skills, expert_skills) VALUES
(3,1,'Smart Grid Engineer','₹8–18 LPA','Energy Organizations','Power Systems','Grid Analytics'),
(3,1,'EV Powertrain Specialist','₹10–22 LPA','Automotive Hubs','Power Electronics','Battery Management'),
(3,1,'Power System Engineer','₹7–20 LPA','Power Plants, Utilities','Electrical Systems','Grid Design'),
(3,1,'Renewable Energy Engineer','₹8–21 LPA','Solar & Wind Companies','Energy Systems','Smart Grid Tech'),
(3,1,'Automation Engineer','₹8–20 LPA','Manufacturing Industry','PLC Programming','Industrial Automation');
-- PhD EEE
INSERT INTO admission_methods 
(dept_id, degree_id, method_name, eligibility, required_exams, study_mode, institutions, suitable_for) 
VALUES
(3,2,'GATE / NET Based PhD','M.Tech / B.E/B.Tech EEE','GATE / UGC NET','Full-time','IIT Delhi, IIT Madras','Students interested in electrical research'),
(3,2,'Direct PhD After B.Tech','B.Tech EEE with high CGPA','Written Test + Interview','Full-time','IITs, IISc Bangalore','Top-performing students'),
(3,2,'University PhD Entrance','M.Tech Electrical','University Entrance Exam','Full-time','Central Universities','Students aiming for academic research'),
(3,2,'Sponsored / Part-Time PhD','M.Tech + Work Experience','Interview','Part-time','Engineering Universities','Working professionals'),
(3,2,'PhD Abroad (Energy Systems)','M.Tech / B.Tech','GRE / TOEFL','Full-time','USA, Germany','Renewable energy research');
INSERT INTO academic_career_outcomes (dept_id, degree_id, job_role, salary_range, work_location, major_skills) VALUES
(3, 2, 'Renewable Energy Scientist', '15-35 LPA', 'R&D Centers', 'Solar/Wind Forecasting'),
(3,2,'Power Systems Research Scientist','₹16–38 LPA','Energy Research Labs','Advanced Power Systems'),
(3,2,'Smart Grid Research Engineer','₹18–40 LPA','Smart Grid Labs','Power Electronics'),
(3,2,'Assistant Professor (EEE)','₹6–18 LPA','Universities','Teaching & Research'),
(3,2,'Electrical R&D Engineer','₹15–32 LPA','Electrical Industries','Advanced Circuit Systems');
-- M.Tech MECH
INSERT INTO admission_methods (dept_id, degree_id, method_name, eligibility, required_exams, study_mode, institutions, suitable_for) VALUES
(4,1,'GATE Mechanical','B.E/B.Tech Mechanical','GATE','Full-time','IIT Madras, IIT Bombay','Mechanical Design Specialization'),
(4,1,'State Entrance Exam','B.E/B.Tech Mechanical','TANCET / PGCET','Full-time','Anna University, State Universities','Students preferring state colleges'),
(4,1,'University Entrance Test','B.E/B.Tech Mechanical','University Exam','Full-time','VIT, SRM, Private Universities','Private engineering colleges'),
(4,1,'Sponsored M.Tech','B.E/B.Tech + Work Experience','Interview','Part-time','IITs, NITs','Working mechanical professionals'),
(4,1,'MS Abroad (Mechanical)','B.E/B.Tech','GRE / IELTS','Full-time','Germany, USA','Automotive and robotics specialization');
INSERT INTO academic_career_outcomes (dept_id, degree_id, job_role, salary_range, work_location, major_skills, expert_skills) VALUES
(4,1,'Automobile Engineer','₹8–20 LPA','Chennai, Pune','Mechanical Design','Vehicle Dynamics'),
(4,1,'Robotics Engineer','₹10–25 LPA','Bangalore, Pune','Control Systems','Robot Programming'),
(4,1,'Manufacturing Engineer','₹7–18 LPA','Industrial Cities','Production Planning','Process Optimization'),
(4,1,'Thermal Engineer','₹8–22 LPA','Energy Companies','Thermodynamics','Heat Transfer'),
(4,1,'Aerospace Engineer','₹12–30 LPA','Bangalore, Hyderabad','Aerodynamics','Aircraft Design');
-- phd mech admission
INSERT INTO admission_methods 
(dept_id, degree_id, method_name, eligibility, required_exams, study_mode, institutions, suitable_for) 
VALUES
(4,2,'GATE / NET Based PhD','M.Tech / B.E Mechanical','GATE / UGC NET','Full-time','IIT Madras, IIT Bombay','Students interested in mechanical research'),
(4,2,'Direct PhD After B.Tech','B.Tech Mechanical with high CGPA','Written Test + Interview','Full-time','IITs, IISc Bangalore','Top-performing students'),
(4,2,'University PhD Entrance','M.Tech Mechanical','University Entrance Exam','Full-time','Central Universities','Students aiming for academic research'),
(4,2,'Sponsored / Part-Time PhD','M.Tech + Work Experience','Interview','Part-time','Engineering Universities','Working professionals'),
(4,2,'PhD Abroad (Mechanical)','M.Tech / B.Tech','GRE / TOEFL','Full-time','USA, Germany','Robotics and aerospace research');
-- PhD MECH
INSERT INTO academic_career_outcomes (dept_id, degree_id, job_role, salary_range, work_location, major_skills) VALUES
(4,2,'Robotics Research Scientist','₹18–40 LPA','Robotics Labs','Advanced Robotics'),
(4,2,'Aerospace Research Engineer','₹20–45 LPA','Aerospace R&D Centers','Aerodynamics Research'),
(4,2,'Manufacturing Research Scientist','₹15–35 LPA','Industrial Research Labs','Manufacturing Systems'),
(4,2,'Assistant Professor (Mechanical)','₹6–18 LPA','Universities','Teaching & Research'),
(4,2,'Automotive R&D Engineer','₹16–38 LPA','Automobile Companies','Vehicle Engineering');
-- 1. Fetch Admission details
SELECT method_name, required_exams, institutions, suitable_for 
FROM admission_methods 
WHERE dept_id = 1 AND degree_id = 1;
-- 2. Fetch Career Outcomes
SELECT job_role, salary_range, major_skills 
FROM academic_career_outcomes 
WHERE dept_id = 1 AND degree_id = 1;
-- 1. Fetch Admission details
SELECT method_name, eligibility, institutions 
FROM admission_methods 
WHERE dept_id = 2 AND degree_id = 2;
-- 2. Fetch Career Outcomes
SELECT job_role, salary_range, work_location 
FROM academic_career_outcomes 
WHERE dept_id = 2 AND degree_id = 2;
-- AI Engineer Content (Role 1)
-- 1. Add the difficulty column to the table
ALTER TABLE quiz_questions ADD COLUMN difficulty_level VARCHAR(50) DEFAULT 'Level 1 (Easy)';

-- 2. Here is your updated INSERT statement including the levels:
INSERT INTO quiz_questions 
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES

-- Easy (7)
(1,1,'Primary language widely used in AI development?','Python','HTML','CSS','PHP','Python','Level 1 (Easy)'),
(1,1,'Which concept allows machines to learn from data?','Machine Learning','Cloud Storage','Web Hosting','Graphic Design','Machine Learning','Level 1 (Easy)'),
(1,1,'Which library is used for data visualization in AI projects?','Matplotlib','Docker','Kubernetes','Git','Matplotlib','Level 1 (Easy)'),
(1,1,'Which platform is commonly used for AI experiments?','Jupyter Notebook','AutoCAD','PowerPoint','MS Paint','Jupyter Notebook','Level 1 (Easy)'),
(1,1,'PyTorch is mainly used for?','Deep Learning','Web Design','Networking','Database','Deep Learning','Level 1 (Easy)'),
(1,1,'Which process removes noise from data?','Data Cleaning','Data Mining','Data Storage','Data Sharing','Data Cleaning','Level 1 (Easy)'),
(1,1,'Which dataset split is used for evaluation?','Test Data','Training Data','Raw Data','Random Data','Test Data','Level 1 (Easy)'),


-- Medium (7)
(1,1,'Which framework is widely used for deep learning?','TensorFlow','Bootstrap','Laravel','React','TensorFlow','Level 2 (Medium)'),
(1,1,'Which Python library is used for numerical computation?','NumPy','Photoshop','Node.js','Flutter','NumPy','Level 2 (Medium)'),
(1,1,'Which term describes training with labeled data?','Supervised Learning','Unsupervised Learning','Reinforcement Learning','Transfer Learning','Supervised Learning','Level 2 (Medium)'),
(1,1,'Which type of learning finds patterns in unlabeled data?','Unsupervised Learning','Supervised Learning','Reinforcement Learning','Deep Learning','Unsupervised Learning','Level 2 (Medium)'),
(1,1,'Which algorithm is used for classification?','Decision Tree','Bubble Sort','Binary Search','Quick Sort','Decision Tree','Level 2 (Medium)'),
(1,1,'Which library is used for machine learning in Python?','Scikit-learn','Laravel','Angular','Bootstrap','Scikit-learn','Level 2 (Medium)'),
(1,1,'Which AI technique processes human language?','Natural Language Processing','Networking','Database','Cloud','Natural Language Processing','Level 2 (Medium)'),


-- Hard (6)
(1,1,'Which AI field focuses on image recognition?','Computer Vision','Data Mining','Web Development','Cyber Security','Computer Vision','Level 3 (Hard)'),
(1,1,'Which company developed TensorFlow?','Google','Microsoft','Amazon','Facebook','Google','Level 3 (Hard)'),
(1,1,'Which technique improves model performance by tuning parameters?','Hyperparameter Tuning','Data Deletion','Refactoring','Restart','Hyperparameter Tuning','Level 3 (Hard)'),
(1,1,'Which algorithm is used for clustering?','K-Means','Linear Regression','Logistic Regression','Naive Bayes','K-Means','Level 3 (Hard)'),
(1,1,'Which neural network is used for image recognition?','CNN','RNN','Decision Tree','KNN','CNN','Level 3 (Hard)'),
(1,1,'Which metric balances precision and recall?','F1 Score','Accuracy','Latency','Throughput','F1 Score','Level 3 (Hard)');
INSERT INTO courses (domain_id,role_id, user_type, course_name, skills_covered, platform) VALUES
(1,1,'student','Machine Learning Specialization','Machine Learning','Coursera'),
(1,1,'student','Deep Learning Fundamentals','Deep Learning','Coursera'),
(1,1,'student','Python for AI & Data Science','Python Programming','Udemy'),
(1,1,'student','NLP with Python','Natural Language Processing','edX'),
(1,1,'student','Computer Vision Basics','Computer Vision','Udacity'),
(1,1,'employee','Machine Learning Specialization','Machine Learning','Coursera'),
(1,1,'employee','Deep Learning Fundamentals','Deep Learning','Coursera'),
(1,1,'employee','Python for AI & Data Science','Python Programming','Udemy'),
(1,1,'employee','NLP with Python','Natural Language Processing','edX'),
(1,1,'employee','Computer Vision Basics','Computer Vision','Udacity');
INSERT INTO jobs (domain_id,role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(1,1,'student','AI Engineer','6 LPA - 20 LPA','Bangalore, Hyderabad, Pune','Machine Learning','Python'),
(1,1,'student','Machine Learning Engineer','7 LPA - 22 LPA','Bangalore, Chennai, Hyderabad','ML Algorithms','TensorFlow'),
(1,1,'student','Deep Learning Engineer','8 LPA - 25 LPA','Bangalore, Hyderabad','Neural Networks','PyTorch'),
(1,1,'student','NLP Engineer','6 LPA - 18 LPA','Bangalore, Pune, Chennai','NLP','Python'),
(1,1,'student','Computer Vision Engineer','7 LPA - 20 LPA','Bangalore, Hyderabad','Image Processing','OpenCV'),
(1,1,'employee','Senior AI Engineer','15 LPA - 40 LPA','Bangalore, Hyderabad, Pune','Machine Learning','Deep Learning'),
(1,1,'employee','AI Solutions Architect','20 LPA - 50 LPA','Bangalore, Gurgaon, Hyderabad','AI System Design','Cloud AI'),
(1,1,'employee','Lead Machine Learning Engineer','18 LPA - 45 LPA','Bangalore, Chennai, Hyderabad','ML Model Development','TensorFlow / PyTorch'),
(1,1,'employee','AI Research Scientist','12 LPA - 35 LPA','Bangalore, Pune','AI Research','Advanced Algorithms'),
(1,1,'employee','AI Product Engineer','14 LPA - 38 LPA','Bangalore, Mumbai, Hyderabad','AI Product Development','Python & MLOps');
    ----- (Role 2)
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES

-- Easy (7)
(1,2,'Which dataset split is used to train the model?','Training Data','Testing Data','Validation Data','Random Data','Training Data','Level 1 (Easy)'),
(1,2,'Which dataset is used to evaluate final model performance?','Test Data','Training Data','Raw Data','Backup Data','Test Data','Level 1 (Easy)'),
(1,2,'Keras is mainly used for?','Building Deep Learning Models','Web Design','Networking','Database','Building Deep Learning Models','Level 1 (Easy)'),
(1,2,'Which neural network is used for image recognition?','CNN','RNN','KNN','Naive Bayes','CNN','Level 1 (Easy)'),
(1,2,'Which neural network works with sequence data?','RNN','CNN','Decision Tree','SVM','RNN','Level 1 (Easy)'),
(1,2,'Which activation function outputs between 0 and 1?','Sigmoid','ReLU','Tanh','Softmax','Sigmoid','Level 1 (Easy)'),
(1,2,'Which layer reduces feature map size?','Pooling','Convolution','Dense','Input','Pooling','Level 1 (Easy)'),


-- Medium (7)
(1,2,'Which framework is developed by Google for deep learning?','TensorFlow','PyTorch','Keras','Scikit-learn','TensorFlow','Level 2 (Medium)'),
(1,2,'Which framework is widely used in research-based deep learning?','PyTorch','Bootstrap','Laravel','Angular','PyTorch','Level 2 (Medium)'),
(1,2,'Which optimizer is commonly used in deep learning models?','Adam','Bubble Sort','Binary Search','Selection Sort','Adam','Level 2 (Medium)'),
(1,2,'Which activation function is most used in hidden layers?','ReLU','Sigmoid','Softmax','Linear','ReLU','Level 2 (Medium)'),
(1,2,'Which function measures prediction error?','Loss Function','Activation Function','Sorting Function','Search Function','Loss Function','Level 2 (Medium)'),
(1,2,'Which library works with TensorFlow for easy model building?','Keras','Bootstrap','React','Laravel','Keras','Level 2 (Medium)'),
(1,2,'Which tool is used for experiment tracking?','MLflow','Photoshop','AutoCAD','Blender','MLflow','Level 2 (Medium)'),


-- Hard (6)
(1,2,'Which GPU computing platform accelerates deep learning training?','CUDA','Hadoop','Jenkins','Git','CUDA','Level 3 (Hard)'),
(1,2,'Which technique helps prevent overfitting in neural networks?','Dropout','Clustering','Sorting','Indexing','Dropout','Level 3 (Hard)'),
(1,2,'Which layer extracts features in CNN?','Convolution Layer','Output Layer','Input Layer','Dense Layer','Convolution Layer','Level 3 (Hard)'),
(1,2,'Which technique improves model performance by tuning parameters?','Hyperparameter Tuning','Data Deletion','Code Refactoring','Server Restart','Hyperparameter Tuning','Level 3 (Hard)'),
(1,2,'Which deep learning model is used for language translation?','Transformer','Decision Tree','KNN','Linear Regression','Transformer','Level 3 (Hard)'),
(1,2,'Which metric balances precision and recall?','F1 Score','Accuracy','Latency','Throughput','F1 Score','Level 3 (Hard)');
INSERT INTO courses (domain_id,role_id,user_type,course_name,skills_covered,platform) VALUES
(1,2,'student','Python for Deep Learning','Python Programming','Coursera'),
(1,2,'student','Neural Networks and Deep Learning','Neural Networks','Coursera'),
(1,2,'student','TensorFlow Developer Course','TensorFlow','Udemy'),
(1,2,'student','Deep Learning with PyTorch','PyTorch','Udacity'),
(1,2,'student','Data Science Fundamentals','Data Processing','edX'),
(1,2,'employee','Advanced Deep Learning Specialization','Deep Learning Architecture','Coursera'),
(1,2,'employee','Deep Neural Networks','Neural Networks','edX'),
(1,2,'employee','PyTorch for Professionals','PyTorch Development','Udacity'),
(1,2,'employee','MLOps Fundamentals','AI Model Deployment','Coursera'),
(1,2,'employee','CUDA Programming for AI','GPU Computing','Udemy');
INSERT INTO jobs (domain_id,role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(1,2,'student','Junior Deep Learning Engineer','5 LPA - 12 LPA','Bangalore, Hyderabad','Neural Networks','Python'),
(1,2,'student','AI Developer','4 LPA - 10 LPA','Bangalore, Chennai','Machine Learning','TensorFlow'),
(1,2,'student','ML Engineer (Fresher)','5 LPA - 11 LPA','Hyderabad, Pune','ML Models','Python'),
(1,2,'student','Computer Vision Intern','3 LPA - 6 LPA','Bangalore, Pune','Image Processing','OpenCV'),
(1,2,'student','AI Research Intern','3 LPA - 7 LPA','Bangalore','AI Algorithms','Deep Learning'),
(1,2,'employee','Senior Deep Learning Engineer','15 LPA - 40 LPA','Bangalore, Hyderabad','Deep Learning','PyTorch'),
(1,2,'employee','AI Research Scientist','12 LPA - 35 LPA','Bangalore, Pune','AI Research','Neural Networks'),
(1,2,'employee','Lead Machine Learning Engineer','18 LPA - 45 LPA','Bangalore, Hyderabad','ML Models','TensorFlow'),
(1,2,'employee','Computer Vision Specialist','14 LPA - 30 LPA','Bangalore','Image Processing','CNN'),
(1,2,'employee','AI Architect','20 LPA - 50 LPA','Bangalore, Gurgaon','AI Systems','MLOps');
---- (role3)
INSERT INTO quiz_questions 
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level) 
VALUES

-- Easy (7)
(1,3,'Which tool is commonly used for NLP model training and experimentation?','Jupyter Notebook','Photoshop','Blender','Figma','Jupyter Notebook','Level 1 (Easy)'),
(1,3,'Which NLP technique breaks text into smaller units like words?','Tokenization','Clustering','Sorting','Encoding','Tokenization','Level 1 (Easy)'),
(1,3,'Which NLP task converts text from one language to another?','Machine Translation','Sentiment Analysis','Speech Recognition','Topic Modeling','Machine Translation','Level 1 (Easy)'),
(1,3,'Which NLP technique identifies emotions in text?','Sentiment Analysis','Object Detection','Image Classification','Regression','Sentiment Analysis','Level 1 (Easy)'),
(1,3,'Which dataset split is used to evaluate model performance?','Test Data','Training Data','Raw Data','Random Data','Test Data','Level 1 (Easy)'),
(1,3,'Which library is used for industrial NLP pipelines?','SpaCy','Angular','Vue','Django','SpaCy','Level 1 (Easy)'),
(1,3,'Which task summarizes long text into shorter content?','Text Summarization','Tokenization','Stemming','Translation','Text Summarization','Level 1 (Easy)'),


-- Medium (7)
(1,3,'Which model architecture is widely used in modern NLP?','Transformer','CNN','Decision Tree','Naive Bayes','Transformer','Level 2 (Medium)'),
(1,3,'Which task involves converting speech to text?','Speech Recognition','Tokenization','Translation','Summarization','Speech Recognition','Level 2 (Medium)'),
(1,3,'Which NLP model is developed by Google for language understanding?','BERT','GPT','ResNet','AlexNet','BERT','Level 2 (Medium)'),
(1,3,'Which model family is used for text generation?','GPT','CNN','SVM','Decision Tree','GPT','Level 2 (Medium)'),
(1,3,'Which preprocessing technique reduces words to their base form?','Stemming','Sorting','Searching','Indexing','Stemming','Level 2 (Medium)'),
(1,3,'Which vectorization method converts text to numerical vectors?','TF-IDF','JPEG','PNG','MP3','TF-IDF','Level 2 (Medium)'),
(1,3,'BERT is mainly used for?','Language Understanding','Image Processing','Sorting Data','Networking','Language Understanding','Level 2 (Medium)'),


-- Hard (6)
(1,3,'Which library is widely used for advanced NLP models?','Hugging Face Transformers','Bootstrap','Laravel','React','Hugging Face Transformers','Level 3 (Hard)'),
(1,3,'Which preprocessing technique converts words to dictionary form?','Lemmatization','Clustering','Filtering','Ranking','Lemmatization','Level 3 (Hard)'),
(1,3,'Which deep learning model is effective for sequential text data?','RNN','CNN','KNN','Decision Tree','RNN','Level 3 (Hard)'),
(1,3,'Which NLP task extracts key topics from documents?','Topic Modeling','Tokenization','Sorting','Searching','Topic Modeling','Level 3 (Hard)'),
(1,3,'Which evaluation metric is used for NLP classification tasks?','F1 Score','CPU Usage','RAM Speed','Disk Space','F1 Score','Level 3 (Hard)'),
(1,3,'Which model handles long-range dependencies better than RNN?','Transformer','KNN','Decision Tree','Naive Bayes','Transformer','Level 3 (Hard)');
INSERT INTO courses (domain_id,role_id,user_type,course_name,skills_covered,platform) VALUES
(1,3,'student','Python for NLP','Python Programming','Coursera'),
(1,3,'student','Natural Language Processing Fundamentals','Text Processing','edX'),
(1,3,'student','Machine Learning with Python','Machine Learning','Coursera'),
(1,3,'student','NLP with NLTK and SpaCy','NLP Libraries','Udemy'),
(1,3,'student','Deep Learning for NLP','Deep Learning for NLP','Udacity'),
(1,3,'employee','Advanced NLP with Transformers','Advanced NLP','Coursera'),
(1,3,'employee','NLP Specialization','Deep Learning for NLP','Coursera'),
(1,3,'employee','Hugging Face NLP Course','Transformer Models','Hugging Face'),
(1,3,'employee','MLOps for AI Engineers','AI Model Deployment','Udemy'),
(1,3,'employee','LLM Engineering','Large Language Models','DeepLearning.AI');
INSERT INTO jobs (domain_id,role_id,user_type,job_role,salary_range,location,major_skill,strong_skill) VALUES
(1,3,'student','Junior NLP Engineer','5 LPA - 12 LPA','Bangalore, Hyderabad','NLP Models','Python'),
(1,3,'student','AI Developer','4 LPA - 10 LPA','Bangalore, Chennai','Machine Learning','NLP'),
(1,3,'student','NLP Intern','3 LPA - 6 LPA','Bangalore, Pune','Text Processing','Python'),
(1,3,'student','Chatbot Developer','4 LPA - 9 LPA','Hyderabad, Chennai','NLP','Dialogflow'),
(1,3,'student','AI Research Intern','3 LPA - 7 LPA','Bangalore','NLP Algorithms','Deep Learning'),
(1,3,'employee','Senior NLP Engineer','15 LPA - 40 LPA','Bangalore, Hyderabad','NLP Systems','Transformers'),
(1,3,'employee','AI Language Engineer','12 LPA - 30 LPA','Bangalore, Pune','Language Models','Python'),
(1,3,'employee','Conversational AI Engineer','10 LPA - 28 LPA','Hyderabad, Bangalore','Chatbot Systems','Dialogflow'),
(1,3,'employee','NLP Research Scientist','14 LPA - 35 LPA','Bangalore','NLP Research','Deep Learning'),
(1,3,'employee','AI Solutions Architect (NLP)','20 LPA - 50 LPA','Bangalore, Gurgaon','AI Systems','LLMs');
INSERT INTO quiz_questions 
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level) 
VALUES

-- Easy (7)
(1,4,'Which library is commonly used for image processing in Python?','OpenCV','React','Vue','Flask','OpenCV','Level 1 (Easy)'),
(1,4,'Which framework is commonly used to train computer vision models?','PyTorch','Photoshop','Figma','Blender','PyTorch','Level 1 (Easy)'),
(1,4,'Which technique detects objects in images and videos?','Object Detection','Data Mining','Sorting','Indexing','Object Detection','Level 1 (Easy)'),
(1,4,'Which task identifies and labels objects in an image?','Image Classification','Tokenization','Speech Recognition','Clustering','Image Classification','Level 1 (Easy)'),
(1,4,'Which dataset is commonly used for handwritten digit recognition?','MNIST','ImageNet','COCO','CIFAR-100','MNIST','Level 1 (Easy)'),
(1,4,'Which technique identifies edges in images?','Edge Detection','Tokenization','Clustering','Compression','Edge Detection','Level 1 (Easy)'),
(1,4,'YOLO is mainly used for?','Object Detection','Sorting','Clustering','Regression','Object Detection','Level 1 (Easy)'),


-- Medium (7)
(1,4,'Which framework is widely used for deep learning in computer vision?','TensorFlow','Bootstrap','Laravel','Angular','TensorFlow','Level 2 (Medium)'),
(1,4,'Which neural network architecture is widely used for image classification?','CNN','RNN','Decision Tree','Naive Bayes','CNN','Level 2 (Medium)'),
(1,4,'Which model is commonly used for object detection?','YOLO','KNN','Linear Regression','Naive Bayes','YOLO','Level 2 (Medium)'),
(1,4,'Which library provides pre-trained models for computer vision?','Torchvision','Bootstrap','Laravel','NodeJS','Torchvision','Level 2 (Medium)'),
(1,4,'Which technique improves image dataset diversity during training?','Data Augmentation','Data Deletion','Sorting','Compression','Data Augmentation','Level 2 (Medium)'),
(1,4,'Which operation reduces image size while keeping key features?','Pooling','Clustering','Encoding','Filtering','Pooling','Level 2 (Medium)'),
(1,4,'Which convolution layer extracts features from images?','Convolution Layer','Output Layer','Input Layer','Dense Layer','Convolution Layer','Level 2 (Medium)'),


-- Hard (6)
(1,4,'Which dataset is widely used for image recognition benchmarking?','ImageNet','MNIST','CIFAR-10','COCO','ImageNet','Level 3 (Hard)'),
(1,4,'Which architecture is commonly used for image segmentation?','U-Net','Decision Tree','SVM','KNN','U-Net','Level 3 (Hard)'),
(1,4,'Which evaluation metric is commonly used for object detection accuracy?','IoU','CPU Usage','Disk Speed','RAM Size','IoU','Level 3 (Hard)'),
(1,4,'Which model architecture is used for deep residual learning?','ResNet','AlexNet','LeNet','VGG','ResNet','Level 3 (Hard)'),
(1,4,'Which framework supports GPU acceleration for vision models?','CUDA','Bootstrap','Django','Flask','CUDA','Level 3 (Hard)'),
(1,4,'Which task separates objects from the background in an image?','Image Segmentation','Sorting','Indexing','Searching','Image Segmentation','Level 3 (Hard)');
INSERT INTO courses (domain_id,role_id,user_type,course_name,skills_covered,platform) VALUES
(1,4,'student','Python for Computer Vision','Python Programming','Coursera'),
(1,4,'student','Computer Vision Basics','Image Processing','Udacity'),
(1,4,'student','OpenCV for Beginners','OpenCV','Udemy'),
(1,4,'student','Deep Learning for Vision','Deep Learning','Coursera'),
(1,4,'student','CNN for Image Recognition','Neural Networks','edX'),
(1,4,'employee','Advanced Computer Vision','Advanced Computer Vision','Coursera'),
(1,4,'employee','Deep Learning Specialization','Deep Learning for Vision','Coursera'),
(1,4,'employee','OpenCV Advanced Projects','OpenCV Development','Udemy'),
(1,4,'employee','MLOps for AI Engineers','AI Model Deployment','Udemy'),
(1,4,'employee','Computer Vision Nanodegree','Object Detection Models','Udacity');
INSERT INTO jobs (domain_id,role_id,user_type,job_role,salary_range,location,major_skill,strong_skill) VALUES
(1,4,'student','Junior Computer Vision Engineer','5 LPA - 12 LPA','Bangalore, Hyderabad','Image Processing','Python'),
(1,4,'student','AI Developer','4 LPA - 10 LPA','Bangalore, Chennai','Machine Learning','Computer Vision'),
(1,4,'student','Computer Vision Intern','3 LPA - 6 LPA','Bangalore, Pune','Image Analysis','OpenCV'),
(1,4,'student','AI Research Intern','3 LPA - 7 LPA','Bangalore','Vision Algorithms','Deep Learning'),
(1,4,'student','Image Processing Engineer','4 LPA - 9 LPA','Hyderabad, Chennai','Image Processing','CNN'),
(1,4,'employee','Senior Computer Vision Engineer','15 LPA - 40 LPA','Bangalore, Hyderabad','Computer Vision','Deep Learning'),
(1,4,'employee','AI Vision Engineer','12 LPA - 30 LPA','Bangalore, Pune','Image Processing','CNN'),
(1,4,'employee','Autonomous Systems Engineer','18 LPA - 45 LPA','Bangalore, Hyderabad','Vision Systems','Python'),
(1,4,'employee','Computer Vision Research Scientist','14 LPA - 35 LPA','Bangalore','Vision Algorithms','Deep Learning'),
(1,4,'employee','AI Solutions Architect (Vision)','20 LPA - 50 LPA','Bangalore, Gurgaon','AI Systems','MLOps');
INSERT INTO quiz_questions 
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level) 
VALUES
(1,5,'Which algorithm is commonly used for classification problems?','Decision Tree','Bubble Sort','Binary Search','Quick Sort','Decision Tree','Level 2 (Medium)'),
(1,5,'Which algorithm is used to predict continuous values?','Linear Regression','K-Means','Naive Bayes','Decision Tree','Linear Regression','Level 1 (Easy)'),
(1,5,'Which method divides data into training and testing sets?','Train-Test Split','Data Cleaning','Data Mining','Data Sharing','Train-Test Split','Level 1 (Easy)'),
(1,5,'Which algorithm is widely used for clustering?','K-Means','Linear Regression','Logistic Regression','Naive Bayes','K-Means','Level 2 (Medium)'),
(1,5,'Which metric evaluates classification accuracy balance?','F1 Score','RAM Usage','CPU Speed','Disk Size','F1 Score','Level 3 (Hard)'),
(1,5,'Which library is commonly used for machine learning in Python?','Scikit-learn','Laravel','Bootstrap','Angular','Scikit-learn','Level 2 (Medium)'),
(1,5,'Which technique reduces overfitting in machine learning models?','Regularization','Sorting','Indexing','Searching','Regularization','Level 3 (Hard)'),
(1,5,'Which dataset split is used to tune model parameters?','Validation Data','Training Data','Test Data','Random Data','Validation Data','Level 2 (Medium)'),
(1,5,'Which algorithm is used for probabilistic classification?','Naive Bayes','KNN','Random Forest','Decision Tree','Naive Bayes','Level 2 (Medium)'),
(1,5,'Which algorithm uses distance to classify data points?','KNN','SVM','Linear Regression','Decision Tree','KNN','Level 2 (Medium)'),
(1,5,'Which technique converts categorical data into numeric form?','One-Hot Encoding','Sorting','Indexing','Compression','One-Hot Encoding','Level 2 (Medium)'),
(1,5,'Which ensemble learning algorithm combines multiple decision trees?','Random Forest','K-Means','Linear Regression','Naive Bayes','Random Forest','Level 3 (Hard)'),
(1,5,'Which algorithm finds optimal separating hyperplane for classification?','SVM','KNN','Decision Tree','Naive Bayes','SVM','Level 3 (Hard)'),
(1,5,'Which technique improves model performance by tuning parameters?','Hyperparameter Tuning','Data Deletion','Code Refactoring','Server Restart','Hyperparameter Tuning','Level 3 (Hard)'),
(1,5,'Which process removes errors and inconsistencies from data?','Data Cleaning','Data Mining','Data Sharing','Data Compression','Data Cleaning','Level 1 (Easy)'),
(1,5,'Which type of learning uses labeled data?','Supervised Learning','Unsupervised Learning','Reinforcement Learning','Semi-supervised Learning','Supervised Learning','Level 1 (Easy)'),

(1,5,'Which tool is used for data visualization in Python?','Matplotlib','TensorFlow','NumPy','Keras','Matplotlib','Level 1 (Easy)'),

(1,5,'Which file format is commonly used for datasets?','CSV','MP3','JPG','EXE','CSV','Level 1 (Easy)'),

(1,5,'Which operation is used to remove duplicate data?','Deduplication','Sorting','Indexing','Searching','Deduplication','Level 1 (Easy)'),

-- Hard (Adding 1)
(1,5,'Which technique is used to handle imbalanced datasets?','SMOTE','Normalization','Standardization','Tokenization','SMOTE','Level 3 (Hard)');
INSERT INTO courses (domain_id,role_id,user_type,course_name,skills_covered,platform) VALUES
(1,5,'student','Python for AI Research','Python Programming','Coursera'),
(1,5,'student','Machine Learning Specialization','Machine Learning','Coursera'),
(1,5,'student','Deep Learning Fundamentals','Deep Learning','Udemy'),
(1,5,'student','AI Research Methodology','Research Methods','edX'),
(1,5,'student','Data Science for AI','Data Analysis','Udacity'),
(1,5,'employee','Advanced Machine Learning','Advanced Machine Learning','Coursera'),
(1,5,'employee','Deep Learning Specialization','Deep Learning Research','Coursera'),
(1,5,'employee','Machine Learning Research Tools','AI Experimentation','Udemy'),
(1,5,'employee','Advanced Data Science','Data Science','edX'),
(1,5,'employee','LLM Engineering','Large Language Models','DeepLearning.AI');
INSERT INTO jobs (domain_id,role_id,user_type,job_role,salary_range,location,major_skill,strong_skill) VALUES
(1,5,'student','AI Research Intern','3 LPA - 7 LPA','Bangalore, Hyderabad','AI Algorithms','Python'),
(1,5,'student','Junior AI Researcher','5 LPA - 12 LPA','Bangalore, Pune','Machine Learning','Data Analysis'),
(1,5,'student','AI Developer','4 LPA - 10 LPA','Bangalore, Chennai','AI Models','Python'),
(1,5,'student','Data Science Intern','3 LPA - 6 LPA','Bangalore, Hyderabad','Data Analysis','Machine Learning'),
(1,5,'student','ML Engineer (Fresher)','5 LPA - 11 LPA','Hyderabad, Pune','ML Algorithms','Python'),
(1,5,'employee','Senior AI Researcher','18 LPA - 45 LPA','Bangalore, Hyderabad','AI Research','Deep Learning'),
(1,5,'employee','AI Research Scientist','15 LPA - 40 LPA','Bangalore, Pune','ML Algorithms','Python'),
(1,5,'employee','Machine Learning Scientist','14 LPA - 35 LPA','Bangalore, Hyderabad','ML Research','TensorFlow'),
(1,5,'employee','AI Innovation Lead','20 LPA - 50 LPA','Bangalore, Gurgaon','AI Strategy','Research Skills'),
(1,5,'employee','Principal AI Scientist','25 LPA - 60 LPA','Bangalore','Advanced AI Models','Deep Learning');
SELECT * FROM users;
SELECT user_id, full_name, email, password FROM users;
ALTER TABLE jobs CHANGE COLUMN hiring_locations location VARCHAR(200);
-- Only run if the column name in your DB is different from 'location'
SELECT * FROM degrees WHERE degree_name = 'M.Tech';
-- ID 1: UI DESIGNER ---
-- =========================================================
-- DOMAIN 2: DATA SCIENCE (Roles 6-10)
-- =========================================================
-- --- Role 6: Data Analyst ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
(2,6,'Which technique is commonly used to handle missing numerical values in a dataset?','Delete the entire dataset','Replace with mean or median','Convert values to text','Duplicate rows','Replace with mean or median','Level 1 (Easy)'),

(2,6,'Which SQL function returns the total number of rows in a table?','SUM()','COUNT()','TOTAL()','NUMBER()','COUNT()','Level 1 (Easy)'),

(2,6,'Which type of chart is most suitable to show the relationship between two numerical variables?','Pie Chart','Scatter Plot','Line Chart','Bar Chart','Scatter Plot','Level 1 (Easy)'),

(2,6,'In hypothesis testing, what does a p-value less than 0.05 indicate?','Accept the null hypothesis','Reject the null hypothesis','Increase sample size','Data is invalid','Reject the null hypothesis','Level 2 (Medium)'),

(2,6,'Which Excel function is used to calculate the average of values in a range?','MEAN()','AVERAGE()','SUM()','COUNT()','AVERAGE()','Level 1 (Easy)'),

(2,6,'What is the purpose of data normalization?','Remove duplicate records','Scale data to a common range','Delete missing values','Convert numbers to text','Scale data to a common range','Level 2 (Medium)'),

(2,6,'Which SQL join returns only the rows that have matching values in both tables?','LEFT JOIN','RIGHT JOIN','INNER JOIN','FULL JOIN','INNER JOIN','Level 1 (Easy)'),

(2,6,'Which statistical method is commonly used to detect outliers?','Mean','Median','Interquartile Range (IQR)','Frequency','Interquartile Range (IQR)','Level 2 (Medium)'),

(2,6,'Which SQL clause is used with aggregate functions such as SUM() or COUNT()?','ORDER BY','GROUP BY','WHERE','DISTINCT','GROUP BY','Level 1 (Easy)'),

(2,6,'If the correlation coefficient between two variables is 0.9, what does it indicate?','Strong positive relationship','Strong negative relationship','No relationship','Weak relationship','Strong positive relationship','Level 2 (Medium)'),

(2,6,'In A/B testing, what is the primary purpose?','To clean data','To compare two versions of a feature','To store data efficiently','To remove duplicates','To compare two versions of a feature','Level 2 (Medium)'),

(2,6,'Which technique is commonly used to predict numerical outcomes?','Logistic Regression','Linear Regression','K-Means Clustering','Decision Tree Classification','Linear Regression','Level 2 (Medium)'),

(2,6,'What does a correlation coefficient close to -1 represent?','Strong positive correlation','Strong negative correlation','No correlation','Random pattern','Strong negative correlation','Level 2 (Medium)'),

(2,6,'Which data structure is commonly used in data warehouses for analytical queries?','Star Schema','Network Schema','Tree Schema','Relational Schema','Star Schema','Level 3 (Hard)'),

(2,6,'Which Python library is most commonly used for data manipulation and analysis?','NumPy','Pandas','TensorFlow','Matplotlib','Pandas','Level 1 (Easy)'),

(2,6,'Which visualization tool is commonly used for business intelligence dashboards?','Tableau','Photoshop','AutoCAD','Notepad','Tableau','Level 1 (Easy)'),

(2,6,'Which measure represents the middle value in a sorted dataset?','Mean','Median','Mode','Range','Median','Level 1 (Easy)'),

(2,6,'Which SQL command is used to remove duplicate rows from query results?','UNIQUE','DISTINCT','REMOVE','FILTER','DISTINCT','Level 1 (Easy)'),

(2,6,'Which machine learning technique groups similar data points together?','Regression','Classification','Clustering','Prediction','Clustering','Level 2 (Medium)'),

(2,6,'Which metric is commonly used to evaluate regression models?','Accuracy','Precision','Mean Squared Error','Recall','Mean Squared Error','Level 3 (Hard)');INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(2,6,'student','Google Data Analytics Certificate','Spreadsheets, SQL, R, Viz','Coursera'),
(2,6,'student','Data Analyst Bootcamp','Python, SQL, Statistics','Udemy'),
(2,6,'student','Excel to MySQL: Analytic Techniques','Excel, SQL, Tableau','Coursera'),
(2,6,'student','Python for Data Analysis','Pandas, NumPy','Udemy'),
(2,6,'student','Introduction to Power BI','Data Visualization','edX'),
(2,6,'employee','Advanced Data Analytics','Predictive Modeling','Coursera'),
(2,6,'employee','Tableau for Professionals','Advanced Dashboarding','Udemy'),
(2,6,'employee','SQL for Data Science','Complex Queries','Coursera'),
(2,6,'employee','Business Intelligence Strategy','BI Architecture','edX'),
(2,6,'employee','Python Automation for Analysts','Scripting, Automation','Udemy');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(2,6,'student','Junior Data Analyst','4 LPA - 8 LPA','Bangalore, Pune','SQL','Excel'),
(2,6,'student','Data Analyst Intern','3 LPA - 6 LPA','Hyderabad, Chennai','Data Cleaning','Python'),
(2,6,'student','Business Analyst Intern','4 LPA - 7 LPA','Mumbai, Gurgaon','Visualization','PowerBI'),
(2,6,'student','Associate Analyst','5 LPA - 9 LPA','Bangalore','Reporting','SQL'),
(2,6,'student','Operations Analyst','4 LPA - 8 LPA','Pune','Data Tracking','Excel'),
(2,6,'employee','Senior Data Analyst','10 LPA - 20 LPA','Bangalore, Gurgaon','Data Storytelling','Tableau'),
(2,6,'employee','Lead Data Analyst','15 LPA - 28 LPA','Mumbai, Bangalore','Analytics Strategy','Python'),
(2,6,'employee','Analytics Manager','18 LPA - 35 LPA','Hyderabad','Team Management','BI Tools'),
(2,6,'employee','Product Analyst','12 LPA - 25 LPA','Bangalore','Product Metrics','SQL'),
(2,6,'employee','Marketing Data Analyst','8 LPA - 18 LPA','Mumbai','Marketing ROI','Google Analytics');

-- --- Role 7: Data Scientist ---
-- Data Scientist (Questions)
INSERT INTO quiz_questions 
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
(2,7,'Which algorithm is commonly used for classification problems in Data Science?','Linear Regression','Logistic Regression','K-Means Clustering','Apriori','Logistic Regression','Level 1 (Easy)'),
(2,7,'Which Python library is widely used for machine learning?','NumPy','Scikit-learn','Matplotlib','BeautifulSoup','Scikit-learn','Level 1 (Easy)'),
(2,7,'Which evaluation metric is commonly used for classification models?','Mean Squared Error','Accuracy','R-Squared','RMSE','Accuracy','Level 1 (Easy)'),
(2,7,'Which technique is used to reduce the number of features in a dataset?','Feature Scaling','Dimensionality Reduction','Data Cleaning','Data Wrangling','Dimensionality Reduction','Level 2 (Medium)'),
(2,7,'Which algorithm is mainly used for clustering tasks?','Decision Tree','K-Means','Linear Regression','Naive Bayes','K-Means','Level 1 (Easy)'),
(2,7,'What does overfitting mean in a machine learning model?','Model performs well on training data but poorly on new data','Model cannot learn patterns','Model ignores training data','Model only works on small datasets','Model performs well on training data but poorly on new data','Level 2 (Medium)'),
(2,7,'Which technique is used to prevent overfitting in machine learning?','Regularization','Normalization','Sorting','Filtering','Regularization','Level 2 (Medium)'),
(2,7,'Which method is commonly used for splitting a dataset for model evaluation?','Train-Test Split','Data Sorting','Data Duplication','Data Cleaning','Train-Test Split','Level 1 (Easy)'),
(2,7,'Which metric is used to evaluate regression models?','Accuracy','Precision','Mean Squared Error','Recall','Mean Squared Error','Level 2 (Medium)'),
(2,7,'Which algorithm is based on Bayes theorem?','Naive Bayes','KNN','Decision Tree','SVM','Naive Bayes','Level 2 (Medium)'),
(2,7,'Which deep learning library is developed by Google?','TensorFlow','PyTorch','Scikit-learn','Pandas','TensorFlow','Level 1 (Easy)'),
(2,7,'Which technique is used to select the most important features in a dataset?','Feature Selection','Data Encoding','Data Cleaning','Sampling','Feature Selection','Level 2 (Medium)'),
(2,7,'Which model is commonly used for predicting continuous values?','Logistic Regression','Linear Regression','KNN Classification','Naive Bayes','Linear Regression','Level 1 (Easy)'),
(2,7,'Which concept refers to adjusting model parameters to minimize error?','Hyperparameter Tuning','Model Training','Feature Engineering','Gradient Descent','Gradient Descent','Level 3 (Hard)'),
(2,7,'Which method is used to evaluate model performance using multiple training and testing splits?','Cross Validation','Normalization','Standardization','Clustering','Cross Validation','Level 2 (Medium)'),
(2,7,'Which algorithm is commonly used for recommendation systems?','K-Means','Collaborative Filtering','Linear Regression','Decision Tree','Collaborative Filtering','Level 2 (Medium)'),
(2,7,'Which process converts categorical variables into numerical format?','Encoding','Normalization','Sorting','Filtering','Encoding','Level 1 (Easy)'),
(2,7,'Which technique scales data to have mean 0 and standard deviation 1?','Normalization','Standardization','Encoding','Sampling','Standardization','Level 2 (Medium)'),
(2,7,'Which deep learning architecture is commonly used for image recognition?','CNN','RNN','KNN','Naive Bayes','CNN','Level 2 (Medium)'),
(2,7,'Which algorithm is commonly used for time series forecasting?','ARIMA','K-Means','Decision Tree','Naive Bayes','ARIMA','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(2,7,'student','IBM Data Science Professional Certificate','Python, SQL, ML','Coursera'),
(2,7,'student','Applied Data Science with Python','Machine Learning, Plotting','Coursera'),
(2,7,'student','Data Science A-Z','Preprocessing, Modeling','Udemy'),
(2,7,'student','Statistics for Data Science','Probability, Hypothesis Testing','edX'),
(2,7,'student','Machine Learning for All','ML Concepts','Coursera'),
(2,7,'employee','Advanced Data Science Specialization','Deep Learning, Signal Processing','Coursera'),
(2,7,'employee','Feature Engineering for ML','Data Preparation','Udemy'),
(2,7,'employee','Bayesian Statistics','Advanced Stats','Coursera'),
(2,7,'employee','Deploying ML Models','Flask, Docker, Cloud','Udemy'),
(2,7,'employee','Big Data Analysis with Spark','Big Data Processing','edX');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(2,7,'student','Junior Data Scientist','6 LPA - 12 LPA','Bangalore, Hyderabad','Machine Learning','Python'),
(2,7,'student','Data Science Intern','4 LPA - 8 LPA','Pune, Chennai','Statistics','SQL'),
(2,7,'student','Associate Data Scientist','7 LPA - 14 LPA','Bangalore','Data Modeling','Scikit-Learn'),
(2,7,'student','Trainee Data Scientist','5 LPA - 10 LPA','Gurgaon','Math/Stats','Python'),
(2,7,'student','Research Analyst','5 LPA - 11 LPA','Hyderabad','Research','Data Mining'),
(2,7,'employee','Senior Data Scientist','18 LPA - 35 LPA','Bangalore, Mumbai','Advanced ML','Deep Learning'),
(2,7,'employee','Principal Data Scientist','30 LPA - 60 LPA','Bangalore','AI Strategy','System Design'),
(2,7,'employee','Lead Data Scientist','22 LPA - 45 LPA','Gurgaon, Hyderabad','Team Leadership','NLP/Vision'),
(2,7,'employee','Applied Scientist','20 LPA - 40 LPA','Bangalore','Algorithm Design','C++/Python'),
(2,7,'employee','Data Science Manager','25 LPA - 50 LPA','Pune, Bangalore','Project Management','Analytics');
-- --- Role 8: Data Engineer ---
-- ML Engineer (Questions)
INSERT INTO quiz_questions 
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
(2,8,'Which library is widely used for building deep learning models?','TensorFlow','NumPy','Pandas','Matplotlib','TensorFlow','Level 1 (Easy)'),
(2,8,'Which technique is used to evaluate model performance on unseen data?','Train Test Split','Data Cleaning','Feature Scaling','Data Encoding','Train Test Split','Level 1 (Easy)'),(2,8,'Which metric is commonly used for evaluating classification models?','Accuracy','Mean','Median','Variance','Accuracy','Level 1 (Easy)'),
(2,8,'Which process involves converting categorical data into numerical form?','Encoding','Sorting','Filtering','Clustering','Encoding','Level 1 (Easy)'),
(2,8,'Which ML algorithm is commonly used for image recognition tasks?','Convolutional Neural Network','Linear Regression','K-Means','Naive Bayes','Convolutional Neural Network','Level 2 (Medium)'),
(2,8,'Which concept refers to tuning parameters that control the learning process?','Hyperparameter Tuning','Data Cleaning','Feature Removal','Data Storage','Hyperparameter Tuning','Level 2 (Medium)'),
(2,8,'Which framework is developed by Facebook for deep learning?','PyTorch','TensorFlow','Scikit-learn','Keras','PyTorch','Level 1 (Easy)'),
(2,8,'Which method is used to improve model generalization by training on multiple subsets of data?','Cross Validation','Normalization','Clustering','Sampling','Cross Validation','Level 2 (Medium)'),
(2,8,'Which technique scales numerical values to a specific range?','Normalization','Data Wrangling','Feature Selection','Sampling','Normalization','Level 1 (Easy)'),
(2,8,'Which tool is commonly used to track machine learning experiments?','MLflow','Photoshop','Excel','Figma','MLflow','Level 2 (Medium)'),
(2,8,'Which concept refers to updating model parameters using gradients?','Gradient Descent','Data Encoding','Feature Scaling','Clustering','Gradient Descent','Level 3 (Hard)'),
(2,8,'Which model type is mainly used for predicting continuous values?','Regression','Classification','Clustering','Association','Regression','Level 1 (Easy)'),
(2,8,'Which step involves selecting the most important variables for model training?','Feature Selection','Data Storage','Data Encoding','Data Filtering','Feature Selection','Level 2 (Medium)'),
(2,8,'Which library is commonly used for numerical computations in machine learning?','NumPy','Django','Flask','Bootstrap','NumPy','Level 1 (Easy)'),
(2,8,'Which technique is used to prevent overfitting in machine learning models?','Regularization','Sorting','Filtering','Compression','Regularization','Level 2 (Medium)'),
(2,8,'Which architecture is commonly used for natural language processing tasks?','RNN','CNN','K-Means','Decision Tree','RNN','Level 2 (Medium)'),
(2,8,'Which technique randomly drops neurons during training to reduce overfitting?','Dropout','Normalization','Sampling','Filtering','Dropout','Level 2 (Medium)'),
(2,8,'Which library is commonly used for data visualization in Python?','Matplotlib','Django','Spring','Laravel','Matplotlib','Level 1 (Easy)'),
(2,8,'Which process automatically searches for the best hyperparameters for a model?','Grid Search','Sorting','Filtering','Sampling','Grid Search','Level 3 (Hard)'),
(2,8,'Which concept refers to deploying a trained model into a production environment?','Model Deployment','Data Cleaning','Feature Scaling','Clustering','Model Deployment','Level 2 (Medium)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(2,8,'student','Data Engineering Basics','ETL, SQL, Python','Coursera'),
(2,8,'student','Big Data Fundamentals','Hadoop, Spark','Udemy'),
(2,8,'student','Google Cloud Data Engineering','BigQuery, Dataflow','Coursera'),
(2,8,'student','SQL for Data Engineering','Advanced SQL, Warehousing','Udacity'),
(2,8,'student','Python for Data Engineering','Scripting, Airflow','Udemy'),
(2,8,'employee','Advanced Data Engineering','Streaming Data, Kafka','Coursera'),
(2,8,'employee','Spark and Hadoop for Big Data','Distributed Computing','Udemy'),
(2,8,'employee','Data Warehouse Architecture','Snowflake, Redshift','edX'),
(2,8,'employee','NoSQL Database Masterclass','MongoDB, Cassandra','Udemy'),
(2,8,'employee','Cloud Data Architect','AWS/Azure Data Architecture','Coursera');

INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(2,8,'student','Junior Data Engineer','5 LPA - 10 LPA','Bangalore, Pune','SQL','Python'),
(2,8,'student','Big Data Intern','4 LPA - 8 LPA','Hyderabad','Hadoop','Spark'),
(2,8,'student','ETL Developer','5 LPA - 11 LPA','Chennai, Bangalore','ETL Tools','SQL'),
(2,8,'student','Cloud Data Trainee','5 LPA - 9 LPA','Bangalore','Cloud Basics','Database'),
(2,8,'student','SQL Developer','4 LPA - 8 LPA','Mumbai','Database Design','SQL'),
(2,8,'employee','Senior Data Engineer','18 LPA - 35 LPA','Bangalore, Hyderabad','Big Data Architecture','Spark'),
(2,8,'employee','Data Architect','25 LPA - 55 LPA','Bangalore','System Design','Cloud Services'),
(2,8,'employee','Big Data Lead','20 LPA - 40 LPA','Gurgaon','Distributed Systems','Kafka'),
(2,8,'employee','Analytics Engineer','15 LPA - 30 LPA','Bangalore','dbt','Data Modeling'),
(2,8,'employee','Database Reliability Engineer','18 LPA - 38 LPA','Hyderabad','DB Performance','Cloud Infra');
-- --- Role 9: ML Engineer ---
-- ML Engineer (Questions)
INSERT INTO quiz_questions 
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
(2,9,'Which library is widely used for building deep learning models?','TensorFlow','NumPy','Pandas','Matplotlib','TensorFlow','Level 1 (Easy)'),
(2,9,'Which technique is used to evaluate model performance on unseen data?','Train Test Split','Data Cleaning','Feature Scaling','Data Encoding','Train Test Split','Level 1 (Easy)'),
(2,9,'Which metric is commonly used for evaluating classification models?','Accuracy','Mean','Median','Variance','Accuracy','Level 1 (Easy)'),
(2,9,'Which process involves converting categorical data into numerical form?','Encoding','Sorting','Filtering','Clustering','Encoding','Level 1 (Easy)'),
(2,9,'Which ML algorithm is commonly used for image recognition tasks?','Convolutional Neural Network','Linear Regression','K-Means','Naive Bayes','Convolutional Neural Network','Level 2 (Medium)'),
(2,9,'Which concept refers to tuning parameters that control the learning process?','Hyperparameter Tuning','Data Cleaning','Feature Removal','Data Storage','Hyperparameter Tuning','Level 2 (Medium)'),
(2,9,'Which framework is developed by Facebook for deep learning?','PyTorch','TensorFlow','Scikit-learn','Keras','PyTorch','Level 1 (Easy)'),
(2,9,'Which method is used to improve model generalization by training on multiple subsets of data?','Cross Validation','Normalization','Clustering','Sampling','Cross Validation','Level 2 (Medium)'),
(2,9,'Which technique scales numerical values to a specific range?','Normalization','Data Wrangling','Feature Selection','Sampling','Normalization','Level 1 (Easy)'),
(2,9,'Which tool is commonly used to track machine learning experiments?','MLflow','Photoshop','Excel','Figma','MLflow','Level 2 (Medium)'),
(2,9,'Which concept refers to updating model parameters using gradients?','Gradient Descent','Data Encoding','Feature Scaling','Clustering','Gradient Descent','Level 3 (Hard)'),
(2,9,'Which model type is mainly used for predicting continuous values?','Regression','Classification','Clustering','Association','Regression','Level 1 (Easy)'),
(2,9,'Which step involves selecting the most important variables for model training?','Feature Selection','Data Storage','Data Encoding','Data Filtering','Feature Selection','Level 2 (Medium)'),
(2,9,'Which library is commonly used for numerical computations in machine learning?','NumPy','Django','Flask','Bootstrap','NumPy','Level 1 (Easy)'),
(2,9,'Which technique is used to prevent overfitting in machine learning models?','Regularization','Sorting','Filtering','Compression','Regularization','Level 2 (Medium)'),
(2,9,'Which architecture is commonly used for natural language processing tasks?','RNN','CNN','K-Means','Decision Tree','RNN','Level 2 (Medium)'),
(2,9,'Which technique randomly drops neurons during training to reduce overfitting?','Dropout','Normalization','Sampling','Filtering','Dropout','Level 2 (Medium)'),
(2,9,'Which library is commonly used for data visualization in Python?','Matplotlib','Django','Spring','Laravel','Matplotlib','Level 1 (Easy)'),
(2,9,'Which process automatically searches for the best hyperparameters for a model?','Grid Search','Sorting','Filtering','Sampling','Grid Search','Level 3 (Hard)'),
(2,9,'Which concept refers to deploying a trained model into a production environment?','Model Deployment','Data Cleaning','Feature Scaling','Clustering','Model Deployment','Level 2 (Medium)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(2,9,'student','Machine Learning Engineering for Production','MLOps, Deployment','Coursera'),
(2,9,'student','AWS Machine Learning','SageMaker, Cloud ML','Udemy'),
(2,9,'student','Docker and Kubernetes for ML','Containerization','Udemy'),
(2,9,'student','TensorFlow Deployment','Mobile/Web Deployment','Coursera'),
(2,9,'student','Feature Store & Pipelines','Data Pipelines','edX'),
(2,9,'employee','Advanced MLOps Specialization','CI/CD for ML','Coursera'),
(2,9,'employee','Scalable Machine Learning','Distributed Training','Udacity'),
(2,9,'employee','Model Monitoring & Governance','Model Drift, Bias','Coursera'),
(2,9,'employee','Kubeflow Fundamentals','Orchestration','Udemy'),
(2,9,'employee','Edge AI Engineering','IoT Deployment','Coursera');

INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(2,9,'student','Junior ML Engineer','6 LPA - 12 LPA','Bangalore, Hyderabad','Python','Scikit-Learn'),
(2,9,'student','AI/ML Intern','4 LPA - 8 LPA','Pune','Model Training','TensorFlow'),
(2,9,'student','Data Science Engineer','6 LPA - 13 LPA','Bangalore','ML Algorithms','SQL'),
(2,9,'student','Python ML Developer','5 LPA - 10 LPA','Chennai','Coding','API Design'),
(2,9,'student','Junior MLOps Engineer','7 LPA - 14 LPA','Bangalore','Docker','Cloud Basics'),
(2,9,'employee','Senior ML Engineer','20 LPA - 45 LPA','Bangalore, Gurgaon','System Design','Kubernetes'),
(2,9,'employee','MLOps Lead','25 LPA - 50 LPA','Bangalore','Infrastructure','CI/CD'),
(2,9,'employee','Staff Machine Learning Engineer','35 LPA - 70 LPA','Hyderabad','Scalability','Algorithm Optimization'),
(2,9,'employee','AI Infrastructure Engineer','20 LPA - 40 LPA','Bangalore','GPU Computing','Cloud Architecture'),
(2,9,'employee','Recommendation Systems Eng','22 LPA - 48 LPA','Bangalore','RecSys','Deep Learning');
-- --- Role 10: Business Analyst (Intelligent) ---
-- AI Engineer (Questions)
INSERT INTO quiz_questions 
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
(2,10,'Which field focuses on creating machines that can perform tasks requiring human intelligence?','Artificial Intelligence','Cyber Security','Cloud Computing','Networking','Artificial Intelligence','Level 1 (Easy)'),
(2,10,'Which programming language is most commonly used for AI development?','Python','HTML','CSS','PHP','Python','Level 1 (Easy)'),
(2,10,'Which AI technique allows machines to learn from data?','Machine Learning','Data Mining','Web Development','Networking','Machine Learning','Level 1 (Easy)'),
(2,10,'Which algorithm is commonly used for classification tasks?','Logistic Regression','Linear Regression','K-Means','Apriori','Logistic Regression','Level 1 (Easy)'),(2,10,'Which branch of AI focuses on understanding human language?','Natural Language Processing','Computer Vision','Robotics','Expert Systems','Natural Language Processing','Level 1 (Easy)'),
(2,10,'Which technology enables computers to interpret and understand images?','Computer Vision','Speech Recognition','Data Mining','Robotics','Computer Vision','Level 2 (Medium)'),
(2,10,'Which neural network is commonly used for image recognition?','Convolutional Neural Network','Recurrent Neural Network','K-Means','Decision Tree','Convolutional Neural Network','Level 2 (Medium)'),
(2,10,'Which neural network architecture is suitable for sequential data like text?','Recurrent Neural Network','Convolutional Neural Network','Decision Tree','Random Forest','Recurrent Neural Network','Level 2 (Medium)'),
(2,10,'Which deep learning framework is developed by Google?','TensorFlow','PyTorch','Scikit-learn','Pandas','TensorFlow','Level 1 (Easy)'),
(2,10,'Which library is commonly used for natural language processing in Python?','NLTK','NumPy','Matplotlib','Flask','NLTK','Level 2 (Medium)'),(2,10,'Which technique is used to convert text into numerical format for AI models?','Vectorization','Sorting','Filtering','Compression','Vectorization','Level 2 (Medium)'),
(2,10,'Which algorithm is widely used for recommendation systems?','Collaborative Filtering','Linear Regression','K-Means','Naive Bayes','Collaborative Filtering','Level 2 (Medium)'),
(2,10,'Which evaluation metric is commonly used for classification models?','Accuracy','Mean','Median','Variance','Accuracy','Level 1 (Easy)'),
(2,10,'Which technique is used to prevent overfitting in deep learning models?','Dropout','Sorting','Filtering','Encoding','Dropout','Level 2 (Medium)'),
(2,10,'Which concept refers to machines understanding and generating human language?','Natural Language Processing','Computer Vision','Robotics','Data Mining','Natural Language Processing','Level 1 (Easy)'),
(2,10,'Which algorithm is commonly used for clustering in AI?','K-Means','Linear Regression','Decision Tree','Naive Bayes','K-Means','Level 1 (Easy)'),
(2,10,'Which AI system is designed to simulate human decision-making?','Expert System','Compiler','Database','Operating System','Expert System','Level 2 (Medium)'),
(2,10,'Which technique allows AI models to learn by interacting with an environment?','Reinforcement Learning','Supervised Learning','Unsupervised Learning','Transfer Learning','Reinforcement Learning','Level 3 (Hard)'),
(2,10,'Which model architecture is used in modern NLP systems like chatbots?','Transformer','Decision Tree','Naive Bayes','KNN','Transformer','Level 3 (Hard)'),
(2,10,'Which process involves deploying AI models into real-world applications?','Model Deployment','Data Cleaning','Feature Scaling','Clustering','Model Deployment','Level 2 (Medium)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(2,10,'student','Business Analytics Specialization','Data Driven Decision Making','Coursera'),
(2,10,'student','Agile Business Analysis','Scrum, Kanban','Udemy'),
(2,10,'student','Tableau for Business Intelligence','Visualizing KPIs','Coursera'),
(2,10,'student','SQL for Business Analysis','Querying Data','Udemy'),
(2,10,'student','Requirement Gathering Masterclass','Documentation, Stakeholders','Udemy'),
(2,10,'employee','Advanced Business Analytics','Predictive Strategy','Coursera'),
(2,10,'employee','Product Management for BAs','Product Lifecycle','edX'),
(2,10,'employee','Six Sigma Green Belt','Process Improvement','Coursera'),
(2,10,'employee','Data Storytelling for Business','Communication','Udemy'),
(2,10,'employee','Digital Transformation Strategy','Tech Integration','Coursera');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(2,10,'student','Junior Business Analyst','5 LPA - 9 LPA','Mumbai, Bangalore','Communication','Excel'),
(2,10,'student','BA Intern','3 LPA - 6 LPA','Pune, Gurgaon','Documentation','Process Flow'),
(2,10,'student','Management Trainee','6 LPA - 10 LPA','Bangalore','Strategy','Analysis'),
(2,10,'student','Data Analyst (Business Focus)','5 LPA - 9 LPA','Chennai','SQL','Reporting'),
(2,10,'student','Associate Consultant','6 LPA - 12 LPA','Mumbai','Problem Solving','Research'),
(2,10,'employee','Senior Business Analyst','12 LPA - 22 LPA','Bangalore, Hyderabad','Stakeholder Mgmt','Domain Knowledge'),
(2,10,'employee','Product Owner','18 LPA - 35 LPA','Bangalore','Agile','Product Strategy'),
(2,10,'employee','Business Intelligence Manager','15 LPA - 30 LPA','Gurgaon','BI Strategy','Team Lead'),
(2,10,'employee','Strategy Consultant','20 LPA - 45 LPA','Mumbai','Strategic Planning','Financial Modeling'),
(2,10,'employee','Technical Business Analyst','14 LPA - 28 LPA','Bangalore','API/SQL','System Design');
-- DOMAIN 3: DEVELOPMENT (Roles 11-15)
-- --- Role 11: Software Developer ---
INSERT INTO quiz_questions 
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES

-- EASY (7)
(3,11,'Which software manages code versions?','Git','Word','Excel','PowerPoint','Git','Level 1 (Easy)'),
(3,11,'What does OOP stand for?','Object Oriented Programming','Only Online Protocol','Open Operating Platform','Over Optimized Process','Object Oriented Programming','Level 1 (Easy)'),
(3,11,'Which data structure is LIFO (Last In First Out)?','Stack','Queue','Array','Tree','Stack','Level 1 (Easy)'),
(3,11,'Which language is mainly used to structure web pages?','HTML','Python','Java','C++','HTML','Level 1 (Easy)'),
(3,11,'Which language runs in the browser?','JavaScript','Java','Python','C#','JavaScript','Level 1 (Easy)'),
(3,11,'Which platform is commonly used to host Git repositories?','GitHub','Photoshop','Excel','Word','GitHub','Level 1 (Easy)'),
(3,11,'Which SQL command retrieves data from a table?','SELECT','INSERT','UPDATE','DELETE','SELECT','Level 1 (Easy)'),

-- MEDIUM (7)
(3,11,'Which concept hides implementation details?','Encapsulation','Looping','Variables','Printing','Encapsulation','Level 2 (Medium)'),
(3,11,'What is the purpose of a debugger?','Find and fix errors','Write code faster','Design UI','Manage databases','Find and fix errors','Level 2 (Medium)'),
(3,11,'Which HTTP method retrieves data from a server?','GET','POST','PUT','DELETE','GET','Level 2 (Medium)'),
(3,11,'Which Git command uploads code to a remote repository?','git push','git pull','git add','git init','git push','Level 2 (Medium)'),
(3,11,'Which type of error occurs during program execution?','Runtime Error','Syntax Error','Compile Error','Logical Error','Runtime Error','Level 2 (Medium)'),
(3,11,'Which tool is used for API testing?','Postman','Eclipse','Excel','Word','Postman','Level 2 (Medium)'),
(3,11,'Which architecture pattern stands for Model View Controller?','MVC','MVP','MVVM','API','MVC','Level 2 (Medium)'),

-- HARD (6)
(3,11,'Which programming concept allows code reuse using existing classes?','Inheritance','Encapsulation','Polymorphism','Abstraction','Inheritance','Level 3 (Hard)'),
(3,11,'Which file extension is used for JavaScript files?','.js','.java','.py','.cpp','.js','Level 3 (Hard)'),
(3,11,'Which data structure follows FIFO (First In First Out)?','Queue','Stack','Array','Tree','Queue','Level 3 (Hard)'),
(3,11,'Which Java keyword is used to create an object?','new','class','this','import','new','Level 3 (Hard)'),
(3,11,'Which database language is used to query data?','SQL','HTML','CSS','XML','SQL','Level 3 (Hard)'),
(3,11,'Which language is used for styling web pages?','CSS','C','Java','PHP','CSS','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(3,11,'student','Java Programming Masterclass','Java, OOP, Collections','Udemy'),
(3,11,'student','Python for Everybody','Python Basics, Data Structures','Coursera'),
(3,11,'student','Algorithms and Data Structures','Sorting, Searching, Trees','edX'),
(3,11,'student','Git and GitHub Essentials','Version Control','Udemy'),
(3,11,'student','Clean Code Principles','Coding Standards','Coursera'),
(3,11,'employee','Advanced Design Patterns','Singleton, Factory, Observer','Udemy'),
(3,11,'employee','System Design Fundamentals','Scalability, Load Balancing','Coursera'),
(3,11,'employee','Microservices Architecture','Distributed Systems','Udacity'),
(3,11,'employee','Secure Coding Practices','Security, OWASP','Coursera'),
(3,11,'employee','High Performance Computing','Concurrency, Multithreading','edX');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(3,11,'student','Junior Software Engineer','4 LPA - 9 LPA','Bangalore, Pune','Java/C++','Problem Solving'),
(3,11,'student','Software Developer Intern','3 LPA - 6 LPA','Hyderabad','Coding','Debugging'),
(3,11,'student','Graduate Engineer Trainee','4 LPA - 7 LPA','Chennai, Mumbai','Basics','Communication'),
(3,11,'student','Associate Software Developer','5 LPA - 10 LPA','Bangalore','OOP','SQL'),
(3,11,'student','Python Developer (Fresher)','4 LPA - 8 LPA','Gurgaon','Python','Frameworks'),
(3,11,'employee','Senior Software Engineer','12 LPA - 28 LPA','Bangalore, Hyderabad','System Design','Architecture'),
(3,11,'employee','Tech Lead','20 LPA - 40 LPA','Bangalore','Leadership','Design Patterns'),
(3,11,'employee','Staff Engineer','30 LPA - 60 LPA','Remote, Bangalore','Scalability','Strategic Tech'),
(3,11,'employee','Backend Specialist','15 LPA - 30 LPA','Pune','API Design','Database Optimization'),
(3,11,'employee','Software Consultant','12 LPA - 25 LPA','Mumbai','Solutioning','Client Mgmt');
-- --- Role 12: Web Developer ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES

-- EASY (7)
(3,12,'Which language structures a web page?','HTML','CSS','JavaScript','Python','HTML','Level 1 (Easy)'),
(3,12,'Which language styles a web page?','CSS','HTML','SQL','C++','CSS','Level 1 (Easy)'),
(3,12,'Which tag creates a hyperlink?','<a>','<p>','<div>','<img>','<a>','Level 1 (Easy)'),
(3,12,'Which HTML tag is used to display an image?','<img>','<image>','<pic>','<src>','<img>','Level 1 (Easy)'),
(3,12,'Which CSS property changes text color?','color','font-style','background','text-align','color','Level 1 (Easy)'),
(3,12,'Which HTML element defines the largest heading?','<h1>','<h6>','<head>','<title>','<h1>','Level 1 (Easy)'),
(3,12,'Which HTML tag is used for paragraph text?','<p>','<para>','<text>','<t>','<p>','Level 1 (Easy)'),

-- MEDIUM (7)
(3,12,'What does DOM stand for?','Document Object Model','Data Over Mobile','Disk Operating Mode','Digital Online Media','Document Object Model','Level 2 (Medium)'),
(3,12,'Bootstrap is a framework for?','CSS/UI','Database','Backend','Security','CSS/UI','Level 2 (Medium)'),
(3,12,'Which JavaScript keyword declares a variable?','let','style','select','create','let','Level 2 (Medium)'),
(3,12,'Which HTTP method retrieves data from a server?','GET','POST','PUT','DELETE','GET','Level 2 (Medium)'),
(3,12,'Which symbol represents ID selector in CSS?','#','.','$','@','#','Level 2 (Medium)'),
(3,12,'Which JavaScript function shows an alert box?','alert()','message()','print()','popup()','alert()','Level 2 (Medium)'),
(3,12,'Which CSS property controls spacing inside an element?','padding','margin','border','space','padding','Level 2 (Medium)'),

-- HARD (6)
(3,12,'Which JavaScript method prints data to console?','console.log()','print()','log.console()','write()','console.log()','Level 3 (Hard)'),
(3,12,'Which HTML attribute opens a link in a new tab?','target="_blank"','href="_new"','open="_tab"','link="_blank"','target="_blank"','Level 3 (Hard)'),
(3,12,'Which CSS property sets the background color?','background-color','bgcolor','color','style','background-color','Level 3 (Hard)'),
(3,12,'Which attribute specifies the path of an image?','src','href','alt','link','src','Level 3 (Hard)'),
(3,12,'Which JavaScript event triggers when a button is clicked?','onclick','onhover','onpress','onchange','onclick','Level 3 (Hard)'),
(3,12,'Which HTML tag is used to create a table?','<table>','<tab>','<tr>','<td>','<table>','Level 3 (Hard)');INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(3,12,'student','The Complete Web Developer Bootcamp','HTML, CSS, JS, Node','Udemy'),
(3,12,'student','JavaScript Algorithms and Data Structures','JS Logic','freeCodeCamp'),
(3,12,'student','React - The Complete Guide','React, Hooks, Redux','Udemy'),
(3,12,'student','Responsive Web Design','Flexbox, Grid, Media Queries','Coursera'),
(3,12,'student','Web Accessibility (A11y)','Inclusive Design','edX'),
(3,12,'employee','Advanced React and Redux','State Management','Udemy'),
(3,12,'employee','Web Performance Optimization','Core Web Vitals','Coursera'),
(3,12,'employee','Next.js & SSR','Server Side Rendering','Udemy'),
(3,12,'employee','TypeScript for Developers','Static Typing','Coursera'),
(3,12,'employee','Progressive Web Apps (PWA)','Offline Web Apps','Udacity');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(3,12,'student','Junior Web Developer','3 LPA - 7 LPA','Bangalore, Chennai','HTML/CSS','JavaScript'),
(3,12,'student','Frontend Intern','2 LPA - 5 LPA','Remote, Pune','React basics','UI Implementation'),
(3,12,'student','UI Developer','4 LPA - 8 LPA','Hyderabad','CSS','Responsive Design'),
(3,12,'student','PHP Developer','3 LPA - 6 LPA','Mumbai','PHP','MySQL'),
(3,12,'student','WordPress Developer','3 LPA - 5 LPA','Freelance','CMS','Customization'),
(3,12,'employee','Senior Frontend Engineer','12 LPA - 25 LPA','Bangalore','React/Vue','Architecture'),
(3,12,'employee','UI Architect','20 LPA - 40 LPA','Gurgaon','Frontend Infra','Design Systems'),
(3,12,'employee','Lead Web Developer','15 LPA - 30 LPA','Hyderabad','Team Lead','Code Quality'),
(3,12,'employee','JavaScript Specialist','10 LPA - 22 LPA','Bangalore','Vanilla JS','Performance'),
(3,12,'employee','Full Stack Web Dev (Senior)','14 LPA - 28 LPA','Pune','MERN Stack','Deployment');
-- --- Role 13: Full Stack Developer ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES

-- EASY (7)
(3,13,'Which technology is used for version control?','Git','Docker','Kubernetes','Postman','Git','Level 1 (Easy)'),
(3,13,'JSON stands for?','JavaScript Object Notation','Java Source Open Network','Just Some Object Name','Join Server On Net','JavaScript Object Notation','Level 1 (Easy)'),
(3,13,'Which API format is lightweight and widely used?','JSON','XML','HTML','CSV','JSON','Level 1 (Easy)'),
(3,13,'Which command initializes a Git repository?','git init','git push','git clone','git commit','git init','Level 1 (Easy)'),
(3,13,'Which command installs Node packages?','npm install','node start','npm run','install node','npm install','Level 1 (Easy)'),
(3,13,'Which command starts a Node.js application?','node app.js','npm install','git push','node stop','node app.js','Level 1 (Easy)'),
(3,13,'Which implies working on both client and server side?','Full Stack','Frontend','Backend','Database Admin','Full Stack','Level 1 (Easy)'),

-- MEDIUM (7)
(3,13,'What does MERN stand for?','MongoDB Express React Node','Money Earn Run Now','Model Entity Relation Network','Mobile Electronic Radio Net','MongoDB Express React Node','Level 2 (Medium)'),
(3,13,'Which backend framework is used with Node.js?','Express.js','Bootstrap','Tailwind','React','Express.js','Level 2 (Medium)'),
(3,13,'REST APIs communicate using?','HTTP Methods','Bluetooth','Radio Waves','Telepathy','HTTP Methods','Level 2 (Medium)'),
(3,13,'Which database is used in MERN stack?','MongoDB','MySQL','Oracle','SQLite','MongoDB','Level 2 (Medium)'),
(3,13,'Which JavaScript runtime environment is used for backend?','Node.js','React','Angular','Vue','Node.js','Level 2 (Medium)'),
(3,13,'Which HTTP status code means success?','200','404','500','301','200','Level 2 (Medium)'),
(3,13,'Which tool is commonly used for API testing?','Postman','Excel','Photoshop','Word','Postman','Level 2 (Medium)'),

-- HARD (6)
(3,13,'Which React hook manages state in a component?','useState','useEffect','useRef','useMemo','useState','Level 3 (Hard)'),
(3,13,'Which HTTP method updates existing data?','PUT','GET','POST','FETCH','PUT','Level 3 (Hard)'),
(3,13,'Which tool manages project dependencies in Node.js?','npm','Git','Docker','Webpack','npm','Level 3 (Hard)'),
(3,13,'Which environment file stores configuration variables?','.env','config.js','settings.json','data.env','.env','Level 3 (Hard)'),
(3,13,'Which database query retrieves data?','find()','delete()','drop()','remove()','find()','Level 3 (Hard)'),
(3,13,'Which framework is used to build frontend UI in MERN?','React','Django','Laravel','Spring','React','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(3,13,'student','Full Stack Web Development Bootcamp','MERN Stack','Udemy'),
(3,13,'student','Django for Everybody','Python, Django, SQL','Coursera'),
(3,13,'student','Angular & NodeJS - The MEAN Stack','Angular, Node','Udemy'),
(3,13,'student','API Development with Postman','REST, Testing','Coursera'),
(3,13,'student','Introduction to Databases','SQL vs NoSQL','edX'),
(3,13,'employee','Microservices with Node.js and React','Distributed Architecture','Udemy'),
(3,13,'employee','AWS Certified Developer','Cloud Deployment','Amazon'),
(3,13,'employee','GraphQL with React & Node','Modern API Querying','Udemy'),
(3,13,'employee','Secure Full Stack Development','Security Best Practices','Coursera'),
(3,13,'employee','Serverless Architecture','Lambda, Cloud Functions','Udacity');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(3,13,'student','Junior Full Stack Developer','5 LPA - 10 LPA','Bangalore, Hyderabad','JavaScript','MERN Basics'),
(3,13,'student','MERN Stack Intern','4 LPA - 8 LPA','Remote','React','Node.js'),
(3,13,'student','Software Engineer (Full Stack)','6 LPA - 12 LPA','Pune, Gurgaon','Problem Solving','Coding'),
(3,13,'student','Java Full Stack Trainee','4 LPA - 8 LPA','Chennai','Java','Spring Boot'),
(3,13,'student','DotNet Developer','4 LPA - 9 LPA','Bangalore','C#','ASP.NET'),
(3,13,'employee','Senior Full Stack Engineer','18 LPA - 35 LPA','Bangalore','System Design','Scalability'),
(3,13,'employee','Technical Lead (Full Stack)','25 LPA - 45 LPA','Hyderabad','Architecture','Mentorship'),
(3,13,'employee','Solutions Architect','30 LPA - 55 LPA','Gurgaon','Cloud','Integration'),
(3,13,'employee','Engineering Manager','35 LPA - 65 LPA','Bangalore','People Mgmt','Delivery'),
(3,13,'employee','Principal Engineer','40 LPA - 80 LPA','Remote','Innovation','Core Tech');
-- --- Role 14: Mobile App Developer ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
(3,14,'Which language is used for native Android apps?','Kotlin/Java','Swift','PHP','HTML','Kotlin/Java','Level 1 (Easy)'),
(3,14,'Which language is used for native iOS apps?','Swift','Kotlin','C#','Python','Swift','Level 1 (Easy)'),
(3,14,'React Native allows you to build?','Cross-platform apps','Only Websites','Only Desktop apps','Database queries','Cross-platform apps','Level 1 (Easy)'),
(3,14,'Which tool is used to develop Android apps?','Android Studio','Xcode','Visual Studio','Eclipse','Android Studio','Level 1 (Easy)'),
(3,14,'Which platform distributes iOS apps?','Apple App Store','Google Play','Windows Store','Linux Store','Apple App Store','Level 1 (Easy)'),
(3,14,'Which command runs a Flutter app?','flutter run','flutter start','flutter device','flutter open','flutter run','Level 1 (Easy)'),
(3,14,'Which platform distributes Android apps?','Google Play Store','App Store','Windows Store','Linux Store','Google Play Store','Level 1 (Easy)'),

(3,14,'What is an APK?','Android Package Kit','Apple Private Key','Application Programming Key','Always Perfect Kode','Android Package Kit','Level 2 (Medium)'),
(3,14,'Flutter uses which programming language?','Dart','Go','Rust','Ruby','Dart','Level 2 (Medium)'),
(3,14,'Which file contains Android app configuration?','AndroidManifest.xml','config.json','package.json','settings.xml','AndroidManifest.xml','Level 2 (Medium)'),
(3,14,'Which Flutter widget builds UI?','Widget','Component','Module','Layer','Widget','Level 2 (Medium)'),
(3,14,'Which layout arranges widgets vertically?','Column','Row','Stack','Grid','Column','Level 2 (Medium)'),
(3,14,'Which layout arranges widgets horizontally?','Row','Column','Stack','List','Row','Level 2 (Medium)'),
(3,14,'Which Android component represents one screen?','Activity','Service','Broadcast','Provider','Activity','Level 2 (Medium)'),

(3,14,'Which command builds Flutter app?','flutter build','flutter run','flutter make','flutter install','flutter build','Level 3 (Hard)'),
(3,14,'Which file stores dependencies in Flutter?','pubspec.yaml','package.json','config.xml','dependencies.txt','pubspec.yaml','Level 3 (Hard)'),
(3,14,'Which development approach uses one codebase for many platforms?','Cross-platform','Native','Manual','Standalone','Cross-platform','Level 3 (Hard)'),
(3,14,'Which tool tests mobile APIs?','Postman','Photoshop','Excel','Word','Postman','Level 3 (Hard)'),
(3,14,'Which programming concept supports code reuse?','Inheritance','Deployment','Compilation','Testing','Inheritance','Level 3 (Hard)'),
(3,14,'Which IDE is mainly used for iOS development?','Xcode','Android Studio','NetBeans','Eclipse','Xcode','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(3,14,'student','Android App Development Masterclass','Kotlin, Android Studio','Udemy'),
(3,14,'student','iOS & Swift - The Complete Bootcamp','Swift, Xcode, UIKit','Udemy'),
(3,14,'student','Flutter & Dart - The Complete Guide','Cross-platform Development','Udemy'),
(3,14,'student','React Native - The Practical Guide','React Native, Hooks','Coursera'),
(3,14,'student','Mobile UI Design Principles','Layouts, User Input','edX'),
(3,14,'employee','Advanced Android Architecture','MVVM, Jetpack Compose','Udacity'),
(3,14,'employee','Advanced iOS Development','SwiftUI, Combine','Coursera'),
(3,14,'employee','Mobile DevOps (CI/CD)','App Center, Fastlane','Udemy'),
(3,14,'employee','App Performance Optimization','Memory Leaks, Profiling','Coursera'),
(3,14,'employee','AR/VR for Mobile','ARKit, ARCore','Udacity');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(3,14,'student','Junior Android Developer','4 LPA - 8 LPA','Bangalore, Pune','Kotlin','Android Studio'),
(3,14,'student','iOS Developer Intern','3 LPA - 7 LPA','Bangalore','Swift','Xcode'),
(3,14,'student','Flutter Developer','5 LPA - 10 LPA','Hyderabad, Remote','Dart','Widget Design'),
(3,14,'student','React Native Developer','5 LPA - 11 LPA','Gurgaon','JavaScript','Mobile UI'),
(3,14,'student','Mobile App Trainee','3 LPA - 6 LPA','Chennai','Java/Swift','Basics'),
(3,14,'employee','Senior Android Engineer','15 LPA - 30 LPA','Bangalore','Architecture','Jetpack'),
(3,14,'employee','Senior iOS Engineer','18 LPA - 35 LPA','Bangalore','SwiftUI','Design Patterns'),
(3,14,'employee','Lead Mobile Engineer','25 LPA - 45 LPA','Hyderabad','Cross-platform','Team Lead'),
(3,14,'employee','Mobile Architect','30 LPA - 55 LPA','Gurgaon','Scalability','Native Modules'),
(3,14,'employee','Product Engineer (Mobile)','20 LPA - 40 LPA','Remote','Product','UX/Dev');
-- --- Role 15: Software Architect ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
(3,15,'What is Monolithic architecture?','Single unified codebase','Microservices','Cloud only','Mobile only','Single unified codebase','Level 1 (Easy)'),
(3,15,'Which is a Cloud Service Provider?','AWS','VLC','WinRAR','Notepad','AWS','Level 1 (Easy)'),
(3,15,'Which AWS service stores files?','S3','EC2','Lambda','RDS','S3','Level 1 (Easy)'),
(3,15,'Which protocol secures web communication?','HTTPS','FTP','SMTP','Telnet','HTTPS','Level 1 (Easy)'),
(3,15,'Which tool is used for containerization?','Docker','Git','Maven','Jenkins','Docker','Level 1 (Easy)'),
(3,15,'Scalability refers to?','Handling growing workload','Writing shorter code','Design UI','Using faster computers','Handling growing workload','Level 1 (Easy)'),
(3,15,'Which architecture divides apps into services?','Microservices','Monolithic','Layered','Standalone','Microservices','Level 1 (Easy)'),

(3,15,'Which service provides virtual servers in AWS?','EC2','S3','Lambda','RDS','EC2','Level 2 (Medium)'),
(3,15,'Which cloud model provides hardware resources?','IaaS','PaaS','SaaS','FaaS','IaaS','Level 2 (Medium)'),
(3,15,'Which concept duplicates components for reliability?','Redundancy','Latency','Compression','Encryption','Redundancy','Level 2 (Medium)'),
(3,15,'Which term distributes traffic across servers?','Load Balancing','Debugging','Compiling','Caching','Load Balancing','Level 2 (Medium)'),
(3,15,'Which layer handles user interface?','Presentation Layer','Data Layer','Network Layer','Security Layer','Presentation Layer','Level 2 (Medium)'),
(3,15,'Which concept stores frequently accessed data?','Caching','Indexing','Compiling','Encrypting','Caching','Level 2 (Medium)'),
(3,15,'Which database type is scalable for big data?','NoSQL','Spreadsheet','Flat File','Word File','NoSQL','Level 2 (Medium)'),

(3,15,'Which tool manages container orchestration?','Kubernetes','Node.js','Postman','React','Kubernetes','Level 3 (Hard)'),
(3,15,'Which DevOps practice automates integration/testing?','Continuous Integration','Manual Testing','Debugging','Code Review','Continuous Integration','Level 3 (Hard)'),
(3,15,'Which AWS service manages relational databases?','RDS','EC2','Lambda','S3','RDS','Level 3 (Hard)'),
(3,15,'Throughput refers to?','Work per unit time','Processing delay','Hardware cost','Database size','Work per unit time','Level 3 (Hard)'),
(3,15,'Which architecture separates frontend/backend using APIs?','Client Server','Monolithic','Standalone','Embedded','Client Server','Level 3 (Hard)'),
(3,15,'Which gateway manages microservices requests?','API Gateway','Router','Firewall','Proxy','API Gateway','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(3,15,'student','Software Architecture Foundations','Patterns, Principles','LinkedIn Learning'),
(3,15,'student','AWS Solution Architect Associate','Cloud Infrastructure','Udemy'),
(3,15,'student','System Design Interview Prep','Scalability, CAP Theorem','Educative.io'),
(3,15,'student','Design Patterns in Java','Gang of Four Patterns','Coursera'),
(3,15,'student','Introduction to DevOps','CI/CD, Infrastructure','edX'),
(3,15,'employee','Advanced System Design','Distributed Systems','Coursera'),
(3,15,'employee','Microservices Architecture','Splitting Monoliths','Udacity'),
(3,15,'employee','Cloud Native Architecture','Kubernetes, Service Mesh','CNCF'),
(3,15,'employee','Enterprise Architecture','TOGAF, Business Alignment','Udemy'),
(3,15,'employee','Data Intensive Applications','Batch/Stream Processing','OReilly');

INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(3,15,'student','Junior Software Designer','5 LPA - 9 LPA','Bangalore','UML','Coding'),
(3,15,'student','Backend Intern','4 LPA - 8 LPA','Pune','API','DB Design'),
(3,15,'student','Cloud Trainee','4 LPA - 7 LPA','Hyderabad','AWS','Basics'),
(3,15,'student','Associate Developer','6 LPA - 10 LPA','Chennai','Design Patterns','Java'),
(3,15,'student','System Admin Intern','3 LPA - 6 LPA','Mumbai','Linux','Networking'),
(3,15,'employee','Software Architect','30 LPA - 60 LPA','Bangalore, Remote','High Level Design','Cloud'),
(3,15,'employee','Principal Architect','45 LPA - 80 LPA','Gurgaon','Strategy','Enterprise'),
(3,15,'employee','Solution Architect','25 LPA - 50 LPA','Hyderabad','Client Solutions','Integration'),
(3,15,'employee','Cloud Architect','28 LPA - 55 LPA','Bangalore','AWS/Azure','Migration'),
(3,15,'employee','Engineering Director','50 LPA - 1 Cr','Bangalore','Leadership','Vision');
-- DOMAIN 4: CYBERSECURITY (Roles 16-20)
-- --- Role 16: Ethical Hacker ---
INSERT INTO quiz_questions 
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
(4,16,'Which attack attempts to guess passwords repeatedly until the correct one is found?','Brute Force Attack','Phishing','Spoofing','Sniffing','Brute Force Attack','Level 1 (Easy)'),
(4,16,'Which tool is commonly used for web application security testing?','Burp Suite','Photoshop','PowerPoint','Excel','Burp Suite','Level 1 (Easy)'),
(4,16,'Which attack involves sending fake emails to trick users into revealing sensitive information?','Phishing','Spoofing','Scanning','Sniffing','Phishing','Level 1 (Easy)'),
(4,16,'Which technique is used to capture network packets for analysis?','Packet Sniffing','Data Mining','Hashing','Encryption','Packet Sniffing','Level 1 (Easy)'),
(4,16,'Which type of malware spreads itself across networks without user interaction?','Worm','Trojan','Spyware','Adware','Worm','Level 1 (Easy)'),
(4,16,'Which attack involves overwhelming a server with massive traffic?','DDoS Attack','Phishing','SQL Injection','Spoofing','DDoS Attack','Level 1 (Easy)'),
(4,16,'Which security practice involves regularly updating software to fix vulnerabilities?','Patching','Sniffing','Scanning','Spoofing','Patching','Level 1 (Easy)'),

(4,16,'Which protocol is commonly targeted in Man-in-the-Middle attacks?','HTTP','FTP','SMTP','All of the above','All of the above','Level 2 (Medium)'),
(4,16,'Which tool is widely used for password cracking?','John the Ripper','AutoCAD','Illustrator','Premiere Pro','John the Ripper','Level 2 (Medium)'),
(4,16,'Which vulnerability occurs when user input is not properly validated in a web application?','Injection','Clustering','Indexing','Normalization','Injection','Level 2 (Medium)'),
(4,16,'Which protocol is used to securely transfer files over a network?','SFTP','FTP','HTTP','SMTP','SFTP','Level 2 (Medium)'),
(4,16,'Which organization publishes the OWASP Top 10 web security risks?','OWASP','IEEE','ISO','W3C','OWASP','Level 2 (Medium)'),
(4,16,'Which encryption technique uses the same key for encryption and decryption?','Symmetric Encryption','Asymmetric Encryption','Hashing','Encoding','Symmetric Encryption','Level 2 (Medium)'),
(4,16,'Which tool is used for network scanning?','Nmap','Excel','Photoshop','Word','Nmap','Level 2 (Medium)'),

(4,16,'Which vulnerability allows attackers to execute scripts in a users browser?','Cross Site Scripting','SQL Injection','DDoS','Phishing','Cross Site Scripting','Level 3 (Hard)'),
(4,16,'Which attack involves redirecting users to a fake website?','Pharming','Hashing','Encryption','Indexing','Pharming','Level 3 (Hard)'),
(4,16,'Which attack manipulates DNS responses to redirect traffic?','DNS Spoofing','SQL Injection','DDoS','Brute Force','DNS Spoofing','Level 3 (Hard)'),
(4,16,'Which testing method evaluates system security by simulating attacks?','Penetration Testing','Debugging','Indexing','Clustering','Penetration Testing','Level 3 (Hard)'),
(4,16,'Which concept involves hiding data inside another file?','Steganography','Encryption','Hashing','Encoding','Steganography','Level 3 (Hard)'),
(4,16,'Which tool automates exploitation of vulnerabilities?','Metasploit','Notepad','Excel','Word','Metasploit','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(4,16,'student','Certified Ethical Hacker (CEH) Prep','Hacking Tools, Methodology','Udemy'),
(4,16,'student','Introduction to Cyber Security','Security Basics','Coursera'),
(4,16,'student','Web Application Penetration Testing','Burp Suite, OWASP','Udemy'),
(4,16,'student','Python for Cybersecurity','Scripting for Hackers','Udacity'),
(4,16,'student','Linux for Security','Kali Linux','edX'),
(4,16,'employee','Advanced Penetration Testing','Exploit Development','Coursera'),
(4,16,'employee','OSCP Certification Course','Offensive Security','OffSec'),
(4,16,'employee','Cloud Security for Hackers','AWS/Azure Pentesting','Udemy'),
(4,16,'employee','Malware Analysis Fundamentals','Reverse Engineering','Coursera'),
(4,16,'employee','Social Engineering Mastery','Human Hacking','Udemy');

INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(4,16,'student','Junior Ethical Hacker','4 LPA - 8 LPA','Bangalore, Pune','Linux','Networking'),
(4,16,'student','Security Intern','3 LPA - 6 LPA','Hyderabad','Vulnerability Scanning','Nmap'),
(4,16,'student','Cyber Security Trainee','3 LPA - 7 LPA','Mumbai','Basics','Scripting'),
(4,16,'student','Junior Pentester','5 LPA - 9 LPA','Gurgaon','Web Security','Burp Suite'),
(4,16,'student','Security Researcher','4 LPA - 10 LPA','Bangalore','Research','Python'),
(4,16,'employee','Senior Ethical Hacker','15 LPA - 30 LPA','Bangalore','Red Teaming','Exploits'),
(4,16,'employee','Lead Security Researcher','20 LPA - 45 LPA','Remote','Zero-day Research','Reverse Engineering'),
(4,16,'employee','Penetration Testing Lead','18 LPA - 35 LPA','Mumbai','Team Lead','Compliance'),
(4,16,'employee','Security Consultant','12 LPA - 25 LPA','Delhi','Risk Assessment','Reporting'),
(4,16,'employee','Red Team Lead','25 LPA - 50 LPA','Bangalore','Adversary Simulation','Strategy');
-- --- Role 17: Security Analyst ---
INSERT INTO quiz_questions 
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES(4,17,'Which process involves identifying and analyzing potential security risks?','Risk Assessment','Data Mining','System Formatting','Debugging','Risk Assessment','Level 1 (Easy)'),
(4,17,'Which tool is commonly used for monitoring and analyzing network traffic?','Wireshark','Photoshop','Illustrator','AutoCAD','Wireshark','Level 1 (Easy)'),
(4,17,'Which type of malware disguises itself as legitimate software?','Trojan','Worm','Adware','Spyware','Trojan','Level 1 (Easy)'),
(4,17,'Which practice ensures that only authorized users access systems?','Access Control','Data Mining','Data Compression','File Sorting','Access Control','Level 1 (Easy)'),
(4,17,'Which protocol is used for secure remote login?','SSH','HTTP','FTP','SMTP','SSH','Level 1 (Easy)'),
(4,17,'Which type of attack attempts to intercept communication between two parties?','Man in the Middle','Phishing','DDoS','Brute Force','Man in the Middle','Level 2 (Medium)'),
(4,17,'Which concept ensures that data has not been altered?','Integrity','Availability','Confidentiality','Scalability','Integrity','Level 2 (Medium)'),
(4,17,'Which security technique converts readable data into coded form?','Encryption','Indexing','Compression','Sorting','Encryption','Level 1 (Easy)'),
(4,17,'Which system detects suspicious activities and potential threats?','Intrusion Detection System','Firewall','Router','Switch','Intrusion Detection System','Level 2 (Medium)'),
(4,17,'Which type of attack floods a system with excessive requests?','Denial of Service','Phishing','Spoofing','Sniffing','Denial of Service','Level 1 (Easy)'),
(4,17,'Which security model restricts access based on user roles?','Role Based Access Control','Open Access','Guest Access','Shared Access','Role Based Access Control','Level 2 (Medium)'),
(4,17,'Which type of software protects systems from malicious programs?','Antivirus','Compiler','Debugger','Browser','Antivirus','Level 1 (Easy)'),
(4,17,'Which process involves regularly reviewing system logs for suspicious activity?','Log Monitoring','Data Sorting','Data Compression','Data Mining','Log Monitoring','Level 2 (Medium)'),
(4,17,'Which concept ensures systems remain operational during failures?','Availability','Integrity','Confidentiality','Encryption','Availability','Level 2 (Medium)'),
(4,17,'Which tool is commonly used for vulnerability scanning?','Nessus','PowerPoint','Excel','Notepad','Nessus','Level 3 (Hard)'),
(4,17,'Which attack attempts to guess passwords repeatedly until the correct one is found?','Brute Force Attack','Phishing','Spoofing','Sniffing','Brute Force Attack','Level 2 (Medium)'),
(4,17,'Which tool collects and analyzes security logs from multiple systems?','SIEM','Excel','Paint','Notepad','SIEM','Level 2 (Medium)'),
(4,17,'Which attack tricks users into revealing sensitive information through fake messages?','Phishing','Sniffing','Scanning','Spoofing','Phishing','Level 1 (Easy)'),
(4,17,'Which concept ensures sensitive information is accessible only to authorized users?','Confidentiality','Integrity','Availability','Scalability','Confidentiality','Level 3 (Hard)'),
(4,17,'Which process removes malicious components from infected systems?','Eradication','Detection','Monitoring','Scanning','Eradication','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(4,17,'student','Google Cybersecurity Certificate','Security Basics, Python, Linux','Coursera'),
(4,17,'student','Cybersecurity Fundamentals','Network Security','edX'),
(4,17,'student','CompTIA Security+ Prep','Security Concepts','Udemy'),
(4,17,'student','Introduction to SIEM Tools','Splunk Basics','Coursera'),
(4,17,'student','Network Security Basics','Firewalls, VPNs','Udacity'),
(4,17,'employee','Advanced SOC Operations','Incident Response','Udemy'),
(4,17,'employee','Threat Intelligence Analyst','Threat Hunting','Coursera'),
(4,17,'employee','CISSP Preparation','Security Management','Udemy'),
(4,17,'employee','Digital Forensics Basics','Investigation','edX'),
(4,17,'employee','Cloud Security Analysis','Cloud Monitoring','Coursera');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(4,17,'student','Junior Security Analyst','4 LPA - 7 LPA','Pune, Bangalore','Monitoring','Logs'),
(4,17,'student','SOC Trainee','3 LPA - 6 LPA','Chennai','SIEM Basics','Networking'),
(4,17,'student','Cyber Analyst Intern','3 LPA - 5 LPA','Hyderabad','Analysis','Reporting'),
(4,17,'student','IT Security Associate','4 LPA - 8 LPA','Mumbai','Antivirus','Access Control'),
(4,17,'student','Risk Analyst (Junior)','5 LPA - 9 LPA','Gurgaon','Risk','Compliance'),
(4,17,'employee','Senior Security Analyst','12 LPA - 22 LPA','Bangalore','Incident Response','Splunk'),
(4,17,'employee','SOC Manager','18 LPA - 35 LPA','Hyderabad','Team Mgmt','Strategy'),
(4,17,'employee','Threat Hunter','15 LPA - 30 LPA','Pune','Threat Intel','Forensics'),
(4,17,'employee','Information Security Manager','20 LPA - 40 LPA','Mumbai','Governance','ISO 27001'),
(4,17,'employee','Cyber Defense Lead','22 LPA - 45 LPA','Bangalore','Blue Teaming','Architecture');
-- --- Role 18: Penetration Tester ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
(4,18,'Which phase of penetration testing involves gathering information about the target system?','Reconnaissance','Scanning','Exploitation','Reporting','Reconnaissance','Level 1 (Easy)'),
(4,18,'Which tool scans open ports on a network?','Nmap','Photoshop','Word','Excel','Nmap','Level 1 (Easy)'),
(4,18,'Which attack exploits poor input validation in databases?','SQL Injection','DDoS','Spoofing','Sniffing','SQL Injection','Level 1 (Easy)'),
(4,18,'Which technique captures network traffic for analysis?','Packet Sniffing','Encryption','Hashing','Compression','Packet Sniffing','Level 1 (Easy)'),
(4,18,'Which tool analyzes captured network packets?','Wireshark','Illustrator','AutoCAD','Word','Wireshark','Level 1 (Easy)'),
(4,18,'Which testing type is performed without prior knowledge of the system?','Black Box Testing','White Box Testing','Gray Box Testing','Unit Testing','Black Box Testing','Level 1 (Easy)'),
(4,18,'Which report section describes vulnerabilities discovered during testing?','Findings','Introduction','Acknowledgment','References','Findings','Level 1 (Easy)'),

(4,18,'Which stage identifies active devices and open ports?','Scanning','Reconnaissance','Exploitation','Reporting','Scanning','Level 2 (Medium)'),
(4,18,'Which tool is commonly used for password cracking in penetration testing?','Hydra','Photoshop','PowerPoint','Excel','Hydra','Level 2 (Medium)'),
(4,18,'Which tool is widely used for vulnerability scanning?','Nessus','Illustrator','AutoCAD','Word','Nessus','Level 2 (Medium)'),
(4,18,'Which tool is commonly used for web vulnerability scanning?','Nikto','Excel','Photoshop','Word','Nikto','Level 2 (Medium)'),
(4,18,'Which testing approach provides partial knowledge of the system?','Gray Box Testing','Black Box Testing','White Box Testing','Open Box Testing','Gray Box Testing','Level 2 (Medium)'),
(4,18,'Which protocol is commonly targeted in brute force login attacks?','SSH','DNS','DHCP','SNMP','SSH','Level 2 (Medium)'),
(4,18,'Which attack manipulates DNS responses to redirect users to malicious websites?','DNS Spoofing','SQL Injection','Brute Force','XSS','DNS Spoofing','Level 2 (Medium)'),

(4,18,'Which concept refers to escalating privileges to gain higher system access?','Privilege Escalation','Packet Sniffing','Data Mining','Hashing','Privilege Escalation','Level 3 (Hard)'),
(4,18,'Which attack captures keystrokes from a victims computer?','Keylogging','Phishing','Spoofing','Scanning','Keylogging','Level 3 (Hard)'),
(4,18,'Which framework lists common web application vulnerabilities?','OWASP Top 10','ISO 9001','IEEE Standard','ITIL','OWASP Top 10','Level 3 (Hard)'),
(4,18,'Which tool automates exploitation of known vulnerabilities?','Metasploit','Wireshark','Excel','Notepad','Metasploit','Level 3 (Hard)'),
(4,18,'Which technique hides malicious payloads inside files to avoid detection?','Payload Obfuscation','Hashing','Compression','Encoding','Payload Obfuscation','Level 3 (Hard)'),
(4,18,'Which stage documents vulnerabilities and recommendations after testing?','Reporting','Scanning','Exploitation','Reconnaissance','Reporting','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(4,18,'student','Website Hacking / Penetration Testing','Web Security','Udemy'),
(4,18,'student','Burp Suite Mastery','Web Exploitation','Udemy'),
(4,18,'student','Network Pentesting','Nmap, Metasploit','Coursera'),
(4,18,'student','Mobile App Security','Android/iOS Pentesting','Udemy'),
(4,18,'student','Bash Scripting for Pentesters','Automation','edX'),
(4,18,'employee','Advanced Web Attacks and Exploitation','Advanced XSS, SQLi','OffSec'),
(4,18,'employee','API Security Testing','REST/GraphQL Security','Udemy'),
(4,18,'employee','Active Directory Attacks','Internal Pentesting','Coursera'),
(4,18,'employee','Exploit Development','Buffer Overflows','Udemy'),
(4,18,'employee','Red Team Operations','Adversary Simulation','Coursera');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(4,18,'student','Junior Pentester','5 LPA - 9 LPA','Bangalore, Pune','Web Security','Burp Suite'),
(4,18,'student','VAPT Intern','3 LPA - 6 LPA','Hyderabad','Scanning','Reporting'),
(4,18,'student','Security Engineer (Entry)','4 LPA - 8 LPA','Chennai','Linux','Scripting'),
(4,18,'student','Application Security Trainee','5 LPA - 10 LPA','Gurgaon','OWASP','Code Review'),
(4,18,'student','Network Security Junior','4 LPA - 8 LPA','Mumbai','Networking','Firewalls'),
(4,18,'employee','Senior Penetration Tester','15 LPA - 30 LPA','Bangalore','Advanced Web','Mobile Sec'),
(4,18,'employee','Principal Security Consultant','25 LPA - 50 LPA','Remote','Client Mgmt','Strategy'),
(4,18,'employee','Application Security Lead','20 LPA - 40 LPA','Hyderabad','DevSecOps','Automation'),
(4,18,'employee','Red Teamer','18 LPA - 40 LPA','Pune','Simulations','Evasion'),
(4,18,'employee','VAPT Manager','22 LPA - 45 LPA','Mumbai','Team Lead','Compliance');
-- --- Role 19: SOC Analyst ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES

-- EASY (7)
(4,19,'Which process involves analyzing security alerts to determine if they are real threats?','Incident Analysis','Data Compression','File Sorting','Data Encoding','Incident Analysis','Level 1 (Easy)'),
(4,19,'Which type of attack attempts to gain unauthorized access by guessing passwords?','Brute Force Attack','Phishing','Spoofing','Sniffing','Brute Force Attack','Level 1 (Easy)'),
(4,19,'Which type of malware secretly collects user information?','Spyware','Adware','Worm','Trojan','Spyware','Level 1 (Easy)'),
(4,19,'Which concept ensures that security incidents are documented and reported properly?','Incident Reporting','Data Sorting','Data Compression','Data Encryption','Incident Reporting','Level 1 (Easy)'),
(4,19,'Which practice involves continuously observing network activities for threats?','Security Monitoring','Data Mining','File Compression','System Formatting','Security Monitoring','Level 1 (Easy)'),
(4,19,'Which stage in incident response involves identifying the attack?','Detection','Containment','Recovery','Eradication','Detection','Level 1 (Easy)'),
(4,19,'Which attack spreads rapidly across systems without user interaction?','Worm','Trojan','Spyware','Adware','Worm','Level 1 (Easy)'),

-- MEDIUM (7)
(4,19,'Which tool is commonly used for endpoint detection and response?','EDR','Photoshop','Excel','PowerPoint','EDR','Level 2 (Medium)'),
(4,19,'Which concept refers to reducing the impact of a detected security incident?','Incident Response','Data Mining','Data Cleaning','Data Aggregation','Incident Response','Level 2 (Medium)'),
(4,19,'Which framework provides guidelines for cybersecurity risk management?','NIST','HTML','CSS','SQL','NIST','Level 2 (Medium)'),
(4,19,'Which tool is widely used for analyzing log data in SOC environments?','Splunk','Illustrator','AutoCAD','Word','Splunk','Level 2 (Medium)'),
(4,19,'Which process involves isolating affected systems during a security incident?','Containment','Detection','Prevention','Monitoring','Containment','Level 2 (Medium)'),
(4,19,'Which type of alert indicates suspicious but not confirmed malicious activity?','Suspicious Alert','Critical Alert','System Alert','Network Alert','Suspicious Alert','Level 2 (Medium)'),
(4,19,'Which process ensures systems return to normal operations after an incident?','Recovery','Detection','Containment','Monitoring','Recovery','Level 2 (Medium)'),

-- HARD (6)
(4,19,'Which tool is commonly used for threat intelligence analysis?','MISP','Excel','Notepad','Paint','MISP','Level 3 (Hard)'),
(4,19,'Which system collects and analyzes logs from multiple security devices?','SIEM','Router','Switch','Firewall','SIEM','Level 3 (Hard)'),
(4,19,'Which activity involves proactively searching for hidden threats in a network?','Threat Hunting','Data Mining','Debugging','Compression','Threat Hunting','Level 3 (Hard)'),
(4,19,'Which concept ensures sensitive data is accessible only to authorized users?','Confidentiality','Integrity','Availability','Scalability','Confidentiality','Level 3 (Hard)'),
(4,19,'Which attack manipulates users into revealing confidential information through fake messages?','Phishing','Sniffing','Spoofing','Scanning','Phishing','Level 3 (Hard)'),
(4,19,'Which tool is commonly used for network packet analysis during investigations?','Wireshark','Photoshop','Excel','PowerPoint','Wireshark','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(4,19,'student','SOC Analyst Fundamentals','Log Analysis, Triage','Udemy'),
(4,19,'student','Splunk for Beginners','SIEM Basics','Coursera'),
(4,19,'student','Wireshark for Packet Analysis','Network Traffic','Udemy'),
(4,19,'student','Incident Response Basics','Handling Attacks','edX'),
(4,19,'student','Cyber Threat Intelligence','Threat Actors','Coursera'),
(4,19,'employee','Advanced SOC Tactics','Threat Hunting','Udemy'),
(4,19,'employee','Elastic Stack for Security','ELK Stack','Coursera'),
(4,19,'employee','Malware Analysis for SOC','Static/Dynamic Analysis','Udemy'),
(4,19,'employee','Forensics and Investigation','Digital Forensics','edX'),
(4,19,'employee','SOAR Implementation','Automation','Coursera');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(4,19,'student','L1 SOC Analyst','4 LPA - 7 LPA','Bangalore, Pune','Monitoring','Tickets'),
(4,19,'student','Security Operations Intern','3 LPA - 5 LPA','Hyderabad','Logs','Basics'),
(4,19,'student','Junior Incident Responder','5 LPA - 8 LPA','Chennai','Analysis','Networking'),
(4,19,'student','Network Security Associate','4 LPA - 7 LPA','Gurgaon','Firewalls','Alerts'),
(4,19,'student','Cyber Defense Trainee','3 LPA - 6 LPA','Mumbai','SIEM','Triaging'),
(4,19,'employee','L2 SOC Analyst','8 LPA - 15 LPA','Bangalore','Incident Response','Deep Analysis'),
(4,19,'employee','L3 SOC Analyst','15 LPA - 25 LPA','Hyderabad','Threat Hunting','Forensics'),
(4,19,'employee','SOC Manager','20 LPA - 40 LPA','Pune','Operations','Leadership'),
(4,19,'employee','CSIRT Lead','25 LPA - 50 LPA','Mumbai','Crisis Mgmt','Strategy'),
(4,19,'employee','Security Engineer (SOC)','12 LPA - 22 LPA','Bangalore','Tooling','Automation');
-- --- Role 20: Security Engineer ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES

-- EASY (7)
(4,20,'Which security mechanism verifies the identity of users before granting access?','Authentication','Encryption','Compression','Hashing','Authentication','Level 1 (Easy)'),
(4,20,'Which protocol is commonly used to secure network communications?','TLS','HTTP','FTP','SMTP','TLS','Level 1 (Easy)'),
(4,20,'Which concept ensures that only authorized users can access resources?','Authorization','Monitoring','Logging','Scanning','Authorization','Level 1 (Easy)'),
(4,20,'Which security practice involves regularly updating systems to fix vulnerabilities?','Patch Management','Data Mining','File Compression','Sorting','Patch Management','Level 1 (Easy)'),
(4,20,'Which protocol provides secure shell access to remote servers?','SSH','Telnet','HTTP','FTP','SSH','Level 1 (Easy)'),
(4,20,'Which technique converts readable data into unreadable format for security?','Encryption','Sorting','Indexing','Filtering','Encryption','Level 1 (Easy)'),
(4,20,'Which device filters incoming and outgoing network traffic based on rules?','Firewall','Router','Switch','Hub','Firewall','Level 1 (Easy)'),

-- MEDIUM (7)
(4,20,'Which technology is used to detect and prevent unauthorized network access?','Intrusion Prevention System','Firewall','Router','Switch','Intrusion Prevention System','Level 2 (Medium)'),
(4,20,'Which encryption technique uses a pair of public and private keys?','Asymmetric Encryption','Symmetric Encryption','Hashing','Encoding','Asymmetric Encryption','Level 2 (Medium)'),
(4,20,'Which hashing algorithm is widely used for secure password storage?','SHA-256','MD2','Base64','CRC32','SHA-256','Level 2 (Medium)'),
(4,20,'Which tool is commonly used to scan systems for vulnerabilities?','OpenVAS','PowerPoint','Excel','Notepad','OpenVAS','Level 2 (Medium)'),
(4,20,'Which concept refers to dividing a network into smaller secure segments?','Network Segmentation','Data Mining','Compression','Hashing','Network Segmentation','Level 2 (Medium)'),
(4,20,'Which attack involves intercepting communication between two parties?','Man in the Middle','Phishing','Brute Force','DDoS','Man in the Middle','Level 2 (Medium)'),
(4,20,'Which tool is widely used for network security monitoring?','Snort','Photoshop','Illustrator','AutoCAD','Snort','Level 2 (Medium)'),

-- HARD (6)
(4,20,'Which firewall type monitors the state of active connections?','Stateful Firewall','Packet Filter Firewall','Proxy Firewall','Static Firewall','Stateful Firewall','Level 3 (Hard)'),
(4,20,'Which concept ensures systems remain accessible even during attacks?','High Availability','Encryption','Hashing','Compression','High Availability','Level 3 (Hard)'),
(4,20,'Which security model follows the principle of minimum required access?','Least Privilege','Full Access','Shared Access','Public Access','Least Privilege','Level 3 (Hard)'),
(4,20,'Which architecture implements security at every layer of the system?','Defense in Depth','Single Layer Security','Open Access','Flat Network','Defense in Depth','Level 3 (Hard)'),
(4,20,'Which process identifies weaknesses in systems before attackers exploit them?','Vulnerability Assessment','Data Mining','Sorting','Encoding','Vulnerability Assessment','Level 3 (Hard)'),
(4,20,'Which security technique verifies file integrity using hash values?','File Integrity Monitoring','Encryption','Compression','Indexing','File Integrity Monitoring','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(4,20,'student','Security Engineering on AWS','Cloud Security','Coursera'),
(4,20,'student','Network Security Engineering','Firewalls, IDS/IPS','Udemy'),
(4,20,'student','Cryptography Fundamentals','Encryption, PKI','edX'),
(4,20,'student','DevSecOps Basics','Security in DevOps','Udemy'),
(4,20,'student','Linux Hardening','System Security','Coursera'),
(4,20,'employee','Advanced Cloud Security','AWS/Azure/GCP Security','Udacity'),
(4,20,'employee','Zero Trust Architecture','Modern Security Models','Coursera'),
(4,20,'employee','Infrastructure as Code Security','Terraform, Ansible','Udemy'),
(4,20,'employee','Container Security','Docker/K8s Security','edX'),
(4,20,'employee','CISSP Training','Security Architecture','Udemy');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(4,20,'student','Junior Security Engineer','5 LPA - 9 LPA','Bangalore, Pune','Networking','Linux'),
(4,20,'student','Network Security Intern','3 LPA - 6 LPA','Hyderabad','Firewalls','VPN'),
(4,20,'student','Cloud Security Trainee','5 LPA - 10 LPA','Chennai','AWS/Azure','IAM'),
(4,20,'student','IT Security Engineer','4 LPA - 8 LPA','Mumbai','Systems','Patching'),
(4,20,'student','DevSecOps Junior','6 LPA - 12 LPA','Gurgaon','CI/CD','Automation'),
(4,20,'employee','Senior Security Engineer','18 LPA - 35 LPA','Bangalore','Architecture','Design'),
(4,20,'employee','Cloud Security Architect','25 LPA - 50 LPA','Remote','Multi-Cloud','Strategy'),
(4,20,'employee','DevSecOps Engineer','20 LPA - 40 LPA','Hyderabad','Pipeline Security','Kubernetes'),
(4,20,'employee','Network Security Lead','18 LPA - 35 LPA','Pune','Infrastructure','Policy'),
(4,20,'employee','Principal Security Engineer','30 LPA - 60 LPA','Mumbai','Enterprise Sec','Vision');
-- DOMAIN 5: CLOUD COMPUTING (Roles 21-25)-- --- Role 21: Cloud Engineer ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
(5,21,'What is "IaaS"?','Infrastructure as a Service','Internet as a Service','Image as a Source','Internal Area Server','Infrastructure as a Service','Level 1 (Easy)'),
(5,21,'Which is NOT a major cloud provider?','Photoshop','AWS','Azure','Google Cloud','Photoshop','Level 1 (Easy)'),
(5,21,'S3 in AWS is used for?','Storage','Compute','Database','Networking','Storage','Level 1 (Easy)'),
(5,21,'Which AWS service provides virtual servers?','EC2','S3','RDS','Lambda','EC2','Level 1 (Easy)'),
(5,21,'Which cloud model provides ready-to-use software?','SaaS','IaaS','PaaS','FaaS','SaaS','Level 1 (Easy)'),
(5,21,'Which tool is commonly used for containerization?','Docker','Git','Jenkins','Maven','Docker','Level 1 (Easy)'),
(5,21,'Which cloud deployment model is used by a single organization?','Private Cloud','Public Cloud','Hybrid Cloud','Community Cloud','Private Cloud','Level 1 (Easy)'),

(5,21,'Virtual Machines simulate?','Physical Computers','Network Cables','Keyboards','Printers','Physical Computers','Level 2 (Medium)'),
(5,21,'Scalability allows systems to?','Handle increased load','Change color','Play music','Print faster','Handle increased load','Level 2 (Medium)'),
(5,21,'Which cloud model provides a platform for developers?','PaaS','IaaS','SaaS','DaaS','PaaS','Level 2 (Medium)'),
(5,21,'Which service distributes traffic across servers?','Load Balancer','Firewall','Router','Switch','Load Balancer','Level 2 (Medium)'),
(5,21,'Which AWS service manages relational databases?','RDS','S3','EC2','CloudFront','RDS','Level 2 (Medium)'),
(5,21,'Which cloud storage type stores data as objects?','Object Storage','Block Storage','File Storage','Disk Storage','Object Storage','Level 2 (Medium)'),
(5,21,'Which concept reduces delay by storing frequently used data?','Caching','Debugging','Indexing','Compiling','Caching','Level 2 (Medium)'),

(5,21,'Which service runs code without managing servers?','AWS Lambda','EC2','S3','RDS','AWS Lambda','Level 3 (Hard)'),
(5,21,'Which concept improves reliability by duplicating components?','Redundancy','Latency','Encryption','Compilation','Redundancy','Level 3 (Hard)'),
(5,21,'Which AWS service is used for content delivery?','CloudFront','S3','EC2','IAM','CloudFront','Level 3 (Hard)'),
(5,21,'Which cloud deployment model combines public and private clouds?','Hybrid Cloud','Private Cloud','Public Cloud','Local Cloud','Hybrid Cloud','Level 3 (Hard)'),
(5,21,'Which service manages user permissions in AWS?','IAM','S3','EC2','VPC','IAM','Level 3 (Hard)'),
(5,21,'Which protocol is commonly used for secure cloud communication?','HTTPS','FTP','SMTP','Telnet','HTTPS','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(5,21,'student','AWS Cloud Practitioner','Cloud Basics','Coursera'),
(5,21,'student','Introduction to Cloud Computing','Concepts, Models','Udemy'),
(5,21,'student','Azure Fundamentals (AZ-900)','Microsoft Cloud','Microsoft'),
(5,21,'student','Google Cloud Digital Leader','GCP Basics','Coursera'),
(5,21,'student','Linux for Cloud Engineers','Command Line','Udemy'),
(5,21,'employee','AWS Certified Solutions Architect','Architecture','Udemy'),
(5,21,'employee','Terraform for Infrastructure as Code','Automation','Udemy'),
(5,21,'employee','Kubernetes for Cloud Engineers','Container Orchestration','Coursera'),
(5,21,'employee','Azure Administrator Associate','Cloud Admin','Microsoft'),
(5,21,'employee','Cloud Networking Masterclass','VPC, Subnets','Udemy');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(5,21,'student','Junior Cloud Engineer','4 LPA - 8 LPA','Bangalore, Pune','AWS/Azure','Linux'),
(5,21,'student','Cloud Intern','3 LPA - 6 LPA','Hyderabad','Basics','Scripting'),
(5,21,'student','DevOps Trainee','4 LPA - 7 LPA','Chennai','CI/CD','Cloud'),
(5,21,'student','System Administrator (Cloud)','4 LPA - 8 LPA','Mumbai','Windows/Linux','Virtualization'),
(5,21,'student','Associate Cloud Engineer','5 LPA - 10 LPA','Gurgaon','GCP','Networking'),
(5,21,'employee','Senior Cloud Engineer','15 LPA - 30 LPA','Bangalore','Multi-Cloud','Automation'),
(5,21,'employee','Cloud Infrastructure Lead','20 LPA - 40 LPA','Hyderabad','Architecture','Terraform'),
(5,21,'employee','DevOps Engineer','18 LPA - 35 LPA','Pune','Kubernetes','CI/CD'),
(5,21,'employee','Site Reliability Engineer (SRE)','20 LPA - 45 LPA','Remote','Reliability','Python'),
(5,21,'employee','Cloud Consultant','15 LPA - 30 LPA','Mumbai','Migration','Strategy');
-- --- Role 22: Cloud Architect ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
(5,22,'A Cloud Architect focuses on?','Designing Cloud Solutions','Fixing printers','Writing Word docs','Designing Logos','Designing Cloud Solutions','Level 1 (Easy)'),
(5,22,'Which cloud model provides computing infrastructure?','IaaS','PaaS','SaaS','FaaS','IaaS','Level 1 (Easy)'),
(5,22,'Which AWS service is used for virtual servers?','EC2','S3','RDS','Lambda','EC2','Level 1 (Easy)'),
(5,22,'Which AWS service is used for scalable object storage?','S3','EC2','Lambda','CloudTrail','S3','Level 1 (Easy)'),
(5,22,'Which service manages user access and permissions in AWS?','IAM','EC2','S3','VPC','IAM','Level 1 (Easy)'),
(5,22,'Which database service is managed by AWS?','RDS','EC2','IAM','S3','RDS','Level 1 (Easy)'),
(5,22,'Which networking service creates a private cloud network in AWS?','VPC','S3','Lambda','CloudTrail','VPC','Level 1 (Easy)'),

(5,22,'High Availability means?','System remains operational','System is expensive','System is slow','System is offline','System remains operational','Level 2 (Medium)'),
(5,22,'Disaster Recovery is for?','Restoring data after failure','Deleting data','Formatting drives','Installing games','Restoring data after failure','Level 2 (Medium)'),
(5,22,'Cost Optimization involves?','Reducing cloud bill','Buying more servers','Hiring more people','Using more power','Reducing cloud bill','Level 2 (Medium)'),
(5,22,'Which service distributes traffic across multiple servers?','Load Balancer','Firewall','Router','Switch','Load Balancer','Level 2 (Medium)'),
(5,22,'Which concept duplicates resources to avoid failure?','Redundancy','Latency','Encryption','Compilation','Redundancy','Level 2 (Medium)'),
(5,22,'Which cloud deployment model is shared by multiple organizations?','Community Cloud','Private Cloud','Public Cloud','Hybrid Cloud','Community Cloud','Level 2 (Medium)'),
(5,22,'Which concept improves performance by storing frequently used data?','Caching','Debugging','Compiling','Encryption','Caching','Level 2 (Medium)'),

(5,22,'Which architecture pattern improves scalability and flexibility?','Microservices','Monolithic','Standalone','Single-tier','Microservices','Level 3 (Hard)'),
(5,22,'Which AWS service helps monitor cloud resources?','CloudWatch','CloudFront','S3','Lambda','CloudWatch','Level 3 (Hard)'),
(5,22,'Which practice automates software deployment and integration?','CI/CD','Manual Deployment','Debugging','Compilation','CI/CD','Level 3 (Hard)'),
(5,22,'Which concept ensures systems handle increasing workload efficiently?','Scalability','Latency','Encryption','Compression','Scalability','Level 3 (Hard)'),
(5,22,'Which architecture separates application into independent services?','Microservices','Monolithic','Standalone','Single-layer','Microservices','Level 3 (Hard)'),
(5,22,'Which service is commonly used for infrastructure automation?','Terraform','Notepad','Paint','Calculator','Terraform','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(5,22,'student','Cloud Architecture Foundations','Design Patterns','Coursera'),
(5,22,'student','AWS Solutions Architect Associate','AWS Design','Udemy'),
(5,22,'student','Azure Solutions Architect Prep','Azure Design','Microsoft'),
(5,22,'student','Google Cloud Architect Guide','GCP Design','Udacity'),
(5,22,'student','System Design Interview','Scalability','Educative.io'),
(5,22,'employee','AWS Solutions Architect Professional','Advanced Design','Udemy'),
(5,22,'employee','Enterprise Cloud Strategy','Migration, Governance','Coursera'),
(5,22,'employee','Microservices Architecture','Distributed Systems','Udacity'),
(5,22,'employee','Cloud Security Architecture','Secure Design','SANS'),
(5,22,'employee','Multi-Cloud Architecture','Hybrid Cloud','edX');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(5,22,'student','Junior Solutions Architect','6 LPA - 12 LPA','Bangalore','Cloud Basics','Design'),
(5,22,'student','Cloud Trainee','4 LPA - 8 LPA','Pune','AWS','Documentation'),
(5,22,'student','Associate Architect','7 LPA - 14 LPA','Hyderabad','Azure','Networking'),
(5,22,'student','Pre-Sales Engineer (Junior)','5 LPA - 10 LPA','Mumbai','Presentation','Tech Specs'),
(5,22,'student','Cloud Analyst','5 LPA - 9 LPA','Chennai','Requirements','Costing'),
(5,22,'employee','Senior Cloud Architect','25 LPA - 50 LPA','Bangalore','Enterprise','Strategy'),
(5,22,'employee','Principal Architect','40 LPA - 80 LPA','Remote','Vision','Leadership'),
(5,22,'employee','Enterprise Architect','30 LPA - 60 LPA','Gurgaon','Integration','Legacy Migration'),
(5,22,'employee','Cloud Practice Lead','35 LPA - 70 LPA','Hyderabad','Team Mgmt','Revenue'),
(5,22,'employee','Solutions Director','50 LPA - 1 Cr','Mumbai','Global Strategy','Innovation');
-- --- Role 23: AWS Engineer ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES

-- Easy (7)
(5,23,'EC2 stands for?','Elastic Compute Cloud','Electronic Computer Chip','Easy Code Compiler','Electric Current Circuit','Elastic Compute Cloud','Level 1 (Easy)'),
(5,23,'Which AWS service provides object storage?','S3','EC2','RDS','IAM','S3','Level 1 (Easy)'),
(5,23,'VPC stands for?','Virtual Private Cloud','Visual Personal Computer','Very Private Code','Video Processing Card','Virtual Private Cloud','Level 1 (Easy)'),
(5,23,'Which AWS service manages user permissions?','IAM','S3','EC2','Lambda','IAM','Level 1 (Easy)'),
(5,23,'Which AWS service stores files in buckets?','S3','EBS','Glacier','EC2','S3','Level 1 (Easy)'),
(5,23,'Which AWS service is used for relational databases?','RDS','Lambda','CloudFront','VPC','RDS','Level 1 (Easy)'),
(5,23,'Which AWS service is used to host virtual machines?','EC2','S3','IAM','CloudWatch','EC2','Level 1 (Easy)'),

-- Medium (7)
(5,23,'CloudWatch is used for?','Monitoring & Logging','Watching movies','Weather forecasting','Clock sync','Monitoring & Logging','Level 2 (Medium)'),
(5,23,'Route 53 is a?','DNS Service','Router Hardware','Bus Route','Highway','DNS Service','Level 2 (Medium)'),
(5,23,'Which AWS service provides serverless computing?','Lambda','EC2','S3','EBS','Lambda','Level 2 (Medium)'),
(5,23,'Which AWS service stores block storage for EC2?','EBS','S3','Glacier','CloudFront','EBS','Level 2 (Medium)'),
(5,23,'Which AWS service provides long-term archive storage?','Glacier','S3','EC2','Lambda','Glacier','Level 2 (Medium)'),
(5,23,'Which AWS service delivers content globally with low latency?','CloudFront','S3','RDS','IAM','CloudFront','Level 2 (Medium)'),
(5,23,'Which AWS service tracks API activity in an account?','CloudTrail','CloudWatch','Route53','IAM','CloudTrail','Level 2 (Medium)'),

-- Hard (6)
(5,23,'Which AWS service automatically scales applications based on demand?','Auto Scaling','CloudTrail','IAM','Route53','Auto Scaling','Level 3 (Hard)'),
(5,23,'Which AWS database engine is compatible with MySQL and PostgreSQL?','Aurora','DynamoDB','Redshift','Neptune','Aurora','Level 3 (Hard)'),
(5,23,'Which AWS service is used for data warehousing?','Redshift','RDS','S3','EBS','Redshift','Level 3 (Hard)'),
(5,23,'Which AWS service provides serverless workflow orchestration?','Step Functions','Lambda','EC2','CloudFront','Step Functions','Level 3 (Hard)'),
(5,23,'Which AWS service helps migrate databases to AWS?','DMS','EC2','S3','IAM','DMS','Level 3 (Hard)'),
(5,23,'Which AWS service securely stores secrets and credentials?','Secrets Manager','CloudWatch','Route53','EC2','Secrets Manager','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(5,23,'student','AWS Technical Essentials','Services Overview','Coursera'),
(5,23,'student','Ultimate AWS Certified Developer','SDKs, DynamoDB','Udemy'),
(5,23,'student','AWS SysOps Administrator','Operations, Deployment','Udemy'),
(5,23,'student','Serverless on AWS','Lambda, API Gateway','Coursera'),
(5,23,'student','AWS Networking Basics','VPC, Subnets','Udemy'),
(5,23,'employee','Advanced AWS Networking','Direct Connect, VPN','Udemy'),
(5,23,'employee','AWS Security Specialty','IAM, KMS, WAF','Udemy'),
(5,23,'employee','AWS DevOps Professional','CI/CD, CodePipeline','Udemy'),
(5,23,'employee','Data Analytics on AWS','Redshift, Glue','Coursera'),
(5,23,'employee','Machine Learning on AWS','SageMaker','Udacity');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(5,23,'student','Junior AWS Engineer','5 LPA - 9 LPA','Bangalore, Pune','EC2/S3','Linux'),
(5,23,'student','Cloud Support Associate','4 LPA - 7 LPA','Hyderabad','Troubleshooting','AWS Console'),
(5,23,'student','AWS Intern','3 LPA - 6 LPA','Chennai','Basics','Python'),
(5,23,'student','DevOps Junior (AWS)','5 LPA - 10 LPA','Gurgaon','CI/CD','CloudFormation'),
(5,23,'student','System Admin (AWS focus)','4 LPA - 8 LPA','Mumbai','Monitoring','Patching'),
(5,23,'employee','Senior AWS Engineer','18 LPA - 35 LPA','Bangalore','Architecture','Automation'),
(5,23,'employee','AWS Cloud Lead','25 LPA - 45 LPA','Hyderabad','Migration','Design'),
(5,23,'employee','Platform Engineer','20 LPA - 40 LPA','Pune','Kubernetes','EKS'),
(5,23,'employee','AWS Consultant','15 LPA - 30 LPA','Remote','Client Solutions','Best Practices'),
(5,23,'employee','DevOps Lead','22 LPA - 45 LPA','Mumbai','Infrastructure','Strategy');
-- --- Role 24: Azure Administrator ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES

-- Easy (7)
(5,24,'Which portal is used to manage Azure resources?','Azure Portal','AWS Console','GCP Dashboard','Oracle Console','Azure Portal','Level 1 (Easy)'),
(5,24,'What is an Azure Subscription?','Billing unit for Azure services','Video streaming plan','Software license','Operating system','Billing unit for Azure services','Level 1 (Easy)'),
(5,24,'Azure AD (Entra ID) is mainly used for?','Identity and access management','Database storage','Network routing','Video processing','Identity and access management','Level 1 (Easy)'),
(5,24,'Which Azure service provides virtual machines?','Azure Virtual Machines','Azure SQL','Azure DNS','Azure CDN','Azure Virtual Machines','Level 1 (Easy)'),
(5,24,'Azure Blob Storage is used for?','Storing unstructured data','Running applications','Managing DNS','Hosting virtual machines','Storing unstructured data','Level 1 (Easy)'),
(5,24,'Which Azure storage service is used to store files?','Azure Files','Blob Storage','Azure Disk','Queue Storage','Azure Files','Level 1 (Easy)'),
(5,24,'Which Azure database service is relational?','Azure SQL Database','Cosmos DB','Blob Storage','Azure Queue','Azure SQL Database','Level 1 (Easy)'),

-- Medium (7)
(5,24,'ARM in ARM Templates stands for?','Azure Resource Manager','Automated Resource Model','Application Resource Manager','Azure Runtime Manager','Azure Resource Manager','Level 2 (Medium)'),
(5,24,'Which Azure service provides serverless computing?','Azure Functions','Azure Virtual Machines','Azure DNS','Azure Monitor','Azure Functions','Level 2 (Medium)'),
(5,24,'Which Azure service manages DNS domains?','Azure DNS','Azure Monitor','Azure DevOps','Azure Firewall','Azure DNS','Level 2 (Medium)'),
(5,24,'Which Azure service monitors application performance and resources?','Azure Monitor','Azure DevOps','Azure CDN','Azure Storage','Azure Monitor','Level 2 (Medium)'),
(5,24,'Which Azure service delivers content globally with low latency?','Azure CDN','Azure SQL','Azure Files','Azure Policy','Azure CDN','Level 2 (Medium)'),
(5,24,'Which Azure database service is NoSQL?','Cosmos DB','Azure SQL','Azure Table Storage','Azure Files','Cosmos DB','Level 2 (Medium)'),
(5,24,'Which Azure service manages policies and compliance across resources?','Azure Policy','Azure DevOps','Azure Firewall','Azure DNS','Azure Policy','Level 2 (Medium)'),

-- Hard (6)
(5,24,'Which Azure service protects web applications from common attacks?','Azure Web Application Firewall','Azure DNS','Azure DevOps','Azure SQL','Azure Web Application Firewall','Level 3 (Hard)'),
(5,24,'Which Azure service securely stores secrets and certificates?','Azure Key Vault','Azure Storage','Azure Functions','Azure DNS','Azure Key Vault','Level 3 (Hard)'),
(5,24,'Which Azure service logs administrative actions and activities?','Azure Activity Log','Azure Monitor','Azure CDN','Azure SQL','Azure Activity Log','Level 3 (Hard)'),
(5,24,'Which Azure service provides container orchestration?','Azure Kubernetes Service','Azure Virtual Machines','Azure SQL','Azure DNS','Azure Kubernetes Service','Level 3 (Hard)'),
(5,24,'Which Azure tool is commonly used to automate deployments and CI/CD pipelines?','Azure DevOps','Azure Monitor','Azure Firewall','Azure Policy','Azure DevOps','Level 3 (Hard)'),
(5,24,'Which Azure networking service isolates resources in a private network?','Azure Virtual Network','Azure CDN','Azure Monitor','Azure DNS','Azure Virtual Network','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(5,24,'student','Microsoft Azure Fundamentals','Cloud Concepts','Microsoft'),
(5,24,'student','Azure Administrator (AZ-104)','Management, Storage','Udemy'),
(5,24,'student','Powershell for Azure','Automation','Coursera'),
(5,24,'student','Azure Networking Basics','VNet, NSG','Udemy'),
(5,24,'student','Active Directory Basics','Identity','edX'),
(5,24,'employee','Azure DevOps Solutions','CI/CD, Repos','Microsoft'),
(5,24,'employee','Azure Security Technologies','Security Center','Udemy'),
(5,24,'employee','Azure Architecture Design','High Availability','Coursera'),
(5,24,'employee','Hybrid Cloud with Azure Arc','Hybrid Mgmt','Udemy'),
(5,24,'employee','Windows Virtual Desktop','VDI','Microsoft');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(5,24,'student','Junior Azure Admin','4 LPA - 8 LPA','Bangalore, Pune','Azure Portal','AD'),
(5,24,'student','Cloud Support Engineer','3 LPA - 6 LPA','Hyderabad','Tickets','Windows'),
(5,24,'student','System Administrator','4 LPA - 7 LPA','Chennai','Server Mgmt','Azure'),
(5,24,'student','Azure Trainee','3 LPA - 6 LPA','Gurgaon','Basics','Powershell'),
(5,24,'student','IT Operations Associate','4 LPA - 8 LPA','Mumbai','Monitoring','Backup'),
(5,24,'employee','Senior Azure Administrator','15 LPA - 28 LPA','Bangalore','Automation','Governance'),
(5,24,'employee','Azure Infrastructure Lead','20 LPA - 35 LPA','Hyderabad','Architecture','Migration'),
(5,24,'employee','Cloud Engineer (Azure)','12 LPA - 25 LPA','Pune','Terraform','Networking'),
(5,24,'employee','Azure Consultant','15 LPA - 30 LPA','Mumbai','Solutions','Identity'),
(5,24,'employee','DevOps Engineer (Azure)','18 LPA - 35 LPA','Remote','Pipelines','ARM Templates');
-- --- Role 25: Cloud Security Engineer ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(5,25,'What does the Shared Responsibility Model describe?','Cloud provider and customer security responsibilities','Sharing passwords','Sharing network bandwidth','Sharing office resources','Cloud provider and customer security responsibilities','Level 1 (Easy)'),
(5,25,'Which AWS service detects potential threats and suspicious activities?','GuardDuty','CloudWatch','S3','IAM','GuardDuty','Level 1 (Easy)'),
(5,25,'What does WAF stand for?','Web Application Firewall','Wide Area File','Wireless Access Framework','Web Account Form','Web Application Firewall','Level 1 (Easy)'),
(5,25,'Which protocol secures communication over the internet?','HTTPS','FTP','SMTP','Telnet','HTTPS','Level 1 (Easy)'),
(5,25,'Which security concept verifies user identity?','Authentication','Authorization','Encryption','Compression','Authentication','Level 1 (Easy)'),
(5,25,'Which method requires users to verify identity with multiple factors?','Multi-Factor Authentication','Single Password','Guest Access','Admin Login','Multi-Factor Authentication','Level 1 (Easy)'),
(5,25,'Which type of attack floods servers with massive traffic?','DDoS Attack','Phishing','SQL Injection','XSS','DDoS Attack','Level 1 (Easy)'),
-- Medium (7)
(5,25,'Encryption at Rest means?','Data encrypted while stored on disk','Data encrypted during transmission','Data deleted permanently','Data compressed automatically','Data encrypted while stored on disk','Level 2 (Medium)'),
(5,25,'Which principle grants users the minimum permissions needed?','Least Privilege','Full Privilege','Admin Access','Guest Access','Least Privilege','Level 2 (Medium)'),
(5,25,'Which AWS service manages encryption keys?','KMS','EC2','S3','CloudFront','KMS','Level 2 (Medium)'),
(5,25,'Which concept protects data during transmission across networks?','Encryption in Transit','Disk Backup','Caching','Debugging','Encryption in Transit','Level 2 (Medium)'),
(5,25,'Which AWS service provides protection against DDoS attacks?','AWS Shield','Route53','CloudWatch','Lambda','AWS Shield','Level 2 (Medium)'),
(5,25,'Which Azure service securely stores secrets and certificates?','Azure Key Vault','Azure Monitor','Azure DNS','Azure Files','Azure Key Vault','Level 2 (Medium)'),
(5,25,'Which practice involves scanning systems regularly for vulnerabilities?','Security Auditing','Debugging','Indexing','Compilation','Security Auditing','Level 2 (Medium)'),
-- Hard (6)
(5,25,'Which AWS service aggregates security findings across multiple AWS services?','Security Hub','S3','IAM','EC2','Security Hub','Level 3 (Hard)'),
(5,25,'Which AWS service analyzes logs to investigate suspicious activities?','Amazon Detective','S3','Lambda','EC2','Amazon Detective','Level 3 (Hard)'),
(5,25,'Which Azure service provides threat protection across hybrid environments?','Microsoft Defender for Cloud','Azure DNS','Azure Files','Azure CDN','Microsoft Defender for Cloud','Level 3 (Hard)'),
(5,25,'Which security concept determines what actions authenticated users can perform?','Authorization','Authentication','Encryption','Backup','Authorization','Level 3 (Hard)'),
(5,25,'Which tool automatically scans systems for vulnerabilities?','Vulnerability Scanner','Compiler','Debugger','Text Editor','Vulnerability Scanner','Level 3 (Hard)'),
(5,25,'Which practice ensures data can be restored after cyber attacks or failures?','Backup and Recovery','Encryption','Compression','Monitoring','Backup and Recovery','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(5,25,'student','Cloud Security Fundamentals','Concepts, Risks','Coursera'),
(5,25,'student','AWS Certified Security Specialty','AWS Tools','Udemy'),
(5,25,'student','Azure Security Engineer (AZ-500)','Azure Tools','Microsoft'),
(5,25,'student','CCSK (Cloud Security Knowledge)','Governance, Compliance','CSA'),
(5,25,'student','Introduction to Cryptography','Encryption','edX'),
(5,25,'employee','Advanced Cloud Defense','Threat Hunting','SANS'),
(5,25,'employee','Container Security','Docker/K8s Sec','Udemy'),
(5,25,'employee','DevSecOps Implementation','Pipeline Security','Coursera'),
(5,25,'employee','Cloud Compliance & Audit','GDPR, HIPAA','Udemy'),
(5,25,'employee','Infrastructure as Code Security','Checkov, OPA','Udemy');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(5,25,'student','Junior Cloud Security Eng','5 LPA - 9 LPA','Bangalore, Hyderabad','AWS/Azure','IAM'),
(5,25,'student','Security Analyst (Cloud)','4 LPA - 8 LPA','Pune','Monitoring','Logs'),
(5,25,'student','Cloud Security Intern','3 LPA - 6 LPA','Chennai','Basics','Linux'),
(5,25,'student','DevSecOps Trainee','5 LPA - 10 LPA','Gurgaon','CI/CD','Automation'),
(5,25,'student','Network Security Junior','4 LPA - 8 LPA','Mumbai','Firewalls','VPC'),
(5,25,'employee','Senior Cloud Security Eng','20 LPA - 40 LPA','Bangalore','Architecture','Policy'),
(5,25,'employee','Cloud Security Architect','25 LPA - 50 LPA','Remote','Strategy','Multi-Cloud'),
(5,25,'employee','DevSecOps Lead','22 LPA - 45 LPA','Hyderabad','Automation','Tooling'),
(5,25,'employee','Compliance Manager','18 LPA - 35 LPA','Pune','Auditing','Governance'),
(5,25,'employee','Principal Security Engineer','30 LPA - 60 LPA','Mumbai','Vision','Leadership');

INSERT INTO quiz_questions 
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(6,26,'Which design principle focuses on making elements visually distinct?','Contrast','Alignment','Repetition','Proximity','Contrast','Level 1 (Easy)'),
(6,26,'Which color model is primarily used for digital screen design?','RGB','CMYK','HSL','HEX','RGB','Level 1 (Easy)'),
(6,26,'Which design principle ensures elements are visually connected?','Proximity','Contrast','Hierarchy','Animation','Proximity','Level 1 (Easy)'),
(6,26,'Which tool is widely used for UI prototyping?','Adobe XD','MS Word','PowerPoint','Excel','Adobe XD','Level 1 (Easy)'),
(6,26,'Which UI element allows users to select one option from multiple choices?','Radio Button','Slider','Dropdown','Textbox','Radio Button','Level 1 (Easy)'),
(6,26,'Which UI element allows users to input text?','Text Field','Checkbox','Slider','Toggle','Text Field','Level 1 (Easy)'),
(6,26,'Which file format supports scalable vector graphics?','SVG','JPG','MP3','MP4','SVG','Level 1 (Easy)'),
-- Medium (7)
(6,26,'Which concept refers to designing interfaces for different screen sizes?','Responsive Design','Static Design','Print Design','Vector Design','Responsive Design','Level 2 (Medium)'),
(6,26,'Which principle ensures consistent design patterns across screens?','Consistency','Randomization','Complexity','Decoration','Consistency','Level 2 (Medium)'),
(6,26,'Which UI component is used to display hidden navigation options?','Hamburger Menu','Footer','Header','Sidebar','Hamburger Menu','Level 2 (Medium)'),
(6,26,'Which usability principle focuses on reducing user effort?','Simplicity','Complexity','Animation','Decoration','Simplicity','Level 2 (Medium)'),
(6,26,'Which concept ensures users can easily understand how to use an interface?','Usability','Encryption','Compression','Indexing','Usability','Level 2 (Medium)'),
(6,26,'Which layout system is commonly used in modern web UI design?','Grid System','Binary Tree','Bubble Sort','Hash Table','Grid System','Level 2 (Medium)'),
(6,26,'Which design guideline improves readability of long text blocks?','Proper Line Spacing','Large Animations','Bright Colors','Random Fonts','Proper Line Spacing','Level 2 (Medium)'),
-- Hard (6)
(6,26,'Which typography property controls space between lines of text?','Line Height','Font Weight','Letter Spacing','Font Style','Line Height','Level 3 (Hard)'),
(6,26,'Which design approach focuses on designing for mobile devices first?','Mobile First Design','Desktop First Design','Print First Design','Tablet First Design','Mobile First Design','Level 3 (Hard)'),
(6,26,'Which principle helps guide users attention to important elements?','Visual Hierarchy','Compression','Data Mining','Sorting','Visual Hierarchy','Level 3 (Hard)'),
(6,26,'Which design concept improves accessibility for color-blind users?','Color Contrast Guidelines','3D Animation','Gradient Overlay','Image Filters','Color Contrast Guidelines','Level 3 (Hard)'),
(6,26,'Which technique helps maintain consistent spacing between UI elements?','Design System','Hashing','Encryption','Debugging','Design System','Level 3 (Hard)'),
(6,26,'Which design framework by Google provides UI guidelines?','Material Design','Bootstrap','TensorFlow','Angular','Material Design','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(6,26,'student','UI Design Fundamentals','Layout, Color Theory','Coursera'),
(6,26,'student','Adobe XD UI Design Course','Wireframes, Prototypes','Udemy'),
(6,26,'student','Figma for Beginners','Design Tools, Collaboration','Udemy'),
(6,26,'student','Responsive Web Design','Layouts, Media Queries','freeCodeCamp'),
(6,26,'student','UI Design with Material Design','Google UI Guidelines','Coursera'),
(6,26,'employee','Advanced UI Design Systems','Design Systems, Components','Coursera'),
(6,26,'employee','Figma Advanced UI Design','Auto Layout, Components','Udemy'),
(6,26,'employee','Accessibility in UI Design','WCAG, Inclusive Design','edX'),
(6,26,'employee','Design Systems Masterclass','Scalable UI Systems','Udemy'),
(6,26,'employee','Advanced Prototyping Techniques','Interactive Prototypes','Coursera');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(6,26,'student','Junior UI Designer','4 LPA - 7 LPA','Bangalore','Figma','Layout Design'),
(6,26,'student','UI Design Intern','2 LPA - 4 LPA','Chennai','Wireframes','Figma'),
(6,26,'student','Web UI Designer','3 LPA - 6 LPA','Hyderabad','HTML/CSS','Responsive UI'),
(6,26,'student','Product UI Designer','4 LPA - 8 LPA','Pune','Design Tools','Prototyping'),
(6,26,'student','Mobile UI Designer','4 LPA - 7 LPA','Mumbai','Mobile Layout','Design Systems'),
(6,26,'employee','Senior UI Designer','12 LPA - 22 LPA','Bangalore','Design Systems','Figma'),
(6,26,'employee','Lead UI Designer','18 LPA - 30 LPA','Hyderabad','UI Architecture','Design Leadership'),
(6,26,'employee','Product Design Lead','20 LPA - 35 LPA','Remote','Product UI','Strategy'),
(6,26,'employee','Design System Specialist','15 LPA - 28 LPA','Pune','Component Systems','Scalability'),
(6,26,'employee','Creative Director (UI)','25 LPA - 45 LPA','Mumbai','UI Strategy','Leadership');
INSERT INTO quiz_questions 
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(6,27,'Which method is commonly used to gather user feedback during design?','User Interviews','Database Queries','Code Compilation','Network Scanning','User Interviews','Level 1 (Easy)'),
(6,27,'Which UX technique organizes information into categories for better navigation?','Card Sorting','Wireframing','Prototyping','Animation','Card Sorting','Level 1 (Easy)'),
(6,27,'Which document outlines the structure of a website or app?','Information Architecture','Database Schema','Source Code','System Log','Information Architecture','Level 1 (Easy)'),
(6,27,'Which UX deliverable shows the structure and hierarchy of pages?','Site Map','Bar Chart','Spreadsheet','Network Diagram','Site Map','Level 1 (Easy)'),
(6,27,'Which usability principle focuses on making interfaces easy to learn?','Learnability','Encryption','Compression','Debugging','Learnability','Level 1 (Easy)'),
(6,27,'Which UX method involves sketching ideas quickly on paper?','Paper Prototyping','Code Compilation','Database Modeling','Network Mapping','Paper Prototyping','Level 1 (Easy)'),
(6,27,'Which UX artifact represents fictional users based on research data?','User Persona','Database Record','API Endpoint','Server Configuration','User Persona','Level 1 (Easy)'),
-- Medium (7)
(6,27,'Which testing method compares two versions of a design to determine which performs better?','A/B Testing','Unit Testing','Integration Testing','Load Testing','A/B Testing','Level 2 (Medium)'),
(6,27,'Which design process emphasizes empathy with users?','Design Thinking','Agile Development','Waterfall Model','DevOps','Design Thinking','Level 2 (Medium)'),
(6,27,'Which prototype type closely resembles the final product with detailed interactions?','High Fidelity Prototype','Low Fidelity Prototype','Paper Prototype','Static Prototype','High Fidelity Prototype','Level 2 (Medium)'),
(6,27,'Which UX research method involves observing users in their natural environment?','Field Study','Unit Testing','Code Review','Data Mining','Field Study','Level 2 (Medium)'),
(6,27,'Which UX metric measures how quickly users complete a task?','Task Completion Time','Server Response Time','Network Speed','Download Rate','Task Completion Time','Level 2 (Medium)'),
(6,27,'Which technique visualizes how users interact with different parts of a page?','Heatmap','Histogram','Pie Chart','Scatter Plot','Heatmap','Level 2 (Medium)'),
(6,27,'Which UX principle ensures the interface behaves in predictable ways?','Consistency','Randomization','Decoration','Animation','Consistency','Level 2 (Medium)'),
-- Hard (6)
(6,27,'Which UX concept ensures users can easily recover from mistakes?','Error Recovery','Data Compression','Encryption','Indexing','Error Recovery','Level 3 (Hard)'),
(6,27,'Which UX goal focuses on making a product enjoyable and satisfying to use?','User Satisfaction','Data Security','Compression','Indexing','User Satisfaction','Level 3 (Hard)'),
(6,27,'Which UX research method evaluates designs using usability principles?','Heuristic Evaluation','Database Testing','Network Monitoring','Code Optimization','Heuristic Evaluation','Level 3 (Hard)'),
(6,27,'Which UX artifact maps the complete experience of a user interacting with a product?','User Journey Map','Network Diagram','Database Table','Server Chart','User Journey Map','Level 3 (Hard)'),
(6,27,'Which UX strategy focuses on designing products centered around user needs?','User-Centered Design','Server Architecture','Database Optimization','Network Engineering','User-Centered Design','Level 3 (Hard)'),
(6,27,'Which UX analysis method identifies patterns in qualitative research data?','Thematic Analysis','Binary Search','Sorting Algorithm','Hashing','Thematic Analysis','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(6,27,'student','UX Design Fundamentals','User Research, Wireframing','Coursera'),
(6,27,'student','Google UX Design Professional Certificate','UX Process, Prototyping','Coursera'),
(6,27,'student','Figma for UX Designers','Wireframes, Prototypes','Udemy'),
(6,27,'student','User Research Methods','Surveys, Interviews','edX'),
(6,27,'student','Interaction Design Basics','User Flow, Usability','Coursera'),
(6,27,'employee','Advanced UX Strategy','Product UX Planning','Coursera'),
(6,27,'employee','UX Research Masterclass','Research Analysis','Udemy'),
(6,27,'employee','Usability Testing Techniques','User Testing','edX'),
(6,27,'employee','Design Thinking for Innovation','Problem Solving','Coursera'),
(6,27,'employee','Advanced Prototyping','Interactive UX','Udemy');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(6,27,'student','Junior UX Designer','4 LPA - 7 LPA','Bangalore','Wireframing','User Research'),
(6,27,'student','UX Design Intern','2 LPA - 4 LPA','Chennai','Prototyping','Figma'),
(6,27,'student','UX Research Assistant','3 LPA - 6 LPA','Hyderabad','Surveys','User Interviews'),
(6,27,'student','Product UX Designer','4 LPA - 8 LPA','Pune','User Flow','Usability'),
(6,27,'student','Mobile UX Designer','4 LPA - 7 LPA','Mumbai','Mobile UX','Prototyping'),
(6,27,'employee','Senior UX Designer','12 LPA - 22 LPA','Bangalore','UX Strategy','Research'),
(6,27,'employee','Lead UX Designer','18 LPA - 30 LPA','Hyderabad','Product UX','Leadership'),
(6,27,'employee','UX Research Lead','20 LPA - 35 LPA','Remote','Research','Insights'),
(6,27,'employee','Product Experience Manager','22 LPA - 40 LPA','Pune','UX Planning','Strategy'),
(6,27,'employee','Head of UX','30 LPA - 55 LPA','Mumbai','UX Vision','Leadership');
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(6,28,'What is the main goal of product design?','Create useful and usable products','Write code','Manage servers','Test networks','Create useful and usable products','Level 1 (Easy)'),
(6,28,'Which tool is widely used for product UI/UX design?','Figma','MySQL','Excel','Notepad','Figma','Level 1 (Easy)'),
(6,28,'Which process focuses on understanding user needs before building a product?','User Research','Debugging','Compilation','Networking','User Research','Level 1 (Easy)'),
(6,28,'Which design artifact shows the basic layout of a product interface?','Wireframe','Database','Algorithm','Server','Wireframe','Level 1 (Easy)'),
(6,28,'Which role collaborates closely with developers and product managers?','Product Designer','Database Admin','Network Engineer','Security Analyst','Product Designer','Level 1 (Easy)'),
(6,28,'Which concept ensures a product is easy to use?','Usability','Encryption','Compression','Indexing','Usability','Level 1 (Easy)'),
(6,28,'Which prototype type is simple and quick to create?','Low Fidelity Prototype','High Fidelity Prototype','3D Model','Static Image','Low Fidelity Prototype','Level 1 (Easy)'),
-- Medium (7)
(6,28,'Which framework focuses on continuous product improvement based on user feedback?','Agile Methodology','Waterfall','Spiral Model','V Model','Agile Methodology','Level 2 (Medium)'),
(6,28,'Which document describes the features and requirements of a product?','Product Requirements Document','System Log','Database Table','API Key','Product Requirements Document','Level 2 (Medium)'),
(6,28,'Which testing method evaluates how users interact with a product?','Usability Testing','Unit Testing','Integration Testing','Load Testing','Usability Testing','Level 2 (Medium)'),
(6,28,'Which design principle ensures the product interface is visually appealing?','Visual Hierarchy','Encryption','Debugging','Compression','Visual Hierarchy','Level 2 (Medium)'),
(6,28,'Which technique maps the steps users take to complete tasks?','User Flow','Data Mining','Sorting','Hashing','User Flow','Level 2 (Medium)'),
(6,28,'Which metric measures how satisfied users are with a product?','User Satisfaction','Network Speed','Disk Usage','CPU Load','User Satisfaction','Level 2 (Medium)'),
(6,28,'Which design strategy focuses on solving real user problems?','Human-Centered Design','Database Optimization','Server Configuration','Network Design','Human-Centered Design','Level 2 (Medium)'),
-- Hard (6)
(6,28,'Which design artifact visualizes the entire experience users have with a product?','Customer Journey Map','Database Diagram','Network Chart','Server Map','Customer Journey Map','Level 3 (Hard)'),
(6,28,'Which analysis technique identifies common themes in user feedback?','Thematic Analysis','Binary Search','Bubble Sort','Hashing','Thematic Analysis','Level 3 (Hard)'),
(6,28,'Which product design goal ensures a product delivers value to both users and business?','Product-Market Fit','Data Compression','Encryption','Indexing','Product-Market Fit','Level 3 (Hard)'),
(6,28,'Which strategy prioritizes features based on user value and business impact?','Product Roadmapping','Database Indexing','Code Refactoring','Network Routing','Product Roadmapping','Level 3 (Hard)'),
(6,28,'Which evaluation method reviews a product interface based on usability principles?','Heuristic Evaluation','Code Testing','Network Monitoring','Database Querying','Heuristic Evaluation','Level 3 (Hard)'),
(6,28,'Which product metric measures how often users return to the product?','User Retention','CPU Usage','Disk Speed','Bandwidth','User Retention','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(6,28,'student','Product Design Fundamentals','UX Basics, Wireframing','Coursera'),
(6,28,'student','Figma UI/UX Product Design','Prototyping, Layout','Udemy'),
(6,28,'student','Design Thinking for Products','User Empathy, Ideation','Coursera'),
(6,28,'student','Interaction Design Basics','User Flow, Prototypes','edX'),
(6,28,'student','Product Management Essentials','Product Strategy','Coursera'),
(6,28,'employee','Advanced Product Design','Product Strategy','Coursera'),
(6,28,'employee','Design Systems for Products','Components, Systems','Udemy'),
(6,28,'employee','UX Research for Product Designers','User Research','edX'),
(6,28,'employee','Product Innovation & Strategy','Innovation Methods','Coursera'),
(6,28,'employee','Advanced Prototyping Techniques','Interactive Design','Udemy');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(6,28,'student','Junior Product Designer','5 LPA - 8 LPA','Bangalore','Wireframing','Figma'),
(6,28,'student','Product Design Intern','2 LPA - 4 LPA','Chennai','UI/UX Basics','Prototyping'),
(6,28,'student','Associate Product Designer','4 LPA - 7 LPA','Hyderabad','User Flow','Research'),
(6,28,'student','Mobile Product Designer','5 LPA - 8 LPA','Pune','Mobile UX','Design Systems'),
(6,28,'student','Web Product Designer','4 LPA - 7 LPA','Mumbai','Web UI','Layout'),
(6,28,'employee','Senior Product Designer','15 LPA - 28 LPA','Bangalore','Product Strategy','UX'),
(6,28,'employee','Lead Product Designer','20 LPA - 35 LPA','Hyderabad','Design Leadership','Product Vision'),
(6,28,'employee','Product Design Manager','22 LPA - 40 LPA','Remote','Product Planning','Strategy'),
(6,28,'employee','Head of Product Design','30 LPA - 55 LPA','Pune','Product Direction','Leadership'),
(6,28,'employee','Principal Product Designer','35 LPA - 60 LPA','Mumbai','Innovation','Design Strategy');
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(6,29,'What is the main focus of interaction design?','User interaction with digital products','Database design','Server management','Network configuration','User interaction with digital products','Level 1 (Easy)'),
(6,29,'Which design element responds when a user clicks or taps?','Interactive Element','Database Query','Network Packet','System Log','Interactive Element','Level 1 (Easy)'),
(6,29,'Which tool is widely used for creating interactive prototypes?','Figma','Excel','MySQL','Notepad','Figma','Level 1 (Easy)'),
(6,29,'Which design artifact shows how users move through an interface?','User Flow','Database Diagram','Network Chart','Server Map','User Flow','Level 1 (Easy)'),
(6,29,'Which design technique helps visualize screen transitions?','Storyboarding','Debugging','Encryption','Compression','Storyboarding','Level 1 (Easy)'),
(6,29,'Which concept ensures that actions in the interface give immediate feedback?','User Feedback','Data Backup','Encryption','Caching','User Feedback','Level 1 (Easy)'),
(6,29,'Which prototype type is simple and quick for testing interaction ideas?','Low Fidelity Prototype','High Fidelity Prototype','3D Model','Static Image','Low Fidelity Prototype','Level 1 (Easy)'),
-- Medium (7)
(6,29,'Which principle ensures interactive elements behave predictably?','Consistency','Compression','Encryption','Indexing','Consistency','Level 2 (Medium)'),
(6,29,'Which testing method evaluates how users interact with interface elements?','Usability Testing','Unit Testing','Integration Testing','Load Testing','Usability Testing','Level 2 (Medium)'),
(6,29,'Which interaction design concept shows system status after an action?','Visual Feedback','Database Logging','Network Monitoring','Data Parsing','Visual Feedback','Level 2 (Medium)'),
(6,29,'Which diagram maps possible user actions and system responses?','Interaction Flow Diagram','Database Schema','Network Diagram','System Log','Interaction Flow Diagram','Level 2 (Medium)'),
(6,29,'Which principle helps reduce user errors in interfaces?','Error Prevention','Data Compression','Encryption','Debugging','Error Prevention','Level 2 (Medium)'),
(6,29,'Which design method focuses on rapid iteration of interface ideas?','Prototyping','Sorting','Hashing','Indexing','Prototyping','Level 2 (Medium)'),
(6,29,'Which UX concept ensures smooth navigation between screens?','Navigation Design','Code Optimization','Server Deployment','Network Routing','Navigation Design','Level 2 (Medium)'),
-- Hard (6)
(6,29,'Which design principle emphasizes making system status visible to users?','Visibility of System Status','Data Encryption','Memory Allocation','Process Scheduling','Visibility of System Status','Level 3 (Hard)'),
(6,29,'Which interaction technique uses animations to show transitions between states?','Microinteractions','Binary Search','Sorting','Hashing','Microinteractions','Level 3 (Hard)'),
(6,29,'Which design artifact visualizes how users complete tasks step by step?','Task Flow','Database Diagram','Server Chart','Network Map','Task Flow','Level 3 (Hard)'),
(6,29,'Which design method evaluates interfaces using usability guidelines?','Heuristic Evaluation','Code Testing','Network Monitoring','Database Querying','Heuristic Evaluation','Level 3 (Hard)'),
(6,29,'Which concept ensures users can undo actions easily?','User Control and Freedom','Encryption','Compression','Debugging','User Control and Freedom','Level 3 (Hard)'),
(6,29,'Which evaluation method observes users interacting with prototypes?','User Testing','Server Testing','Database Optimization','Network Testing','User Testing','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(6,29,'student','Interaction Design Fundamentals','User Flow, Interaction Basics','Coursera'),
(6,29,'student','Figma Interactive Prototyping','Prototypes, Animations','Udemy'),
(6,29,'student','UI Motion Design','Transitions, Microinteractions','Coursera'),
(6,29,'student','Human Computer Interaction Basics','User Interaction Principles','edX'),
(6,29,'student','Mobile Interaction Design','Touch Interactions','Coursera'),
(6,29,'employee','Advanced Interaction Design','Interaction Strategy','Coursera'),
(6,29,'employee','Microinteractions Masterclass','Animations, Transitions','Udemy'),
(6,29,'employee','Usability Testing for Designers','User Testing','edX'),
(6,29,'employee','Design Systems for Interaction','Component Interaction','Udemy'),
(6,29,'employee','Advanced UX Prototyping','Interactive Experiences','Coursera');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(6,29,'student','Junior Interaction Designer','4 LPA - 7 LPA','Bangalore','User Flow','Prototyping'),
(6,29,'student','Interaction Design Intern','2 LPA - 4 LPA','Chennai','Wireframes','Figma'),
(6,29,'student','UI Interaction Designer','4 LPA - 7 LPA','Hyderabad','Animations','Microinteractions'),
(6,29,'student','Mobile Interaction Designer','4 LPA - 8 LPA','Pune','Touch UI','Navigation'),
(6,29,'student','Web Interaction Designer','4 LPA - 7 LPA','Mumbai','Interactive UI','Layout'),
(6,29,'employee','Senior Interaction Designer','12 LPA - 22 LPA','Bangalore','Interaction Strategy','UX'),
(6,29,'employee','Lead Interaction Designer','18 LPA - 30 LPA','Hyderabad','Product UX','Leadership'),
(6,29,'employee','Interaction Design Manager','20 LPA - 35 LPA','Remote','Design Systems','Strategy'),
(6,29,'employee','UX Interaction Architect','22 LPA - 40 LPA','Pune','UX Architecture','Planning'),
(6,29,'employee','Principal Interaction Designer','30 LPA - 55 LPA','Mumbai','Innovation','Leadership');
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(6,30,'What is the primary goal of UX research?','Understand user needs and behaviors','Write application code','Manage servers','Design networks','Understand user needs and behaviors','Level 1 (Easy)'),
(6,30,'Which method involves asking users questions directly?','User Interviews','Code Review','Debugging','Network Scanning','User Interviews','Level 1 (Easy)'),
(6,30,'Which research method collects opinions from many users quickly?','Survey','Algorithm Test','Database Query','System Log','Survey','Level 1 (Easy)'),
(6,30,'Which UX artifact represents fictional users based on research?','Persona','Database Schema','Network Map','Server Log','Persona','Level 1 (Easy)'),
(6,30,'Which method observes users interacting with a product?','User Observation','Encryption','Compression','Indexing','User Observation','Level 1 (Easy)'),
(6,30,'Which research output summarizes insights about user behavior?','Research Report','Database Table','Server Chart','Network Diagram','Research Report','Level 1 (Easy)'),
(6,30,'Which type of research happens before designing a product?','Exploratory Research','Maintenance','Debugging','Deployment','Exploratory Research','Level 1 (Easy)'),
-- Medium (7)
(6,30,'Which UX research method studies user behavior in real environments?','Field Study','Unit Testing','Network Monitoring','Code Compilation','Field Study','Level 2 (Medium)'),
(6,30,'Which technique identifies patterns in qualitative research data?','Thematic Analysis','Binary Search','Bubble Sort','Hashing','Thematic Analysis','Level 2 (Medium)'),
(6,30,'Which method evaluates how easy a product is to use?','Usability Testing','Integration Testing','Load Testing','Security Testing','Usability Testing','Level 2 (Medium)'),
(6,30,'Which UX metric measures user satisfaction with a product?','Customer Satisfaction Score','Disk Speed','CPU Usage','Network Speed','Customer Satisfaction Score','Level 2 (Medium)'),
(6,30,'Which research approach uses numerical data and statistics?','Quantitative Research','Qualitative Research','Heuristic Review','Design Sprint','Quantitative Research','Level 2 (Medium)'),
(6,30,'Which research approach focuses on user opinions and experiences?','Qualitative Research','Data Compression','Encryption','Debugging','Qualitative Research','Level 2 (Medium)'),
(6,30,'Which diagram shows the steps users take to complete tasks?','User Journey Map','Network Diagram','Database Table','Server Map','User Journey Map','Level 2 (Medium)'),
-- Hard (6)
(6,30,'Which UX research technique tests a design with real users performing tasks?','Moderated Usability Testing','Code Refactoring','Network Simulation','Database Optimization','Moderated Usability Testing','Level 3 (Hard)'),
(6,30,'Which metric measures how many users successfully complete a task?','Task Success Rate','CPU Load','Disk Utilization','Network Bandwidth','Task Success Rate','Level 3 (Hard)'),
(6,30,'Which research framework focuses on discovering unmet user needs?','Design Thinking Research','Database Analysis','Server Optimization','Network Design','Design Thinking Research','Level 3 (Hard)'),
(6,30,'Which method evaluates a design using established usability principles?','Heuristic Evaluation','System Testing','Security Scanning','Network Monitoring','Heuristic Evaluation','Level 3 (Hard)'),
(6,30,'Which analysis approach identifies relationships between research variables?','Statistical Analysis','Sorting Algorithm','Hashing','Binary Search','Statistical Analysis','Level 3 (Hard)'),
(6,30,'Which UX research technique groups participants to discuss product experiences?','Focus Group','Code Review','Network Debugging','Database Query','Focus Group','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES

(6,30,'student','UX Research Fundamentals','User Interviews, Surveys','Coursera'),
(6,30,'student','Google UX Research Course','User Testing, Personas','Coursera'),
(6,30,'student','Qualitative UX Research','Interviews, Observations','Udemy'),
(6,30,'student','Quantitative Research Methods','Statistics, Data Analysis','edX'),

(6,30,'student','Usability Testing Basics','Testing Methods','Coursera'),
(6,30,'employee','Advanced UX Research','Research Strategy','Coursera'),
(6,30,'employee','Data Analysis for UX Researchers','Statistical Analysis','Udemy'),
(6,30,'employee','User Behavior Analytics','Behavior Insights','edX'),
(6,30,'employee','Product Research Strategy','Research Planning','Coursera'),
(6,30,'employee','Advanced Usability Testing','Testing Frameworks','Udemy');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(6,30,'student','Junior UX Researcher','4 LPA - 7 LPA','Bangalore','User Interviews','Analysis'),
(6,30,'student','UX Research Intern','2 LPA - 4 LPA','Chennai','Surveys','Research'),
(6,30,'student','User Research Assistant','3 LPA - 6 LPA','Hyderabad','Data Collection','Observation'),
(6,30,'student','UX Research Analyst','4 LPA - 7 LPA','Pune','Research Methods','Insights'),
(6,30,'student','Product Research Associate','4 LPA - 7 LPA','Mumbai','User Studies','Data'),
(6,30,'employee','Senior UX Researcher','12 LPA - 22 LPA','Bangalore','Research Strategy','Analysis'),
(6,30,'employee','Lead UX Researcher','18 LPA - 30 LPA','Hyderabad','User Insights','Leadership'),
(6,30,'employee','UX Research Manager','20 LPA - 35 LPA','Remote','Research Planning','Strategy'),
(6,30,'employee','Principal UX Researcher','25 LPA - 45 LPA','Pune','User Behavior','Innovation'),
(6,30,'employee','Head of UX Research','30 LPA - 55 LPA','Mumbai','Research Vision','Leadership');

-- DOMAIN 7: DATABASE MANAGEMENT (Roles 31-35)- --- Role 31: Database Administrator ---
INSERT INTO quiz_questions 
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level) 
VALUES
-- Easy (7)
(7,31,'What is the primary role of a DBA?','Manage & Maintain Databases','Design Logos','Write CSS','Sell Software','Manage & Maintain Databases','Level 1 (Easy)'),
(7,31,'Backups are important for?','Data Recovery','Filling Hard Drives','Slowing System','Testing Printers','Data Recovery','Level 1 (Easy)'),
(7,31,'Which SQL command retrieves data from a database?','SELECT','UPDATE','DELETE','INSERT','SELECT','Level 1 (Easy)'),
(7,31,'What does SQL stand for?','Structured Query Language','System Query Language','Server Query Language','Simple Query Language','Structured Query Language','Level 1 (Easy)'),
(7,31,'Which command is used to add new records into a table?','INSERT','UPDATE','DELETE','SELECT','INSERT','Level 1 (Easy)'),
(7,31,'Which database object stores data in rows and columns?','Table','View','Index','Trigger','Table','Level 1 (Easy)'),
(7,31,'Which command removes data from a table?','DELETE','INSERT','CREATE','ALTER','DELETE','Level 1 (Easy)'),
-- Medium (7)
(7,31,'Which command grants user privileges in SQL?','GRANT','PERMIT','ALLOW','ACCESS','GRANT','Level 2 (Medium)'),
(7,31,'What is normalization used for?','Reduce Data Redundancy','Increase Data Size','Duplicate Data','Delete Tables','Reduce Data Redundancy','Level 2 (Medium)'),
(7,31,'What is a primary key?','Unique identifier for each row','Duplicate field','Foreign key reference','Table index','Unique identifier for each row','Level 2 (Medium)'),
(7,31,'Which database object improves query performance?','Index','Table','Trigger','View','Index','Level 2 (Medium)'),
(7,31,'What does ACID stand for in database systems?','Atomicity Consistency Isolation Durability','Accuracy Consistency Integrity Data','Atomicity Connection Isolation Durability','Access Control Integration Data','Atomicity Consistency Isolation Durability','Level 2 (Medium)'),
(7,31,'Which SQL clause filters records based on conditions?','WHERE','ORDER BY','GROUP BY','SELECT','WHERE','Level 2 (Medium)'),
(7,31,'Which SQL command modifies table structure?','ALTER','INSERT','UPDATE','DELETE','ALTER','Level 2 (Medium)'),
-- Hard (6)
(7,31,'What is a database deadlock?','Two transactions waiting for each other','Database crash','Slow query','Memory leak','Two transactions waiting for each other','Level 3 (Hard)'),
(7,31,'Which backup type stores only changed data since last backup?','Incremental Backup','Full Backup','Mirror Backup','Shadow Backup','Incremental Backup','Level 3 (Hard)'),
(7,31,'Which isolation level prevents dirty reads in transactions?','Read Committed','Read Uncommitted','Repeatable Read','Serializable','Read Committed','Level 3 (Hard)'),
(7,31,'Which database object automatically executes in response to events?','Trigger','View','Table','Index','Trigger','Level 3 (Hard)'),
(7,31,'Which technique distributes database load across multiple servers?','Database Replication','Normalization','Indexing','Caching','Database Replication','Level 3 (Hard)'),
(7,31,'Which query operation combines rows from two tables based on a related column?','JOIN','MERGE','CONNECT','LINK','JOIN','Level 3 (Hard)');INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(7,31,'student','Oracle Database Administration','Oracle DB','Udemy'),
(7,31,'student','MySQL Database Administration','MySQL, Linux','Coursera'),
(7,31,'student','SQL Server Fundamentals','MSSQL Basics','Microsoft'),
(7,31,'student','Linux for DBAs','Command Line','edX'),
(7,31,'student','Database Backup & Recovery','Disaster Recovery','Udemy'),
(7,31,'employee','Advanced Performance Tuning','Query Optimization','Coursera'),
(7,31,'employee','Cloud Database Management','AWS RDS, Azure SQL','Udemy'),
(7,31,'employee','NoSQL Administration','MongoDB, Cassandra','edX'),
(7,31,'employee','PostgreSQL Administration','Postgres Tuning','Udemy'),
(7,31,'employee','High Availability Clusters','Replication, RAC','Coursera');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(7,31,'student','Junior DBA','4 LPA - 7 LPA','Bangalore, Pune','SQL','Linux'),
(7,31,'student','Database Support','3 LPA - 6 LPA','Hyderabad','Monitoring','Tickets'),
(7,31,'student','SQL Trainee','3 LPA - 5 LPA','Chennai','Queries','Basics'),
(7,31,'student','Associate DBA','5 LPA - 8 LPA','Gurgaon','Oracle/MySQL','Backup'),
(7,31,'student','IT Operations (DB)','4 LPA - 7 LPA','Mumbai','Installation','Patching'),
(7,31,'employee','Senior DBA','12 LPA - 22 LPA','Bangalore','Performance','Architecture'),
(7,31,'employee','Database Lead','18 LPA - 30 LPA','Hyderabad','Team Mgmt','Strategy'),
(7,31,'employee','Cloud Database Engineer','15 LPA - 28 LPA','Pune','RDS/Cloud SQL','Migration'),
(7,31,'employee','PostgreSQL Expert','14 LPA - 25 LPA','Remote','Open Source','Tuning'),
(7,31,'employee','Database Reliability Eng','18 LPA - 35 LPA','Mumbai','Automation','SRE');
-- --- Role 32: SQL Developer ---
INSERT INTO quiz_questions 
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level) 
VALUES
-- Easy (7)
(7,32,'Which SQL clause filters rows?','WHERE','FILTER','SELECT','SORT','WHERE','Level 1 (Easy)'),
(7,32,'Which SQL command retrieves data from a table?','SELECT','UPDATE','DELETE','INSERT','SELECT','Level 1 (Easy)'),
(7,32,'Which join returns all rows from both tables?','FULL OUTER JOIN','INNER JOIN','LEFT JOIN','RIGHT JOIN','FULL OUTER JOIN','Level 1 (Easy)'),
(7,32,'A Primary Key must be?','Unique and Not Null','Duplicate','Null','Text only','Unique and Not Null','Level 1 (Easy)'),
(7,32,'Which command changes data in a table?','UPDATE','CHANGE','MODIFY','ALTER','UPDATE','Level 1 (Easy)'),
(7,32,'Which SQL command adds new rows into a table?','INSERT','ADD','CREATE','APPEND','INSERT','Level 1 (Easy)'),
(7,32,'Which clause sorts query results?','ORDER BY','SORT BY','GROUP BY','FILTER','ORDER BY','Level 1 (Easy)'),
-- Medium (7)
(7,32,'Stored Procedures are?','Saved SQL Code','Temporary Files','Error Logs','Images','Saved SQL Code','Level 2 (Medium)'),
(7,32,'Which constraint ensures values are unique in a column?','UNIQUE','CHECK','FOREIGN KEY','DEFAULT','UNIQUE','Level 2 (Medium)'),
(7,32,'Which SQL clause groups rows with similar values?','GROUP BY','ORDER BY','WHERE','SELECT','GROUP BY','Level 2 (Medium)'),
(7,32,'Which function counts rows in a table?','COUNT()','SUM()','MAX()','AVG()','COUNT()','Level 2 (Medium)'),
(7,32,'Which SQL keyword combines results from two queries?','UNION','MERGE','JOIN','CONNECT','UNION','Level 2 (Medium)'),
(7,32,'Which command removes a table from the database?','DROP','DELETE','REMOVE','CLEAR','DROP','Level 2 (Medium)'),
(7,32,'Which constraint links a column to another table?','FOREIGN KEY','PRIMARY KEY','UNIQUE','INDEX','FOREIGN KEY','Level 2 (Medium)'),
-- Hard (6)
(7,32,'Which SQL function returns the highest value in a column?','MAX()','MIN()','SUM()','COUNT()','MAX()','Level 3 (Hard)'),
(7,32,'Which join returns only matching rows from both tables?','INNER JOIN','FULL JOIN','LEFT JOIN','RIGHT JOIN','INNER JOIN','Level 3 (Hard)'),
(7,32,'Which concept reduces duplicate data in databases?','Normalization','Replication','Indexing','Partitioning','Normalization','Level 3 (Hard)'),
(7,32,'Which database object improves query performance by indexing columns?','Index','Trigger','View','Procedure','Index','Level 3 (Hard)'),
(7,32,'Which SQL statement creates a new table?','CREATE TABLE','MAKE TABLE','NEW TABLE','BUILD TABLE','CREATE TABLE','Level 3 (Hard)'),
(7,32,'Which clause filters grouped results?','HAVING','WHERE','ORDER BY','GROUP BY','HAVING','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(7,32,'student','The Complete SQL Bootcamp','PostgreSQL, Queries','Udemy'),
(7,32,'student','Oracle PL/SQL Fundamentals','PL/SQL Programming','Coursera'),
(7,32,'student','T-SQL for Beginners','MSSQL Querying','Udemy'),
(7,32,'student','Advanced SQL Queries','Window Functions','edX'),
(7,32,'student','Database Design Basics','ER Diagrams','Coursera'),
(7,32,'employee','Advanced PL/SQL Programming','Triggers, Packages','Udemy'),
(7,32,'employee','SQL Performance Tuning','Optimization','Coursera'),
(7,32,'employee','Data Warehousing with SQL','ETL, Star Schema','Udemy'),
(7,32,'employee','Python for SQL Developers','Automation, Pandas','edX'),
(7,32,'employee','Big Data SQL (Hive/Impala)','Big Data Queries','Coursera');

INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(7,32,'student','Junior SQL Developer','4 LPA - 7 LPA','Bangalore, Pune','SQL','Logic'),
(7,32,'student','Data Analyst Intern','3 LPA - 6 LPA','Hyderabad','Queries','Reporting'),
(7,32,'student','Backend Intern','3 LPA - 6 LPA','Chennai','DB Design','API'),
(7,32,'student','Database Developer','4 LPA - 8 LPA','Gurgaon','PL/SQL','T-SQL'),
(7,32,'student','Report Developer','4 LPA - 7 LPA','Mumbai','SSRS','SQL'),
(7,32,'employee','Senior SQL Developer','10 LPA - 20 LPA','Bangalore','Optimization','Architecture'),
(7,32,'employee','Database Lead','15 LPA - 28 LPA','Hyderabad','Design','Team Lead'),
(7,32,'employee','Data Engineer (SQL)','12 LPA - 25 LPA','Pune','ETL','Warehousing'),
(7,32,'employee','BI Developer','10 LPA - 22 LPA','Mumbai','SQL','Tableau/PowerBI'),
(7,32,'employee','Backend Lead','18 LPA - 35 LPA','Bangalore','DB Design','Scalability');
-- --- Role 33: Data Architect ---
INSERT INTO quiz_questions 
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level) 
VALUES
-- Easy (7)
(7,33,'A Data Architect designs?','Data Models & Flow','Buildings','Logos','Networks','Data Models & Flow','Level 1 (Easy)'),
(7,33,'What is an ER Diagram?','Entity Relationship Diagram','Emergency Room','Electronic Record','Easy Read','Entity Relationship Diagram','Level 1 (Easy)'),
(7,33,'Data Governance ensures?','Data Quality & Policy','Faster Internet','Cheaper Hardware','More Colors','Data Quality & Policy','Level 1 (Easy)'),
(7,33,'Scalability in databases means?','Handling Growth','Looking Good','Being Small','Being Cheap','Handling Growth','Level 1 (Easy)'),
(7,33,'NoSQL is good for?','Unstructured/Big Data','Small Tables','Fixed Schema','Old Systems','Unstructured/Big Data','Level 1 (Easy)'),
(7,33,'Which database model uses tables and relations?','Relational Model','Hierarchical Model','Graph Model','Object Model','Relational Model','Level 1 (Easy)'),
(7,33,'Which language is used to query relational databases?','SQL','HTML','CSS','Python','SQL','Level 1 (Easy)'),
-- Medium (7)
(7,33,'Which schema design is used in data warehouses for fast queries?','Star Schema','Circular Schema','Linear Schema','Flat Schema','Star Schema','Level 2 (Medium)'),
(7,33,'Which database design technique reduces redundancy?','Normalization','Duplication','Replication','Partitioning','Normalization','Level 2 (Medium)'),
(7,33,'Which component stores structured business data for analytics?','Data Warehouse','Web Server','API Gateway','Cache Memory','Data Warehouse','Level 2 (Medium)'),
(7,33,'Which database type uses nodes and relationships?','Graph Database','Relational Database','Flat File','Key Value Store','Graph Database','Level 2 (Medium)'),
(7,33,'Which architecture separates storage and compute layers?','Cloud Data Architecture','Client Only Architecture','Local Architecture','Standalone Architecture','Cloud Data Architecture','Level 2 (Medium)'),
(7,33,'Which concept ensures consistent and accurate data across systems?','Data Integrity','Data Loss','Data Duplication','Data Leak','Data Integrity','Level 2 (Medium)'),
(7,33,'Which database component speeds up query performance?','Index','Table','Column','Row','Index','Level 2 (Medium)'),
-- Hard (6)
(7,33,'Which architectural approach integrates data from multiple sources?','Data Integration Architecture','Network Architecture','File Architecture','Standalone Architecture','Data Integration Architecture','Level 3 (Hard)'),
(7,33,'Which design pattern organizes data warehouses into fact and dimension tables?','Star Schema','Snowball Schema','Flat Schema','Cluster Schema','Star Schema','Level 3 (Hard)'),
(7,33,'Which process transforms raw data into structured format for analysis?','ETL (Extract Transform Load)','Data Backup','Data Archiving','Data Deletion','ETL (Extract Transform Load)','Level 3 (Hard)'),
(7,33,'Which distributed database technique splits data across multiple servers?','Sharding','Normalization','Caching','Compression','Sharding','Level 3 (Hard)'),
(7,33,'Which system processes massive datasets across clusters of computers?','Big Data Platform','Local Database','Standalone Server','Desktop System','Big Data Platform','Level 3 (Hard)'),
(7,33,'Which architecture pattern separates operational and analytical databases?','Lambda Architecture','Single Tier','Flat Architecture','Client Only','Lambda Architecture','Level 3 (Hard)');INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(7,33,'student','Data Modeling Fundamentals','ER Diagrams, Normalization','Coursera'),
(7,33,'student','Database Design Masterclass','Relational Design','Udemy'),
(7,33,'student','Introduction to NoSQL','Mongo, Cassandra','edX'),
(7,33,'student','Big Data Architecture','Hadoop, Spark','Coursera'),
(7,33,'student','Cloud Data Concepts','AWS/Azure Data','Udacity'),
(7,33,'employee','Enterprise Data Architecture','TOGAF, Governance','Udemy'),
(7,33,'employee','Modern Data Stack','Snowflake, dbt','Coursera'),
(7,33,'employee','Data Mesh & Fabric','Modern Concepts','OReilly'),
(7,33,'employee','Advanced NoSQL Modeling','Graph, Document DBs','Udemy'),
(7,33,'employee','Cloud Data Architect','AWS/Azure Solutions','Coursera');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(7,33,'student','Junior Data Modeler','5 LPA - 9 LPA','Bangalore','SQL','Design'),
(7,33,'student','Data Engineer Intern','4 LPA - 7 LPA','Pune','ETL','Python'),
(7,33,'student','Database Trainee','3 LPA - 6 LPA','Hyderabad','Basics','ERD'),
(7,33,'student','Associate Architect','6 LPA - 10 LPA','Chennai','Documentation','Analysis'),
(7,33,'student','Business Intelligence Junior','5 LPA - 8 LPA','Gurgaon','Warehousing','SQL'),
(7,33,'employee','Data Architect','25 LPA - 50 LPA','Bangalore','System Design','Strategy'),
(7,33,'employee','Senior Data Modeler','18 LPA - 35 LPA','Hyderabad','Enterprise DB','Governance'),
(7,33,'employee','Principal Data Architect','35 LPA - 70 LPA','Remote','Vision','Cloud'),
(7,33,'employee','Big Data Architect','28 LPA - 55 LPA','Pune','Hadoop/Spark','Scalability'),
(7,33,'employee','Solutions Architect (Data)','25 LPA - 50 LPA','Mumbai','Client Solutions','Integration');
-- --- Role 34: ETL Developer ---
INSERT INTO quiz_questions 
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level) 
VALUES
-- Easy (7)
(7,34,'ETL stands for?','Extract Transform Load','Easy Text Load','Electronic Transfer Line','Edit Type List','Extract Transform Load','Level 1 (Easy)'),
(7,34,'Which is a common ETL tool?','Informatica','Photoshop','VLC','Paint','Informatica','Level 1 (Easy)'),
(7,34,'Data Transformation involves?','Cleaning & Formatting','Deleting everything','Selling data','Printing data','Cleaning & Formatting','Level 1 (Easy)'),
(7,34,'A Staging Area is used for?','Temporary storage before loading','Live production','Backup only','Video rendering','Temporary storage before loading','Level 1 (Easy)'),
(7,34,'Incremental Load means?','Loading only new/changed data','Loading everything again','Loading nothing','Loading random data','Loading only new/changed data','Level 1 (Easy)'),
(7,34,'Which language is commonly used for data queries?','SQL','HTML','CSS','XML','SQL','Level 1 (Easy)'),
(7,34,'Which system stores massive structured data for analytics?','Data Warehouse','Email Server','Web Server','Media Server','Data Warehouse','Level 1 (Easy)'),
-- Medium (7)
(7,34,'Which framework is widely used for big data processing?','Apache Spark','Photoshop','Illustrator','Notepad','Apache Spark','Level 2 (Medium)'),
(7,34,'Which distributed file system is used in Hadoop?','HDFS','NTFS','FAT32','EXT4','HDFS','Level 2 (Medium)'),
(7,34,'Which database type stores flexible schema data?','NoSQL','Relational','Hierarchical','Flat File','NoSQL','Level 2 (Medium)'),
(7,34,'Which pipeline step extracts data from sources?','Extraction','Loading','Archiving','Indexing','Extraction','Level 2 (Medium)'),
(7,34,'Which architecture processes data in real-time streams?','Streaming Architecture','Batch Architecture','Flat Architecture','Standalone Architecture','Streaming Architecture','Level 2 (Medium)'),
(7,34,'Which tool is used for workflow scheduling in data pipelines?','Apache Airflow','MS Paint','Photoshop','VLC','Apache Airflow','Level 2 (Medium)'),
(7,34,'Which storage solution is commonly used for big data analytics?','Data Lake','RAM','Cache','CPU','Data Lake','Level 2 (Medium)'),
-- Hard (6)
(7,34,'Which processing method handles large datasets in scheduled jobs?','Batch Processing','Real Time Processing','Manual Processing','Sequential Processing','Batch Processing','Level 3 (Hard)'),
(7,34,'Which concept distributes data across multiple nodes for scalability?','Sharding','Normalization','Compression','Encryption','Sharding','Level 3 (Hard)'),
(7,34,'Which technique replicates data across multiple servers for reliability?','Data Replication','Data Deletion','Data Compression','Data Masking','Data Replication','Level 3 (Hard)'),
(7,34,'Which architecture separates data ingestion, processing, and storage layers?','Data Pipeline Architecture','Flat Architecture','Single Tier','Standalone Architecture','Data Pipeline Architecture','Level 3 (Hard)'),
(7,34,'Which cloud service is used for scalable data storage and processing?','Big Data Platform','Desktop Server','Local Disk','Standalone System','Big Data Platform','Level 3 (Hard)'),
(7,34,'Which framework enables distributed data processing across clusters?','Apache Hadoop','MS Excel','PowerPoint','Word','Apache Hadoop','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(7,34,'student','ETL Testing & Development','Concepts, SQL','Udemy'),
(7,34,'student','Informatica PowerCenter','ETL Tool','Udemy'),
(7,34,'student','Python for Data Engineering','Pandas, Scripts','Coursera'),
(7,34,'student','Talend Open Studio','Open Source ETL','Udemy'),
(7,34,'student','SQL for Data Analysis','Advanced Queries','edX'),
(7,34,'employee','Advanced ETL with Spark','Big Data ETL','Coursera'),
(7,34,'employee','Cloud ETL (Glue/DataFactory)','AWS/Azure ETL','Udacity'),
(7,34,'employee','Airflow for Pipelines','Orchestration','Udemy'),
(7,34,'employee','Data Warehousing Patterns','Star/Snowflake','edX'),
(7,34,'employee','Real-time Data Streaming','Kafka, Flink','Coursera');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(7,34,'student','Junior ETL Developer','4 LPA - 7 LPA','Bangalore, Pune','SQL','Tool Basics'),
(7,34,'student','Data Engineer Intern','3 LPA - 6 LPA','Hyderabad','Python','SQL'),
(7,34,'student','Informatica Trainee','3 LPA - 6 LPA','Chennai','Informatica','Logic'),
(7,34,'student','BI Associate','4 LPA - 7 LPA','Gurgaon','ETL','Reporting'),
(7,34,'student','SQL Developer','4 LPA - 8 LPA','Mumbai','Procedures','Scripts'),
(7,34,'employee','Senior ETL Developer','12 LPA - 22 LPA','Bangalore','Performance','Architecture'),
(7,34,'employee','Data Engineer','15 LPA - 30 LPA','Hyderabad','Spark','Cloud'),
(7,34,'employee','ETL Lead','18 LPA - 35 LPA','Pune','Team Mgmt','Design'),
(7,34,'employee','Data Warehouse Engineer','14 LPA - 28 LPA','Remote','Warehousing','Modeling'),
(7,34,'employee','Pipeline Architect','20 LPA - 40 LPA','Mumbai','Orchestration','Scalability');
 --- Role 35: Database Engineer ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(7,35,'Database Engineering focuses on?','Building DB Infrastructure','Graphic Design','Writing Blogs','Customer Service','Building DB Infrastructure','Level 1 (Easy)'),
(7,35,'Replication involves?','Copying data to multiple servers','Deleting data','Compressing data','Encrypting data','Copying data to multiple servers','Level 1 (Easy)'),
(7,35,'Sharding is?','Splitting data across servers','Combining tables','Deleting rows','Sorting lists','Splitting data across servers','Level 1 (Easy)'),
(7,35,'CAP Theorem includes?','Consistency, Availability, Partition Tolerance','Cat, Apple, Pen','Cost, Area, Price','Code, App, Program','Consistency, Availability, Partition Tolerance','Level 1 (Easy)'),
(7,35,'Infrastructure as Code (IaC) uses?','Terraform/Ansible','Paint','Word','Excel','Terraform/Ansible','Level 1 (Easy)'),
(7,35,'Which language is primarily used to query databases?','SQL','HTML','CSS','JavaScript','SQL','Level 1 (Easy)'),
(7,35,'Which database object stores data in rows and columns?','Table','Index','Trigger','View','Table','Level 1 (Easy)'),
-- Medium (7)
(7,35,'Which database technique improves query performance?','Indexing','Formatting','Encryption','Replication','Indexing','Level 2 (Medium)'),
(7,35,'Which backup type saves all database data every time?','Full Backup','Incremental Backup','Differential Backup','Partial Backup','Full Backup','Level 2 (Medium)'),
(7,35,'Which database ensures atomic transactions?','ACID Database','NoSQL Database','Flat File','Graph Database','ACID Database','Level 2 (Medium)'),
(7,35,'Which tool is commonly used for database monitoring?','Prometheus','Photoshop','Excel','VLC','Prometheus','Level 2 (Medium)'),
(7,35,'Which architecture distributes database workload across nodes?','Distributed Database','Standalone Database','Desktop Database','Single Server','Distributed Database','Level 2 (Medium)'),
(7,35,'Which concept prevents duplicate records in tables?','Normalization','Replication','Caching','Partitioning','Normalization','Level 2 (Medium)'),
(7,35,'Which SQL command modifies an existing table structure?','ALTER','UPDATE','INSERT','DELETE','ALTER','Level 2 (Medium)'),
-- Hard (6)
(7,35,'Which technique partitions large tables into smaller segments?','Partitioning','Normalization','Encryption','Hashing','Partitioning','Level 3 (Hard)'),
(7,35,'Which distributed database approach ensures fault tolerance?','Replication Clusters','Single Node','Standalone Database','Flat Files','Replication Clusters','Level 3 (Hard)'),
(7,35,'Which concept balances database load across servers?','Load Balancing','Normalization','Compression','Sorting','Load Balancing','Level 3 (Hard)'),
(7,35,'Which technology automates infrastructure provisioning for databases?','Infrastructure as Code','Manual Deployment','Spreadsheet Setup','Desktop Tools','Infrastructure as Code','Level 3 (Hard)'),
(7,35,'Which system manages containers for scalable database deployments?','Kubernetes','MS Word','PowerPoint','Excel','Kubernetes','Level 3 (Hard)'),
(7,35,'Which architecture ensures high availability using multiple database nodes?','Cluster Architecture','Flat Architecture','Single Layer','Standalone Server','Cluster Architecture','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(7,35,'student','Database Engineering Fundamentals','ACID, Indexing','Udemy'),
(7,35,'student','Python and SQL','Scripting','Coursera'),
(7,35,'student','Cloud Database Basics','AWS RDS, DynamoDB','Udacity'),
(7,35,'student','Linux Systems Engineering','OS Level Tuning','edX'),
(7,35,'student','Docker for Databases','Containerization','Udemy'),
(7,35,'employee','Distributed Database Systems','Sharding, Paxos','Coursera'),
(7,35,'employee','Database Internals','Storage Engines, B-Trees','Udemy'),
(7,35,'employee','Cassandra/ScyllaDB Administration','Wide Column Stores','edX'),
(7,35,'employee','Database Reliability Engineering','SRE for DBs','OReilly'),
(7,35,'employee','Kubernetes Operators for DBs','Cloud Native DBs','Udemy');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(7,35,'student','Junior DB Engineer','5 LPA - 9 LPA','Bangalore, Pune','SQL','Linux'),
(7,35,'student','Backend Intern','4 LPA - 7 LPA','Hyderabad','API','DB Basics'),
(7,35,'student','Cloud Trainee','4 LPA - 8 LPA','Chennai','AWS','Database'),
(7,35,'student','Systems Engineer','4 LPA - 8 LPA','Gurgaon','Infra','Scripting'),
(7,35,'student','DevOps Junior','5 LPA - 9 LPA','Mumbai','CI/CD','Containers'),
(7,35,'employee','Senior Database Engineer','18 LPA - 35 LPA','Bangalore','Internals','Scaling'),
(7,35,'employee','Database Architect','25 LPA - 50 LPA','Remote','Design','Strategy'),
(7,35,'employee','Cloud Data Engineer','20 LPA - 40 LPA','Hyderabad','Automation','Migration'),
(7,35,'employee','Site Reliability Engineer (DB)','22 LPA - 45 LPA','Pune','Availability','Performance'),
(7,35,'employee','Infrastructure Engineer','18 LPA - 35 LPA','Mumbai','Terraform','Cloud');
-- DOMAIN 8: DIGITAL MARKETING (Roles 36-40)- --- Role 36: SEO Specialist ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(8,36,'SEO stands for?','Search Engine Optimization','Simple Email Option','System Error Output','Secure Entry Order','Search Engine Optimization','Level 1 (Easy)'),
(8,36,'Which tag is crucial for SEO titles?','<title>','<body>','<div>','<span>','<title>','Level 1 (Easy)'),
(8,36,'Backlinks are?','Links from other sites to yours','Links to homepage','Broken links','Menu links','Links from other sites to yours','Level 1 (Easy)'),
(8,36,'Keyword research helps find?','What users search for','Good passwords','Wifi names','Domain names','What users search for','Level 1 (Easy)'),
(8,36,'Google Analytics is used for?','Tracking traffic','Editing photos','Sending emails','Hosting sites','Tracking traffic','Level 1 (Easy)'),
(8,36,'Which search engine is most widely used globally?','Google','Bing','Yahoo','DuckDuckGo','Google','Level 1 (Easy)'),
(8,36,'Which factor improves website ranking?','Quality Content','Large Images','Pop-up Ads','Flash Animations','Quality Content','Level 1 (Easy)'),
-- Medium (7)
(8,36,'Which SEO technique improves website speed?','Image Optimization','Keyword Stuffing','Link Farming','Spam Comments','Image Optimization','Level 2 (Medium)'),
(8,36,'Which file helps control search engine crawling?','robots.txt','index.html','config.php','sitemap.xml','robots.txt','Level 2 (Medium)'),
(8,36,'Which tag provides a brief page description in search results?','Meta Description','Meta Keyword','Meta Style','Meta Script','Meta Description','Level 2 (Medium)'),
(8,36,'Which SEO strategy focuses on optimizing website content and structure?','On-Page SEO','Off-Page SEO','Technical SEO','Local SEO','On-Page SEO','Level 2 (Medium)'),
(8,36,'Which SEO metric measures how often users click a search result?','Click Through Rate','Bounce Rate','Conversion Rate','Load Time','Click Through Rate','Level 2 (Medium)'),
(8,36,'Which structured data format helps search engines understand page content?','Schema Markup','HTML Table','CSS Style','JavaScript Event','Schema Markup','Level 2 (Medium)'),
(8,36,'Which SEO technique improves visibility in local search results?','Local SEO','Global SEO','Image SEO','Video SEO','Local SEO','Level 2 (Medium)'),
-- Hard (6)
(8,36,'Which SEO update from Google penalized low-quality content?','Panda Update','Penguin Update','Hummingbird Update','BERT Update','Panda Update','Level 3 (Hard)'),
(8,36,'Which algorithm update targeted spammy backlinks?','Penguin Update','Panda Update','RankBrain','Core Update','Penguin Update','Level 3 (Hard)'),
(8,36,'Which SEO metric measures percentage of visitors leaving after viewing one page?','Bounce Rate','Click Rate','Conversion Rate','Engagement Rate','Bounce Rate','Level 3 (Hard)'),
(8,36,'Which technique improves website crawl efficiency for search engines?','XML Sitemap','Flash Animation','Large Images','Inline Styles','XML Sitemap','Level 3 (Hard)'),
(8,36,'Which SEO strategy focuses on building links from other websites?','Off-Page SEO','On-Page SEO','Technical SEO','Content SEO','Off-Page SEO','Level 3 (Hard)'),
(8,36,'Which SEO approach improves ranking by enhancing site structure and performance?','Technical SEO','Local SEO','Image SEO','Video SEO','Technical SEO','Level 3 (Hard)');INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(8,36,'student','SEO Fundamentals','On-page, Off-page','Coursera'),
(8,36,'student','Google Analytics Certification','Tracking, Reports','Google'),
(8,36,'student','Keyword Research Mastery','Tools, Strategy','Udemy'),
(8,36,'student','Technical SEO','Site Speed, Crawling','Coursera'),
(8,36,'student','Content Marketing Basics','Writing for SEO','HubSpot'),
(8,36,'employee','Advanced Technical SEO','Schema, JS SEO','Udemy'),
(8,36,'employee','SEO Strategy & Management','Audit, Planning','Coursera'),
(8,36,'employee','Local SEO Mastery','GMB, Citations','Udemy'),
(8,36,'employee','E-commerce SEO','Shopify/Magento SEO','Udemy'),
(8,36,'employee','Data Driven SEO','Python for SEO','Coursera');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(8,36,'student','Junior SEO Executive','3 LPA - 5 LPA','Mumbai, Bangalore','Keywords','Content'),
(8,36,'student','SEO Intern','2 LPA - 4 LPA','Pune','Link Building','Basics'),
(8,36,'student','Content Writer (SEO)','3 LPA - 5 LPA','Remote','Writing','Keywords'),
(8,36,'student','Digital Marketing Trainee','3 LPA - 5 LPA','Delhi','Analytics','SEO'),
(8,36,'student','Marketing Assistant','3 LPA - 6 LPA','Chennai','Research','Reports'),
(8,36,'employee','SEO Manager','8 LPA - 15 LPA','Bangalore','Strategy','Team Lead'),
(8,36,'employee','Senior SEO Specialist','6 LPA - 12 LPA','Mumbai','Technical SEO','Audits'),
(8,36,'employee','Digital Marketing Lead','10 LPA - 20 LPA','Gurgaon','Multi-channel','ROI'),
(8,36,'employee','Head of SEO','15 LPA - 30 LPA','Remote','Global Strategy','Growth'),
(8,36,'employee','SEO Analyst','5 LPA - 10 LPA','Hyderabad','Data','Reporting');
-- --- Role 37: Social Media Manager ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(8,37,'SMM stands for?','Social Media Marketing','System Media Manager','Simple Mail Mode','Secure Map Maker','Social Media Marketing','Level 1 (Easy)'),
(8,37,'Engagement Rate measures?','Interaction (Likes, Comments)','Number of posts','Internet speed','Cost of ads','Interaction (Likes, Comments)','Level 1 (Easy)'),
(8,37,'Which platform is best for B2B marketing?','LinkedIn','TikTok','Snapchat','Pinterest','LinkedIn','Level 1 (Easy)'),
(8,37,'A Content Calendar helps?','Schedule posts','Count money','Edit videos','Fix bugs','Schedule posts','Level 1 (Easy)'),
(8,37,'Influencer Marketing involves?','Partnering with popular users','Hacking accounts','Sending spam','Buying fake followers','Partnering with popular users','Level 1 (Easy)'),
(8,37,'Which platform is mainly used for photo sharing?','Instagram','LinkedIn','Reddit','Quora','Instagram','Level 1 (Easy)'),
(8,37,'Hashtags help in?','Content discovery','Reducing followers','Deleting posts','Blocking users','Content discovery','Level 1 (Easy)'),
-- Medium (7)
(8,37,'Which metric tracks how many people saw a post?','Reach','Bounce Rate','CTR','Conversion','Reach','Level 2 (Medium)'),
(8,37,'Which metric measures total times content is displayed?','Impressions','Followers','Likes','Shares','Impressions','Level 2 (Medium)'),
(8,37,'Which tool helps schedule social media posts?','Hootsuite','Photoshop','Excel','VLC','Hootsuite','Level 2 (Medium)'),
(8,37,'Which strategy focuses on creating valuable posts to attract users?','Content Marketing','Email Marketing','Affiliate Marketing','Cold Calling','Content Marketing','Level 2 (Medium)'),
(8,37,'Which metric measures percentage of clicks on a link?','Click Through Rate','Bounce Rate','Reach','Traffic','Click Through Rate','Level 2 (Medium)'),
(8,37,'Which platform is known for short-form viral videos?','TikTok','LinkedIn','Pinterest','Reddit','TikTok','Level 2 (Medium)'),
(8,37,'Which marketing method uses paid social media ads?','Social Media Advertising','Organic Marketing','SEO','Email Campaign','Social Media Advertising','Level 2 (Medium)'),
-- Hard (6)
(8,37,'Which metric measures how many users completed a desired action?','Conversion Rate','Engagement Rate','Reach','Impressions','Conversion Rate','Level 3 (Hard)'),
(8,37,'Which analysis studies competitors social media performance?','Competitive Analysis','Data Mining','Bug Tracking','Traffic Routing','Competitive Analysis','Level 3 (Hard)'),
(8,37,'Which strategy uses storytelling to build brand identity?','Brand Storytelling','Cold Marketing','Direct Selling','Email Spam','Brand Storytelling','Level 3 (Hard)'),
(8,37,'Which tool provides insights about page performance on Facebook?','Facebook Insights','Google Docs','PowerPoint','Notepad','Facebook Insights','Level 3 (Hard)'),
(8,37,'Which campaign focuses on increasing brand visibility online?','Brand Awareness Campaign','Technical SEO','Link Building','Code Optimization','Brand Awareness Campaign','Level 3 (Hard)'),
(8,37,'Which metric measures the cost spent for each ad click?','Cost Per Click','Cost Per Post','Cost Per User','Cost Per View','Cost Per Click','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(8,37,'student','Social Media Marketing Specialization','Strategy, Content','Coursera'),
(8,37,'student','Instagram Marketing','Growth, Reels','Udemy'),
(8,37,'student','LinkedIn Marketing','B2B, Networking','LinkedIn Learning'),
(8,37,'student','Canva for Design','Graphics','Canva'),
(8,37,'student','Copywriting Basics','Captions, Ad Copy','Udemy'),
(8,37,'employee','Advanced Social Strategy','Crisis Mgmt, Branding','Coursera'),
(8,37,'employee','Paid Social Media Ads','Meta Ads, LinkedIn Ads','Udemy'),
(8,37,'employee','Social Media Analytics','ROI, Metrics','Coursera'),
(8,37,'employee','Community Management','Engagement, Growth','Udemy'),
(8,37,'employee','Video Marketing Strategy','Short-form Video','HubSpot');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(8,37,'student','Junior Social Media Exec','3 LPA - 5 LPA','Mumbai, Delhi','Content','Posting'),
(8,37,'student','Social Media Intern','2 LPA - 4 LPA','Bangalore','Graphics','Captions'),
(8,37,'student','Community Manager','3 LPA - 6 LPA','Remote','Engagement','Support'),
(8,37,'student','Creative Associate','3 LPA - 5 LPA','Pune','Canva','Ideas'),
(8,37,'student','Marketing Trainee','3 LPA - 5 LPA','Chennai','Basics','Research'),
(8,37,'employee','Social Media Manager','6 LPA - 12 LPA','Mumbai','Strategy','Ads'),
(8,37,'employee','Senior Content Manager','8 LPA - 15 LPA','Bangalore','Storytelling','Team Lead'),
(8,37,'employee','Brand Manager','10 LPA - 20 LPA','Gurgaon','Branding','PR'),
(8,37,'employee','Head of Social','15 LPA - 25 LPA','Remote','Growth','Viral'),
(8,37,'employee','Digital Strategist','8 LPA - 16 LPA','Hyderabad','Multi-channel','Analytics');
- --- Role 38: Content Strategist ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(8,38,'Content Strategy focuses on?','Planning & Managing Content','Fixing Computers','Writing Code','Selling Hardware','Planning & Managing Content','Level 1 (Easy)'),
(8,38,'Target Audience is?','People intended to see content','Everyone on earth','Robots','Aliens','People intended to see content','Level 1 (Easy)'),
(8,38,'CMS stands for?','Content Management System','Computer Mouse System','Cool Music Song','Car Motor Service','Content Management System','Level 1 (Easy)'),
(8,38,'Evergreen Content is?','Relevant for a long time','About trees','Deleted quickly','News only','Relevant for a long time','Level 1 (Easy)'),
(8,38,'User Persona helps?','Understand the customer','Design logos','Speed up internet','Secure websites','Understand the customer','Level 1 (Easy)'),
(8,38,'Blog posts are mainly used for?','Sharing information','Fixing software','Running servers','Designing hardware','Sharing information','Level 1 (Easy)'),
(8,38,'Which format is popular for storytelling content?','Blog Article','Spreadsheet','Database Table','Binary Code','Blog Article','Level 1 (Easy)'),
-- Medium (7)
(8,38,'Which metric measures how long users stay on content?','Average Time on Page','Bounce Rate','Page Speed','Server Load','Average Time on Page','Level 2 (Medium)'),
(8,38,'Which content type explains complex topics visually?','Infographics','Emails','Tables','Logs','Infographics','Level 2 (Medium)'),
(8,38,'Which strategy reuses old content in new formats?','Content Repurposing','Content Deletion','Content Blocking','Content Compression','Content Repurposing','Level 2 (Medium)'),
(8,38,'Which platform is widely used for publishing blogs?','WordPress','Excel','Photoshop','PowerPoint','WordPress','Level 2 (Medium)'),
(8,38,'Which marketing method attracts users through valuable content?','Inbound Marketing','Cold Calling','Door Marketing','Direct Selling','Inbound Marketing','Level 2 (Medium)'),
(8,38,'Which metric tracks how many users share your content?','Social Shares','Bounce Rate','Server Logs','Session Time','Social Shares','Level 2 (Medium)'),
(8,38,'Which content type is mainly used for tutorials?','How-To Guides','Error Logs','Configuration Files','Database Queries','How-To Guides','Level 2 (Medium)'),
-- Hard (6)
(8,38,'Which framework helps plan content for awareness, consideration, and decision stages?','Content Funnel','Data Pipeline','Network Model','Process Loop','Content Funnel','Level 3 (Hard)'),
(8,38,'Which technique optimizes content for search engine visibility?','SEO Content Optimization','Code Compilation','Database Tuning','Server Migration','SEO Content Optimization','Level 3 (Hard)'),
(8,38,'Which metric measures percentage of visitors leaving after viewing one page?','Bounce Rate','Click Rate','Conversion Rate','Traffic Rate','Bounce Rate','Level 3 (Hard)'),
(8,38,'Which analysis studies how content performs across channels?','Content Performance Analysis','Bug Analysis','Network Analysis','Server Analysis','Content Performance Analysis','Level 3 (Hard)'),
(8,38,'Which strategy builds trust through consistent brand messaging?','Brand Voice Strategy','Ad Blocking','Traffic Control','Server Scaling','Brand Voice Strategy','Level 3 (Hard)'),
(8,38,'Which marketing approach uses storytelling to engage audiences emotionally?','Narrative Marketing','Cold Calling','Direct Sales','Banner Ads','Narrative Marketing','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(8,38,'student','Content Strategy for Professionals','Planning, Audits','Coursera'),
(8,38,'student','HubSpot Content Marketing','Inbound Methodology','HubSpot'),
(8,38,'student','Writing for the Web','UX Writing','Udemy'),
(8,38,'student','Storytelling for Business','Narrative Structure','Udemy'),
(8,38,'student','Wordpress for Beginners','CMS Basics','Udemy'),
(8,38,'employee','Advanced Content Strategy','ROI, Funnels','Coursera'),
(8,38,'employee','UX Writing & Microcopy','User Experience','Udemy'),
(8,38,'employee','Brand Storytelling','Emotional Connection','Coursera'),
(8,38,'employee','SEO for Content Managers','Semantic Search','Udemy'),
(8,38,'employee','Content Operations','Workflows, Team Mgmt','LinkedIn Learning');

INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(8,38,'student','Junior Content Writer','3 LPA - 5 LPA','Bangalore, Mumbai','Writing','Research'),
(8,38,'student','Content Intern','2 LPA - 4 LPA','Remote','Blogs','Social'),
(8,38,'student','Copywriter (Junior)','3 LPA - 6 LPA','Delhi','Ad Copy','Creativity'),
(8,38,'student','Marketing Associate','3 LPA - 5 LPA','Pune','Coordination','Editing'),
(8,38,'student','Blogger','2 LPA - 5 LPA','Freelance','Wordpress','SEO'),
(8,38,'employee','Content Strategist','8 LPA - 15 LPA','Bangalore','Strategy','Planning'),
(8,38,'employee','Managing Editor','10 LPA - 18 LPA','Mumbai','Editorial','Team Lead'),
(8,38,'employee','Content Marketing Manager','12 LPA - 22 LPA','Gurgaon','Leads','Campaigns'),
(8,38,'employee','Head of Content','18 LPA - 30 LPA','Remote','Vision','Brand'),
(8,38,'employee','UX Writer','10 LPA - 20 LPA','Hyderabad','Product','Design');
-- --- Role 39: PPC Analyst ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(8,39,'PPC stands for?','Pay Per Click','Personal PC','Pay Phone Call','Public Post Code','Pay Per Click','Level 1 (Easy)'),
(8,39,'Google Ads was formerly?','Google AdWords','Google Plus','Google Search','Google Maps','Google AdWords','Level 1 (Easy)'),
(8,39,'CPC means?','Cost Per Click','Computer PC','Car Park Cost','Cool Pic','Cost Per Click','Level 1 (Easy)'),
(8,39,'A Landing Page is?','Page user arrives on after click','Airport page','Error page','Login page','Page user arrives on after click','Level 1 (Easy)'),
(8,39,'Retargeting shows ads to?','People who visited before','New people only','Bots','No one','People who visited before','Level 1 (Easy)'),
(8,39,'Impressions mean?','Number of times ad is shown','Clicks received','Sales made','Revenue earned','Number of times ad is shown','Level 1 (Easy)'),
(8,39,'CTR stands for?','Click Through Rate','Customer Tracking Report','Click Time Ratio','Conversion Tracking Rate','Click Through Rate','Level 1 (Easy)'),
-- Medium (7)
(8,39,'Which metric measures ad effectiveness?','CTR','Bounce Rate','Page Views','Session Time','CTR','Level 2 (Medium)'),
(8,39,'Which bidding strategy maximizes clicks?','Maximize Clicks','Manual CPC','Target CPA','ROAS','Maximize Clicks','Level 2 (Medium)'),
(8,39,'Which tool is used for keyword research?','Google Keyword Planner','Photoshop','Excel','VS Code','Google Keyword Planner','Level 2 (Medium)'),
(8,39,'Which metric shows cost per conversion?','CPA','CTR','CPC','CPM','CPA','Level 2 (Medium)'),
(8,39,'Which ad type appears on search results?','Search Ads','Display Ads','Video Ads','App Ads','Search Ads','Level 2 (Medium)'),
(8,39,'Which factor affects Ad Rank?','Quality Score','Font Size','Image Size','Color Theme','Quality Score','Level 2 (Medium)'),
(8,39,'Which targeting focuses on user interests?','Audience Targeting','Keyword Targeting','Location Targeting','Device Targeting','Audience Targeting','Level 2 (Medium)'),
-- Hard (6)
(8,39,'Which metric measures revenue per ad spend?','ROAS','CTR','CPA','CPC','ROAS','Level 3 (Hard)'),
(8,39,'Which bidding focuses on conversions?','Target CPA','Maximize Clicks','Manual CPC','CPM','Target CPA','Level 3 (Hard)'),
(8,39,'Which match type shows ads for similar variations?','Broad Match','Exact Match','Phrase Match','Negative Match','Broad Match','Level 3 (Hard)'),
(8,39,'Which score impacts ad position and cost?','Quality Score','SEO Score','Spam Score','Page Score','Quality Score','Level 3 (Hard)'),
(8,39,'Which strategy reduces wasted ad spend?','Negative Keywords','More Keywords','Higher Bids','More Ads','Negative Keywords','Level 3 (Hard)'),
(8,39,'Which metric tracks user actions after clicking ads?','Conversion Rate','Bounce Rate','Impressions','Sessions','Conversion Rate','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(8,39,'student','Google Ads Search Certification','Search Campaigns','Google'),
(8,39,'student','PPC Fundamentals','Bidding, Keywords','Udemy'),
(8,39,'student','Facebook Ads & Instagram Ads','Social Ads','Udemy'),
(8,39,'student','Google Analytics for PPC','Tracking ROI','Coursera'),
(8,39,'student','Excel for Marketers','Data Analysis','Udemy'),
(8,39,'employee','Advanced Google Ads','Scripts, Automation','Udemy'),
(8,39,'employee','Programmatic Advertising','RTB, DSP','Coursera'),
(8,39,'employee','Conversion Rate Optimization (CRO)','Landing Pages','Udemy'),
(8,39,'employee','Performance Marketing Strategy','Funnel Optimization','CXL'),
(8,39,'employee','Data Analysis/SQL for Marketing','Big Data Ads','Coursera');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(8,39,'student','Junior PPC Executive','3 LPA - 6 LPA','Gurgaon, Mumbai','Google Ads','Keywords'),
(8,39,'student','Ad Operations Intern','2 LPA - 4 LPA','Bangalore','Trafficking','Basics'),
(8,39,'student','Digital Marketing Associate','3 LPA - 5 LPA','Pune','Ads','Social'),
(8,39,'student','Performance Marketing Trainee','4 LPA - 6 LPA','Remote','Data','Excel'),
(8,39,'student','SEM Analyst','3 LPA - 6 LPA','Hyderabad','Search','Reporting'),
(8,39,'employee','Senior PPC Analyst','8 LPA - 15 LPA','Bangalore','Strategy','Optimization'),
(8,39,'employee','Performance Marketing Manager','12 LPA - 25 LPA','Mumbai','Budget Mgmt','ROI'),
(8,39,'employee','Paid Media Specialist','10 LPA - 20 LPA','Gurgaon','Multi-channel','Analytics'),
(8,39,'employee','Head of User Acquisition','20 LPA - 40 LPA','Remote','Growth','Scale'),
(8,39,'employee','CRO Specialist','8 LPA - 16 LPA','Pune','Testing','UX');
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(8,40,'A Digital Marketing Manager oversees?','Online Marketing Strategy','Offline Sales','Office Cleaning','HR Hiring','Online Marketing Strategy','Level 1 (Easy)'),
(8,40,'ROI stands for?','Return on Investment','Rate of Internet','Run on Ice','Read Only Image','Return on Investment','Level 1 (Easy)'),
(8,40,'KPI stands for?','Key Performance Indicator','Key Person In','Keep Playing It','Keyboard Input','Key Performance Indicator','Level 1 (Easy)'),
(8,40,'B2B means?','Business to Business','Back to Back','Business to Buyer','Big to Big','Business to Business','Level 1 (Easy)'),
(8,40,'A/B Testing compares?','Two versions of a page/ad','Two computers','Two employees','Two offices','Two versions of a page/ad','Level 1 (Easy)'),
(8,40,'Which platform is used for professional networking?','LinkedIn','Instagram','Snapchat','WhatsApp','LinkedIn','Level 1 (Easy)'),
(8,40,'Email marketing is used for?','Direct communication with customers','Fixing servers','Coding websites','Designing hardware','Direct communication with customers','Level 1 (Easy)'),
-- Medium (7)
(8,40,'Which metric measures campaign success?','Conversion Rate','Page Size','Font Style','Image Color','Conversion Rate','Level 2 (Medium)'),
(8,40,'Which strategy focuses on organic growth?','SEO','PPC','Email Ads','Banner Ads','SEO','Level 2 (Medium)'),
(8,40,'Which tool tracks website traffic?','Google Analytics','MS Word','Photoshop','Notepad','Google Analytics','Level 2 (Medium)'),
(8,40,'Which channel is best for video marketing?','YouTube','Excel','Word','PDF','YouTube','Level 2 (Medium)'),
(8,40,'Which metric measures user engagement?','Bounce Rate','Server Load','Disk Space','CPU Usage','Bounce Rate','Level 2 (Medium)'),
(8,40,'Which strategy targets specific audience segments?','Audience Segmentation','Mass Marketing','Cold Calling','Door Sales','Audience Segmentation','Level 2 (Medium)'),
(8,40,'Which model tracks customer journey stages?','Marketing Funnel','Waterfall Model','Spiral Model','Agile Model','Marketing Funnel','Level 2 (Medium)'),
-- Hard (6)
(8,40,'Which metric measures customer acquisition cost?','CAC','CTR','CPC','CPM','CAC','Level 3 (Hard)'),
(8,40,'Which strategy improves long-term brand trust?','Content Marketing','Spam Emails','Pop-up Ads','Cold Calls','Content Marketing','Level 3 (Hard)'),
(8,40,'Which analysis evaluates campaign performance across channels?','Omnichannel Analytics','Bug Tracking','Server Logs','Code Review','Omnichannel Analytics','Level 3 (Hard)'),
(8,40,'Which technique increases conversion rates using personalization?','Dynamic Content','Static Pages','Random Ads','Generic Emails','Dynamic Content','Level 3 (Hard)'),
(8,40,'Which model predicts customer lifetime value?','CLV Model','ROI Model','SEO Model','PPC Model','CLV Model','Level 3 (Hard)'),
(8,40,'Which approach aligns marketing with business goals?','Integrated Marketing Strategy','Random Marketing','Offline Ads Only','Trial Marketing','Integrated Marketing Strategy','Level 3 (Hard)'); 
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(8,40,'student','Digital Marketing Specialization','Strategy, SEO, Social','Coursera'),
(8,40,'student','Complete Digital Marketing Bootcamp','All-in-one','Udemy'),
(8,40,'student','Marketing Analytics','Data, Metrics','Coursera'),
(8,40,'student','Email Marketing Mastery','Mailchimp, Automation','Udemy'),
(8,40,'student','Brand Management','Branding','edX'),
(8,40,'employee','Digital Marketing Leadership','Strategy, Teams','Coursera'),
(8,40,'employee','Growth Hacking','Rapid Experimentation','Udemy'),
(8,40,'employee','Marketing Automation','HubSpot, Marketo','Udemy'),
(8,40,'employee','Omnichannel Strategy','Customer Journey','CXL'),
(8,40,'employee','Budgeting and Finance for Marketers','P&L, ROI','Coursera');

INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(8,40,'student','Digital Marketing Executive','4 LPA - 7 LPA','Mumbai, Bangalore','SEO/Social','Execution'),
(8,40,'student','Marketing Coordinator','3 LPA - 6 LPA','Pune','Organizing','Events'),
(8,40,'student','Management Trainee (Marketing)','5 LPA - 8 LPA','Gurgaon','Strategy','Basics'),
(8,40,'student','Account Executive','4 LPA - 7 LPA','Chennai','Client Service','Comm'),
(8,40,'student','Growth Intern','3 LPA - 5 LPA','Hyderabad','Hacking','Data'),
(8,40,'employee','Digital Marketing Manager','10 LPA - 20 LPA','Bangalore','Strategy','Team Lead'),
(8,40,'employee','Marketing Director','25 LPA - 50 LPA','Mumbai','Vision','Leadership'),
(8,40,'employee','Growth Manager','15 LPA - 30 LPA','Remote','User Acquisition','Product'),
(8,40,'employee','Brand Manager','12 LPA - 25 LPA','Gurgaon','Brand','Story'),
(8,40,'employee','CMO (Chief Marketing Officer)','40 LPA - 1 Cr','Bangalore','Executive','Global');
-- DOMAIN 9: NETWORKING (Roles 41-45)-- --- Role 41: Network Engineer ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(9,41,'Which device connects different networks?','Router','Hub','Switch','Repeater','Router','Level 1 (Easy)'),
(9,41,'OSI Model has how many layers?','7','5','4','10','7','Level 1 (Easy)'),
(9,41,'IP Address identifies?','Device on a network','User name','Physical location','MAC address','Device on a network','Level 1 (Easy)'),
(9,41,'Which cable is common for LAN?','Ethernet (RJ45)','HDMI','USB','VGA','Ethernet (RJ45)','Level 1 (Easy)'),
(9,41,'Ping command is used for?','Checking connectivity','Playing games','Sending files','Deleting data','Checking connectivity','Level 1 (Easy)'),
(9,41,'Which device forwards data within a LAN?','Switch','Router','Firewall','Modem','Switch','Level 1 (Easy)'),
(9,41,'MAC Address is?','Hardware address','IP address','Website URL','Port number','Hardware address','Level 1 (Easy)'),
-- Medium (7)
(9,41,'Which protocol is used to assign IP addresses automatically?','DHCP','HTTP','FTP','SMTP','DHCP','Level 2 (Medium)'),
(9,41,'Which layer handles routing in OSI model?','Network Layer','Transport Layer','Application Layer','Data Link Layer','Network Layer','Level 2 (Medium)'),
(9,41,'Which protocol is used for secure web browsing?','HTTPS','HTTP','FTP','Telnet','HTTPS','Level 2 (Medium)'),
(9,41,'Which device protects a network from unauthorized access?','Firewall','Switch','Hub','Repeater','Firewall','Level 2 (Medium)'),
(9,41,'Which protocol transfers files?','FTP','SMTP','DNS','HTTP','FTP','Level 2 (Medium)'),
(9,41,'DNS translates domain names into?','IP Addresses','MAC Addresses','URLs','Ports','IP Addresses','Level 2 (Medium)'),
(9,41,'Subnetting is used to?','Divide networks','Increase speed','Delete data','Encrypt data','Divide networks','Level 2 (Medium)'),
-- Hard (6)
(9,41,'Which protocol ensures reliable data transmission?','TCP','UDP','IP','ICMP','TCP','Level 3 (Hard)'),
(9,41,'Which port does HTTP use by default?','80','21','25','443','80','Level 3 (Hard)'),
(9,41,'Which protocol is used for network diagnostics?','ICMP','HTTP','FTP','SMTP','ICMP','Level 3 (Hard)'),
(9,41,'Which technique divides IP networks into smaller segments?','Subnetting','Routing','Switching','Bridging','Subnetting','Level 3 (Hard)'),
(9,41,'Which model is more practical than OSI in real networking?','TCP/IP Model','Waterfall Model','Agile Model','Spiral Model','TCP/IP Model','Level 3 (Hard)'),
(9,41,'Which command displays routing table?','netstat -r','ping','ipconfig','tracert','netstat -r','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(9,41,'student','Cisco CCNA (200-301)','Networking Basics, Routing','Udemy'),
(9,41,'student','Computer Networking Complete Course','OSI, TCP/IP','YouTube'),
(9,41,'student','Introduction to Networks','Protocols','Coursera'),
(9,41,'student','Wireshark Packet Analysis','Troubleshooting','Udemy'),
(9,41,'student','Python for Network Engineers','Automation','Udemy'),
(9,41,'employee','CCNP Enterprise','Advanced Routing','Cisco'),
(9,41,'employee','Network Automation with Ansible','Automation','Udemy'),
(9,41,'employee','SD-WAN Fundamentals','Software Defined WAN','Coursera'),
(9,41,'employee','Network Design & Architecture','Enterprise Design','Udemy'),
(9,41,'employee','BGP Zero to Hero','Routing Protocol','Udemy');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(9,41,'student','Junior Network Engineer','3 LPA - 6 LPA','Bangalore, Chennai','CCNA','Troubleshooting'),
(9,41,'student','Network Support Engineer','3 LPA - 5 LPA','Pune','L1 Support','Hardware'),
(9,41,'student','Desktop Support Engineer','2 LPA - 4 LPA','Mumbai','Windows','LAN'),
(9,41,'student','NOC Trainee','3 LPA - 5 LPA','Hyderabad','Monitoring','Alerts'),
(9,41,'student','IT Technician','2 LPA - 4 LPA','Delhi','Cabling','Setup'),
(9,41,'employee','Senior Network Engineer','8 LPA - 16 LPA','Bangalore','Routing','Architecture'),
(9,41,'employee','Network Architect','15 LPA - 30 LPA','Gurgaon','Design','Strategy'),
(9,41,'employee','Network Automation Eng','12 LPA - 22 LPA','Remote','Python','Ansible'),
(9,41,'employee','Principal Network Eng','20 LPA - 40 LPA','Mumbai','Data Center','Cloud Net'),
(9,41,'employee','Technical Lead (Network)','14 LPA - 25 LPA','Pune','Leadership','Complex Issues');
- --- Role 42: Network Administrator ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(9,42,'Who manages and maintains network systems?','Network Administrator','Software Developer','Designer','Tester','Network Administrator','Level 1 (Easy)'),
(9,42,'Which tool checks IP configuration?','ipconfig','ping','tracert','netstat','ipconfig','Level 1 (Easy)'),
(9,42,'Which device provides internet access?','Router','Switch','Hub','Repeater','Router','Level 1 (Easy)'),
(9,42,'Which OS is commonly used for servers?','Linux','Windows Paint','Notepad','Calculator','Linux','Level 1 (Easy)'),
(9,42,'What does LAN stand for?','Local Area Network','Large Area Network','Long Area Network','Light Area Network','Local Area Network','Level 1 (Easy)'),
(9,42,'Which protocol is used for emails?','SMTP','FTP','HTTP','DNS','SMTP','Level 1 (Easy)'),
(9,42,'Firewall is used for?','Network security','Speed increase','Storage','Printing','Network security','Level 1 (Easy)'),
-- Medium (7)
(9,42,'Which command tests network path?','tracert','ping','ipconfig','netstat','tracert','Level 2 (Medium)'),
(9,42,'Which service resolves domain names?','DNS','DHCP','FTP','SMTP','DNS','Level 2 (Medium)'),
(9,42,'Which protocol assigns IP dynamically?','DHCP','DNS','HTTP','FTP','DHCP','Level 2 (Medium)'),
(9,42,'Which tool monitors network traffic?','Wireshark','Excel','Paint','Word','Wireshark','Level 2 (Medium)'),
(9,42,'Which backup ensures data safety?','Regular Backup','No Backup','Temporary Files','Logs Only','Regular Backup','Level 2 (Medium)'),
(9,42,'Which access control method uses usernames/passwords?','Authentication','Encryption','Compression','Routing','Authentication','Level 2 (Medium)'),
(9,42,'Which protocol is used for remote login?','SSH','HTTP','FTP','DNS','SSH','Level 2 (Medium)'),
-- Hard (6)
(9,42,'Which method improves network availability?','Redundancy','Deletion','Compression','Limiting Users','Redundancy','Level 3 (Hard)'),
(9,42,'Which tool shows active network connections?','netstat','ping','ipconfig','tracert','netstat','Level 3 (Hard)'),
(9,42,'Which concept isolates network traffic?','VLAN','LAN','WAN','PAN','VLAN','Level 3 (Hard)'),
(9,42,'Which protocol secures file transfer?','SFTP','FTP','HTTP','SMTP','SFTP','Level 3 (Hard)'),
(9,42,'Which system logs network events?','Syslog','DNS','FTP','SMTP','Syslog','Level 3 (Hard)'),
(9,42,'Which strategy prevents unauthorized access?','Access Control Policies','Open Access','No Firewall','Shared Passwords','Access Control Policies','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(9,42,'student','CompTIA Network+','Networking Foundations','Udemy'),
(9,42,'student','Windows Server Administration','AD, DHCP, DNS','Udemy'),
(9,42,'student','Linux System Administration','Networking in Linux','Coursera'),
(9,42,'student','Network Troubleshooting','Diagnostics','Udemy'),
(9,42,'student','Virtualization Basics','VMware, Hyper-V','Udemy'),
(9,42,'employee','Advanced Windows Server','Hybrid Cloud','Microsoft'),
(9,42,'employee','Red Hat Certified Engineer (RHCE)','Linux Automation','Red Hat'),
(9,42,'employee','VMware vSphere Management','Virtualization','Udemy'),
(9,42,'employee','Network Monitoring Tools','SolarWinds, Nagios','Coursera'),
(9,42,'employee','ITIL Foundation','Service Management','Axelos');

INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(9,42,'student','Junior Network Admin','3 LPA - 6 LPA','Pune, Mumbai','Windows Server','LAN'),
(9,42,'student','System Administrator','4 LPA - 7 LPA','Bangalore','Linux/Windows','Maintenance'),
(9,42,'student','IT Support Specialist','3 LPA - 5 LPA','Chennai','Helpdesk','Hardware'),
(9,42,'student','Network Associate','3 LPA - 6 LPA','Hyderabad','Config','Monitoring'),
(9,42,'student','Technical Support','3 LPA - 5 LPA','Gurgaon','Troubleshooting','OS'),
(9,42,'employee','Senior Network Admin','8 LPA - 15 LPA','Bangalore','Infrastructure','Security'),
(9,42,'employee','IT Infrastructure Manager','15 LPA - 25 LPA','Mumbai','Operations','Team Lead'),
(9,42,'employee','Systems Engineer','10 LPA - 18 LPA','Pune','Virtualization','Storage'),
(9,42,'employee','Network Operations Lead','12 LPA - 22 LPA','Hyderabad','Uptime','Process'),
(9,42,'employee','Cloud Network Admin','12 LPA - 20 LPA','Remote','AWS/Azure','Connectivity');
-- --- Role 43: Network Security Engineer ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(9,43,'A Firewall protects against?','Unauthorized Access','Power Failure','Virus in file','Broken Screen','Unauthorized Access','Level 1 (Easy)'),
(9,43,'VPN uses which technology?','Tunneling','Broadcasting','Printing','Zipping','Tunneling','Level 1 (Easy)'),
(9,43,'IDS stands for?','Intrusion Detection System','Internet Data Server','Internal Disk Space','Image Display Screen','Intrusion Detection System','Level 1 (Easy)'),
(9,43,'Which is a secure protocol?','SSH','Telnet','HTTP','FTP','SSH','Level 1 (Easy)'),
(9,43,'DMZ in networking means?','Demilitarized Zone','Data Management Zone','Direct Media Zone','Disk Mount Zone','Demilitarized Zone','Level 1 (Easy)'),
(9,43,'Antivirus software is used for?','Detecting malware','Speeding up internet','Designing UI','Managing files','Detecting malware','Level 1 (Easy)'),
(9,43,'Which attack floods a network?','DDoS','Phishing','Spoofing','Sniffing','DDoS','Level 1 (Easy)'),
-- Medium (7)
(9,43,'Which technique hides data in unreadable form?','Encryption','Compression','Routing','Switching','Encryption','Level 2 (Medium)'),
(9,43,'Which protocol secures web communication?','HTTPS','HTTP','FTP','Telnet','HTTPS','Level 2 (Medium)'),
(9,43,'Phishing attacks aim to?','Steal sensitive data','Improve security','Fix bugs','Encrypt files','Steal sensitive data','Level 2 (Medium)'),
(9,43,'Which tool scans vulnerabilities?','Nmap','Excel','Word','Paint','Nmap','Level 2 (Medium)'),
(9,43,'Which concept verifies user identity?','Authentication','Authorization','Accounting','Auditing','Authentication','Level 2 (Medium)'),
(9,43,'Which method controls access rights?','Authorization','Encryption','Routing','Compression','Authorization','Level 2 (Medium)'),
(9,43,'Which system prevents intrusions actively?','IPS','IDS','Firewall','Router','IPS','Level 2 (Medium)'),
-- Hard (6)
(9,43,'Which encryption uses two keys?','Asymmetric Encryption','Symmetric Encryption','Hashing','Encoding','Asymmetric Encryption','Level 3 (Hard)'),
(9,43,'Which protocol secures remote access over network?','SSH','Telnet','FTP','HTTP','SSH','Level 3 (Hard)'),
(9,43,'Which attack intercepts communication secretly?','Man-in-the-Middle','DDoS','Phishing','Brute Force','Man-in-the-Middle','Level 3 (Hard)'),
(9,43,'Which hashing algorithm is more secure?','SHA-256','MD5','SHA-1','CRC','SHA-256','Level 3 (Hard)'),
(9,43,'Which principle gives minimum access required?','Least Privilege','Full Access','Open Access','Shared Access','Least Privilege','Level 3 (Hard)'),
(9,43,'Which framework manages security risks?','Risk Management Framework','Waterfall Model','Agile Model','Spiral Model','Risk Management Framework','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(9,43,'student','Network Security Fundamentals','Firewalls, VPN','Coursera'),
(9,43,'student','Cisco Security (CCNA Security)','Cisco Security','Udemy'),
(9,43,'student','Palo Alto Firewalls','Firewall Config','Udemy'),
(9,43,'student','Fortinet NSE 4','Fortigate','Udemy'),
(9,43,'student','Ethical Hacking Basics','Vulnerabilities','Udemy'),
(9,43,'employee','CCNP Security','Advanced Cisco Sec','Cisco'),
(9,43,'employee','Check Point Security Admin','Check Point','Udemy'),
(9,43,'employee','Advanced VPN Technologies','IPSec, SSL','Coursera'),
(9,43,'employee','Zero Trust Networking','Security Model','Forrester'),
(9,43,'employee','Cloud Network Security','AWS/Azure NetSec','Udacity');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(9,43,'student','Junior Network Security Eng','4 LPA - 7 LPA','Bangalore, Pune','Firewalls','CCNA'),
(9,43,'student','Security Analyst (Network)','4 LPA - 6 LPA','Hyderabad','Logs','Monitoring'),
(9,43,'student','NOC Security','3 LPA - 6 LPA','Chennai','Alerts','Basics'),
(9,43,'student','IT Security Associate','4 LPA - 7 LPA','Mumbai','Antivirus','Access'),
(9,43,'student','Network Trainee','3 LPA - 5 LPA','Gurgaon','Routing','Security'),
(9,43,'employee','Senior Network Security Eng','12 LPA - 25 LPA','Bangalore','Architecture','Policy'),
(9,43,'employee','Firewall Specialist','10 LPA - 20 LPA','Pune','Palo Alto/Fortinet','Config'),
(9,43,'employee','Network Security Architect','20 LPA - 40 LPA','Remote','Design','Strategy'),
(9,43,'employee','Security Operations Lead','15 LPA - 30 LPA','Hyderabad','SOC','Response'),
(9,43,'employee','Implementation Engineer','10 LPA - 18 LPA','Mumbai','Deployment','Troubleshooting');
- --- Role 44: NOC Engineer ---

INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(9,44,'NOC stands for?','Network Operations Center','Night Operations Club','New Office Computer','Network On Chip','Network Operations Center','Level 1 (Easy)'),
(9,44,'NOC Engineers mainly do?','Monitoring & Incident Handling','Designing Logos','Sales Calls','Coding Apps','Monitoring & Incident Handling','Level 1 (Easy)'),
(9,44,'Which tool is for monitoring?','Nagios/SolarWinds','Word','Excel','Paint','Nagios/SolarWinds','Level 1 (Easy)'),
(9,44,'Ticket usually refers to?','Issue Report','Movie Pass','Flight Ticket','Parking Fine','Issue Report','Level 1 (Easy)'),
(9,44,'Escalation means?','Passing issue to higher tier','Ignoring issue','Fixing immediately','Deleting ticket','Passing issue to higher tier','Level 1 (Easy)'),
(9,44,'Which command checks connectivity?','ping','format','delete','copy','ping','Level 1 (Easy)'),
(9,44,'Which device connects users to network?','Switch','Printer','Scanner','Monitor','Switch','Level 1 (Easy)'),
-- Medium (7)
(9,44,'Which tool tracks tickets?','ServiceNow','Photoshop','VS Code','Paint','ServiceNow','Level 2 (Medium)'),
(9,44,'Which protocol is used for remote login?','SSH','HTTP','FTP','DNS','SSH','Level 2 (Medium)'),
(9,44,'Which metric shows network uptime?','Availability','Latency','Bandwidth','Throughput','Availability','Level 2 (Medium)'),
(9,44,'Which issue causes slow network?','High Latency','Low RAM','High Brightness','Disk Cleanup','High Latency','Level 2 (Medium)'),
(9,44,'Which command traces route to a host?','tracert','ping','ipconfig','netstat','tracert','Level 2 (Medium)'),
(9,44,'Which process logs incidents?','Incident Management','Data Entry','File Storage','Printing','Incident Management','Level 2 (Medium)'),
(9,44,'Which system monitors server health?','Monitoring System','Text Editor','Compiler','Browser','Monitoring System','Level 2 (Medium)'),
-- Hard (6)
(9,44,'Which metric measures delay in network?','Latency','Throughput','Bandwidth','Uptime','Latency','Level 3 (Hard)'),
(9,44,'Which practice reduces downtime?','Proactive Monitoring','Ignoring Alerts','Manual Work','Delayed Response','Proactive Monitoring','Level 3 (Hard)'),
(9,44,'Which tool analyzes network packets?','Wireshark','Excel','Word','Paint','Wireshark','Level 3 (Hard)'),
(9,44,'Which level handles complex issues?','L2/L3 Support','L1 Support','Users','Interns','L2/L3 Support','Level 3 (Hard)'),
(9,44,'Which alert indicates system failure?','Critical Alert','Info Alert','Debug Alert','Log Alert','Critical Alert','Level 3 (Hard)'),
(9,44,'Which concept ensures continuous service?','High Availability','Low Cost','Fast CPU','Large Storage','High Availability','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(9,44,'student','IT Support Fundamentals','Troubleshooting','Coursera'),
(9,44,'student','Network Monitoring Basics','SNMP, Tools','Udemy'),
(9,44,'student','Linux Command Line','Basic Commands','Codecademy'),
(9,44,'student','Service Desk Analyst','Ticketing, ITIL','Udemy'),
(9,44,'student','CCNA Basics','Networking','Cisco'),
(9,44,'employee','Advanced Network Troubleshooting','Deep Dive','Udemy'),
(9,44,'employee','Splunk for NOC','Log Analysis','Coursera'),
(9,44,'employee','ITIL 4 Foundation','Service Management','Axelos'),
(9,44,'employee','Network Automation','Python, Ansible','Udemy'),
(9,44,'employee','Incident Management','Crisis Handling','Coursera');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(9,44,'student','L1 NOC Engineer','3 LPA - 5 LPA','Bangalore, Pune','Monitoring','Shifts'),
(9,44,'student','NOC Trainee','2 LPA - 4 LPA','Hyderabad','Learning','Basics'),
(9,44,'student','Technical Support Engineer','3 LPA - 5 LPA','Chennai','Troubleshooting','Comm'),
(9,44,'student','Network Monitor','3 LPA - 5 LPA','Mumbai','Tools','Alerts'),
(9,44,'student','Service Desk Agent','3 LPA - 5 LPA','Gurgaon','Tickets','Phone'),
(9,44,'employee','L2 NOC Engineer','6 LPA - 10 LPA','Bangalore','Deep Dive','Routing'),
(9,44,'employee','L3 NOC Engineer','10 LPA - 18 LPA','Remote','Expert Fix','Architecture'),
(9,44,'employee','NOC Manager','15 LPA - 25 LPA','Pune','Team Lead','Operations'),
(9,44,'employee','Incident Manager','12 LPA - 22 LPA','Hyderabad','Process','Coordination'),
(9,44,'employee','NOC Shift Lead','8 LPA - 14 LPA','Mumbai','Supervision','Reporting');

-- --- Role 45: Telecom Engineer ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(9,45,'5G stands for?','5th Generation','5 Gigabytes','5 Graphs','5 Games','5th Generation','Level 1 (Easy)'),
(9,45,'VoIP means?','Voice over IP','Video on Internet Protocol','Voice on Internet Phone','Very old IP','Voice over IP','Level 1 (Easy)'),
(9,45,'LTE is associated with?','4G Mobile Data','WiFi','Bluetooth','Satellite','4G Mobile Data','Level 1 (Easy)'),
(9,45,'Fiber Optics transmit data using?','Light','Electricity','Sound','Water','Light','Level 1 (Easy)'),
(9,45,'SIP is a protocol for?','Signaling in VoIP','Shipping','Searching','Saving','Signaling in VoIP','Level 1 (Easy)'),
(9,45,'Which device connects calls in telecom networks?','Switch','Router','Printer','Scanner','Switch','Level 1 (Easy)'),
(9,45,'Which network covers large geographic areas?','WAN','LAN','PAN','MAN','WAN','Level 1 (Easy)'),
-- Medium (7)
(9,45,'Which frequency band is used in 5G?','mmWave','AM Radio','FM Radio','Infrared','mmWave','Level 2 (Medium)'),
(9,45,'Which protocol is used for voice communication over internet?','VoIP','HTTP','FTP','SMTP','VoIP','Level 2 (Medium)'),
(9,45,'Which technology improves call quality?','QoS','DNS','FTP','SMTP','QoS','Level 2 (Medium)'),
(9,45,'Which component amplifies signals?','Repeater','Router','Switch','Firewall','Repeater','Level 2 (Medium)'),
(9,45,'Which network type is used for mobile communication?','Cellular Network','LAN','PAN','VPN','Cellular Network','Level 2 (Medium)'),
(9,45,'Which term refers to signal delay?','Latency','Bandwidth','Throughput','Frequency','Latency','Level 2 (Medium)'),
(9,45,'Which technology enables wireless communication?','Radio Waves','Fiber Optics','Ethernet','USB','Radio Waves','Level 2 (Medium)'),
-- Hard (6)
(9,45,'Which multiplexing technique divides bandwidth into channels?','FDM','TDM','CDM','All of the above','All of the above','Level 3 (Hard)'),
(9,45,'Which protocol manages VoIP sessions?','SIP','HTTP','FTP','DNS','SIP','Level 3 (Hard)'),
(9,45,'Which concept ensures priority for voice traffic?','QoS','DNS','Routing','Switching','QoS','Level 3 (Hard)'),
(9,45,'Which network element handles call routing?','MSC','BTS','Router','Modem','MSC','Level 3 (Hard)'),
(9,45,'Which technology supports high-speed fiber communication?','DWDM','DSL','Cable','WiFi','DWDM','Level 3 (Hard)'),
(9,45,'Which modulation technique is used in modern telecom?','QAM','AM','FM','PWM','QAM','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(9,45,'student','Wireless Communications','Cellular, WiFi','Coursera'),
(9,45,'student','5G Technology Fundamentals','5G Architecture','Udemy'),
(9,45,'student','VoIP Basics','SIP, RTP','Udemy'),
(9,45,'student','Optical Fiber Communication','Fiber Tech','NPTEL'),
(9,45,'student','Telecom Engineering Basics','Signals, Systems','edX'),
(9,45,'employee','Advanced 5G Networks','NR, Core','Coursera'),
(9,45,'employee','SIP Trunking & VoIP','Advanced VoIP','Udemy'),
(9,45,'employee','RF Engineering','Radio Frequency','Udemy'),
(9,45,'employee','SDN and NFV','Virtualization','Coursera'),
(9,45,'employee','Telecom Cloud (Telco Cloud)','Cloud in Telco','Udacity');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(9,45,'student','Junior Telecom Engineer','3 LPA - 6 LPA','Bangalore, Delhi','Electronics','Basics'),
(9,45,'student','RF Engineer Intern','3 LPA - 5 LPA','Pune','Field Test','Signals'),
(9,45,'student','Network Field Engineer','3 LPA - 5 LPA','Mumbai','Hardware','Cabling'),
(9,45,'student','VoIP Support','3 LPA - 6 LPA','Hyderabad','Voice','Config'),
(9,45,'student','Telecom Trainee','3 LPA - 5 LPA','Chennai','Learning','5G'),
(9,45,'employee','Senior RF Engineer','10 LPA - 20 LPA','Bangalore','Optimization','Planning'),
(9,45,'employee','Core Network Engineer','12 LPA - 25 LPA','Gurgaon','5G Core','Routing'),
(9,45,'employee','VoIP Engineer','8 LPA - 16 LPA','Pune','SIP','Asterisk'),
(9,45,'employee','Telecom Solution Architect','20 LPA - 40 LPA','Remote','Design','Presales'),
(9,45,'employee','Transmission Engineer','10 LPA - 18 LPA','Mumbai','Optical','Microwave');
-- DOMAIN 10: SOFTWARE TESTING (Roles 46-50)- --- Role 46: QA Engineer ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(10,46,'QA stands for?','Quality Assurance','Quick Access','Question Answer','Quiet Area','Quality Assurance','Level 1 (Easy)'),
(10,46,'Bug Life Cycle starts with?','New','Closed','Fixed','Verified','New','Level 1 (Easy)'),
(10,46,'Smoke Testing is?','Basic stability check','Fire safety','Stress testing','UI testing','Basic stability check','Level 1 (Easy)'),
(10,46,'Regression Testing checks?','If new code broke old code','Speed','Security','Colors','If new code broke old code','Level 1 (Easy)'),
(10,46,'Test Case contains?','Steps to test scenario','Code','Database','Design','Steps to test scenario','Level 1 (Easy)'),
(10,46,'Which testing checks full system?','System Testing','Unit Testing','Integration Testing','Acceptance Testing','System Testing','Level 1 (Easy)'),
(10,46,'Which testing is done by developers?','Unit Testing','System Testing','UAT','Manual Testing','Unit Testing','Level 1 (Easy)'),
-- Medium (7)
(10,46,'Which testing verifies modules work together?','Integration Testing','Unit Testing','Smoke Testing','Regression Testing','Integration Testing','Level 2 (Medium)'),
(10,46,'Which document defines testing scope?','Test Plan','Bug Report','Code File','User Manual','Test Plan','Level 2 (Medium)'),
(10,46,'Which testing is done by users?','UAT','Unit Testing','Integration Testing','Smoke Testing','UAT','Level 2 (Medium)'),
(10,46,'Which tool is used for bug tracking?','JIRA','Photoshop','Excel','VS Code','JIRA','Level 2 (Medium)'),
(10,46,'Which testing checks performance under load?','Load Testing','Unit Testing','Smoke Testing','UI Testing','Load Testing','Level 2 (Medium)'),
(10,46,'Which type checks application security?','Security Testing','UI Testing','Unit Testing','Regression Testing','Security Testing','Level 2 (Medium)'),
(10,46,'Which testing ensures application usability?','Usability Testing','Performance Testing','Load Testing','Stress Testing','Usability Testing','Level 2 (Medium)'),
-- Hard (6)
(10,46,'Which testing is done without code knowledge?','Black Box Testing','White Box Testing','Gray Box Testing','Unit Testing','Black Box Testing','Level 3 (Hard)'),
(10,46,'Which testing requires internal code knowledge?','White Box Testing','Black Box Testing','Manual Testing','UAT','White Box Testing','Level 3 (Hard)'),
(10,46,'Which technique divides inputs into valid/invalid groups?','Equivalence Partitioning','Boundary Testing','Decision Table','State Testing','Equivalence Partitioning','Level 3 (Hard)'),
(10,46,'Which technique tests edge values?','Boundary Value Analysis','Equivalence Partitioning','Decision Table','State Testing','Boundary Value Analysis','Level 3 (Hard)'),
(10,46,'Which testing focuses on system limits?','Stress Testing','Unit Testing','Smoke Testing','Functional Testing','Stress Testing','Level 3 (Hard)'),
(10,46,'Which model follows V-shaped testing approach?','V-Model','Agile','Spiral','Waterfall','V-Model','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(10,46,'student','Software Testing Fundamentals','Manual Testing','Udemy'),
(10,46,'student','ISTQB Foundation Level','Certification','Udemy'),
(10,46,'student','Jira for Testers','Bug Tracking','Coursera'),
(10,46,'student','SQL for Testers','Database Testing','Udemy'),
(10,46,'student','Agile Testing','Agile Methodology','edX'),
(10,46,'employee','Advanced Manual Testing','Scenarios, Strategy','Coursera'),
(10,46,'employee','Test Management Tools','TestRail, Zephyr','Udemy'),
(10,46,'employee','API Testing (Manual)','Postman','Udemy'),
(10,46,'employee','Mobile App Testing','Android/iOS Test','Coursera'),
(10,46,'employee','QA Leadership','Team Mgmt','LinkedIn Learning');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(10,46,'student','Junior QA Engineer','3 LPA - 6 LPA','Bangalore, Pune','Manual Test','Jira'),
(10,46,'student','Software Tester Intern','2 LPA - 4 LPA','Hyderabad','Test Cases','Basics'),
(10,46,'student','QA Trainee','3 LPA - 5 LPA','Chennai','Learning','SQL'),
(10,46,'student','Game Tester','3 LPA - 5 LPA','Mumbai','Gaming','Bugs'),
(10,46,'student','Test Associate','3 LPA - 6 LPA','Gurgaon','Execution','Reporting'),
(10,46,'employee','Senior QA Engineer','8 LPA - 15 LPA','Bangalore','Strategy','Leadership'),
(10,46,'employee','QA Lead','12 LPA - 22 LPA','Hyderabad','Management','Process'),
(10,46,'employee','Test Manager','18 LPA - 30 LPA','Pune','Planning','Delivery'),
(10,46,'employee','QA Consultant','10 LPA - 20 LPA','Remote','Process Imp','Agile'),
(10,46,'employee','Product QA','10 LPA - 18 LPA','Mumbai','Product','User View');
-- --- Role 47: Automation Tester ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(10,47,'Selenium is used for?','Web Automation','Video Editing','Unit Testing','Manual Testing','Web Automation','Level 1 (Easy)'),
(10,47,'Which language is popular for Selenium?','Java/Python','HTML','CSS','SQL','Java/Python','Level 1 (Easy)'),
(10,47,'TestNG is a?','Testing Framework','Browser','Database','Language','Testing Framework','Level 1 (Easy)'),
(10,47,'XPath is used to?','Locate elements on web page','Draw paths','Calculate math','Write code','Locate elements on web page','Level 1 (Easy)'),
(10,47,'CI/CD integration runs tests?','Automatically','Manually','Never','Randomly','Automatically','Level 1 (Easy)'),
(10,47,'Which tool is used for browser automation?','Selenium WebDriver','Photoshop','Excel','Notepad','Selenium WebDriver','Level 1 (Easy)'),
(10,47,'Which file stores test scripts?','Test Script File','Image File','Audio File','Video File','Test Script File','Level 1 (Easy)'),
-- Medium (7)
(10,47,'Which locator finds elements by ID?','id','class','name','tag','id','Level 2 (Medium)'),
(10,47,'Which tool supports BDD testing?','Cucumber','JUnit','TestNG','Selenium IDE','Cucumber','Level 2 (Medium)'),
(10,47,'Which framework supports annotations?','TestNG','HTML','CSS','SQL','TestNG','Level 2 (Medium)'),
(10,47,'Which wait handles dynamic elements?','Explicit Wait','Thread Sleep','Implicit Wait','Static Wait','Explicit Wait','Level 2 (Medium)'),
(10,47,'Which tool is used for version control?','Git','Excel','Word','Paint','Git','Level 2 (Medium)'),
(10,47,'Which command opens a browser?','driver.get()','driver.close()','driver.quit()','navigate.back()','driver.get()','Level 2 (Medium)'),
(10,47,'Which framework runs unit tests in Java?','JUnit','TestNG','Cucumber','Selenium','JUnit','Level 2 (Medium)'),
-- Hard (6)
(10,47,'Which design pattern improves test maintenance?','Page Object Model','MVC','Singleton','Factory','Page Object Model','Level 3 (Hard)'),
(10,47,'Which wait is applied globally?','Implicit Wait','Explicit Wait','Fluent Wait','Thread Sleep','Implicit Wait','Level 3 (Hard)'),
(10,47,'Which method closes all browser windows?','driver.quit()','driver.close()','driver.get()','navigate.refresh()','driver.quit()','Level 3 (Hard)'),
(10,47,'Which testing type checks APIs?','API Testing','UI Testing','Unit Testing','Regression Testing','API Testing','Level 3 (Hard)'),
(10,47,'Which tool is used for API automation?','Postman','Selenium','JIRA','Git','Postman','Level 3 (Hard)'),
(10,47,'Which framework integrates Selenium with BDD?','Cucumber','JUnit','TestNG','Mocha','Cucumber','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(10,47,'student','Selenium WebDriver with Java','Automation Basics','Udemy'),
(10,47,'student','Python for Testers','Scripting','Coursera'),
(10,47,'student','Test Automation Foundations','Concepts','edX'),
(10,47,'student','Cypress.io Fundamentals','Modern Web Test','Udemy'),
(10,47,'student','Appium for Mobile Testing','Mobile Automation','Udemy'),
(10,47,'employee','Advanced Selenium Frameworks','Page Object Model','Udemy'),
(10,47,'employee','Playwright Automation','Modern JS Test','Coursera'),
(10,47,'employee','CI/CD for Testers','Jenkins, GitLab','Udemy'),
(10,47,'employee','Rest Assured API Automation','API Testing','Udemy'),
(10,47,'employee','Java SDET Bootcamp','Full Stack QA','Udemy');

INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(10,47,'student','Junior Automation Engineer','4 LPA - 8 LPA','Bangalore, Pune','Java/Python','Selenium'),
(10,47,'student','SDET Intern','3 LPA - 6 LPA','Hyderabad','Coding','Automation'),
(10,47,'student','Test Automation Trainee','4 LPA - 7 LPA','Chennai','Scripting','Basics'),
(10,47,'student','QA Engineer (Automation)','5 LPA - 9 LPA','Gurgaon','Selenium','TestNG'),
(10,47,'student','Technical Tester','4 LPA - 8 LPA','Mumbai','Code','Tools'),
(10,47,'employee','Senior Automation Engineer','12 LPA - 25 LPA','Bangalore','Frameworks','CI/CD'),
(10,47,'employee','SDET (Software Dev Engineer in Test)','15 LPA - 35 LPA','Remote','Coding','Architecture'),
(10,47,'employee','Automation Lead','18 LPA - 30 LPA','Hyderabad','Strategy','Review'),
(10,47,'employee','Automation Architect','25 LPA - 50 LPA','Pune','Design','Scalability'),
(10,47,'employee','Mobile Automation Expert','14 LPA - 28 LPA','Mumbai','Appium','iOS/Android');
-- --- Role 48: Manual Tester ---

-- Insert all 20 questions (Easy, Medium, Hard)
INSERT INTO quiz_questions (domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level) VALUES
-- Easy (7)
(10,48,'Manual Testing requires?','Human intervention','Robots','Scripts','AI only','Human intervention','Level 1 (Easy)'),
(10,48,'Black Box Testing means?','Testing without seeing code','Testing with code','Testing in dark','Testing hardware','Testing without seeing code','Level 1 (Easy)'),
(10,48,'UAT stands for?','User Acceptance Testing','Unit Automated Test','User Access Test','Unique App Test','User Acceptance Testing','Level 1 (Easy)'),
(10,48,'Severity vs Priority - Severity is?','Impact on system','Order of fix','Cost of fix','Time to fix','Impact on system','Level 1 (Easy)'),
(10,48,'Ad-hoc testing is?','Unplanned, random testing','Structured testing','Automated testing','Unit testing','Unplanned, random testing','Level 1 (Easy)'),
(10,48,'Test case is?','Step-by-step test instructions','Code file','Database','Design','Step-by-step test instructions','Level 1 (Easy)'),
(10,48,'Bug is?','Error in software','Feature','Design','Update','Error in software','Level 1 (Easy)'),
-- Medium (7)
(10,48,'Which testing checks system functionality?','Functional Testing','Performance Testing','Load Testing','Stress Testing','Functional Testing','Level 2 (Medium)'),
(10,48,'Which document records defects?','Bug Report','Test Plan','User Guide','Code File','Bug Report','Level 2 (Medium)'),
(10,48,'Which testing ensures system works end-to-end?','System Testing','Unit Testing','Smoke Testing','Regression Testing','System Testing','Level 2 (Medium)'),
(10,48,'Which testing checks new build quickly?','Smoke Testing','Regression Testing','Load Testing','Security Testing','Smoke Testing','Level 2 (Medium)'),
(10,48,'Which testing verifies fixed bugs?','Retesting','Regression Testing','Smoke Testing','UAT','Retesting','Level 2 (Medium)'),
(10,48,'Which testing ensures UI friendliness?','Usability Testing','Security Testing','Load Testing','Stress Testing','Usability Testing','Level 2 (Medium)'),
(10,48,'Which phase identifies test cases?','Test Design','Test Execution','Test Closure','Deployment','Test Design','Level 2 (Medium)'),
-- Hard (6)
(10,48,'Which technique uses decision tables?','Decision Table Testing','Boundary Testing','Ad-hoc Testing','Smoke Testing','Decision Table Testing','Level 3 (Hard)'),
(10,48,'Which testing focuses on user workflows?','End-to-End Testing','Unit Testing','Integration Testing','Smoke Testing','End-to-End Testing','Level 3 (Hard)'),
(10,48,'Which method prioritizes testing areas?','Risk-Based Testing','Random Testing','Ad-hoc Testing','Unit Testing','Risk-Based Testing','Level 3 (Hard)'),
(10,48,'Which document defines entry/exit criteria?','Test Plan','Bug Report','Code','User Manual','Test Plan','Level 3 (Hard)'),
(10,48,'Which testing is done after deployment?','Production Testing','Unit Testing','Integration Testing','Smoke Testing','Production Testing','Level 3 (Hard)'),
(10,48,'Which metric measures defect density?','Defects per module','Lines of code','Test cases count','Execution time','Defects per module','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(10,48,'student','Manual Testing Mastery','Concepts, Jira','Udemy'),
(10,48,'student','ISTQB Certified Tester','Foundation','Coursera'),
(10,48,'student','Bug Reporting Best Practices','Jira, Bugzilla','Udemy'),
(10,48,'student','Mobile App Manual Testing','Devices, Usability','Udemy'),
(10,48,'student','Agile for Manual Testers','Scrum, Sprints','edX'),
(10,48,'employee','Exploratory Testing','Creative Testing','Coursera'),
(10,48,'employee','Domain Testing (Banking/Health)','Domain Knowledge','Udemy'),
(10,48,'employee','UAT Management','Client Handling','Coursera'),
(10,48,'employee','Database Testing (SQL)','Backend Verification','Udemy'),
(10,48,'employee','Accessibility Testing','WCAG Compliance','edX');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(10,48,'student','Junior Manual Tester','3 LPA - 6 LPA','Pune, Chennai','Test Cases','Execution'),
(10,48,'student','QA Analyst','3 LPA - 5 LPA','Hyderabad','Reporting','Bugs'),
(10,48,'student','Functional Tester','3 LPA - 6 LPA','Bangalore','Requirements','Testing'),
(10,48,'student','Test Executor','2 LPA - 4 LPA','Mumbai','Steps','Logs'),
(10,48,'student','Crowd Tester','2 LPA - 5 LPA','Freelance','Usability','Bugs'),
(10,48,'employee','Senior QA Analyst','8 LPA - 14 LPA','Bangalore','Domain','Strategy'),
(10,48,'employee','Manual Test Lead','10 LPA - 18 LPA','Hyderabad','Planning','Team Lead'),
(10,48,'employee','UAT Manager','12 LPA - 22 LPA','Pune','Clients','Sign-off'),
(10,48,'employee','Functional Test Lead','10 LPA - 20 LPA','Gurgaon','Complex Apps','Review'),
(10,48,'employee','QA Coordinator','8 LPA - 15 LPA','Chennai','Process','Agile');
--- Role 49: Performance Tester ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(10,49,'Performance testing checks?','Speed, Scalability, Stability','Color, Font','Security keys','Code syntax','Speed, Scalability, Stability','Level 1 (Easy)'),
(10,49,'Which tool is famous for Load Testing?','JMeter','Word','Calculator','Paint','JMeter','Level 1 (Easy)'),
(10,49,'Stress Testing means?','Testing beyond normal limits','Testing happily','Testing quickly','Testing automatically','Testing beyond normal limits','Level 1 (Easy)'),
(10,49,'Throughput is?','Transactions per second','Time to load','Cost of test','Number of users','Transactions per second','Level 1 (Easy)'),
(10,49,'Response Time is?','Time taken to reply to request','Time to write code','Time to boot pc','Time to hire','Time taken to reply to request','Level 1 (Easy)'),
(10,49,'Load Testing checks?','System behavior under expected load','UI design','Code syntax','Security','System behavior under expected load','Level 1 (Easy)'),
(10,49,'Which metric measures number of users?','Concurrent Users','CPU Speed','Disk Size','Code Lines','Concurrent Users','Level 1 (Easy)'),
-- Medium (7)
(10,49,'Which tool is used for performance testing?','JMeter','Photoshop','Excel','VS Code','JMeter','Level 2 (Medium)'),
(10,49,'Which testing checks system stability over time?','Soak Testing','Unit Testing','Smoke Testing','UI Testing','Soak Testing','Level 2 (Medium)'),
(10,49,'Which metric measures server capacity?','Throughput','Latency','Response Time','CPU Usage','Throughput','Level 2 (Medium)'),
(10,49,'Which testing checks sudden load spikes?','Spike Testing','Load Testing','Unit Testing','Regression Testing','Spike Testing','Level 2 (Medium)'),
(10,49,'Which metric measures delay in response?','Latency','Throughput','Bandwidth','Users','Latency','Level 2 (Medium)'),
(10,49,'Which test checks memory leaks over time?','Soak Testing','Stress Testing','Load Testing','Unit Testing','Soak Testing','Level 2 (Medium)'),
(10,49,'Which component affects performance most?','CPU','Mouse','Keyboard','Monitor','CPU','Level 2 (Medium)'),
-- Hard (6)
(10,49,'Which testing identifies breaking point of system?','Stress Testing','Load Testing','Unit Testing','Smoke Testing','Stress Testing','Level 3 (Hard)'),
(10,49,'Which metric indicates system efficiency?','Throughput','Latency','Disk Size','Screen Size','Throughput','Level 3 (Hard)'),
(10,49,'Which tool supports distributed load testing?','JMeter','Notepad','Paint','Word','JMeter','Level 3 (Hard)'),
(10,49,'Which testing validates SLA requirements?','Performance Testing','Unit Testing','UI Testing','Manual Testing','Performance Testing','Level 3 (Hard)'),
(10,49,'Which concept ensures system handles growth?','Scalability','Usability','Security','Portability','Scalability','Level 3 (Hard)'),
(10,49,'Which graph shows response vs load?','Performance Graph','Pie Chart','Bar Chart','Flow Chart','Performance Graph','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(10,49,'student','JMeter Fundamentals','Load Testing','Udemy'),
(10,49,'student','Performance Testing Basics','Concepts, Metrics','Coursera'),
(10,49,'student','LoadRunner Essentials','Enterprise Tool','Udemy'),
(10,49,'student','Gatling for Performance','Code-based Test','Udemy'),
(10,49,'student','Web Performance Optimization','Frontend Speed','edX'),
(10,49,'employee','Advanced JMeter','Scripting, Plugins','Udemy'),
(10,49,'employee','K6 Load Testing','Modern Testing','Udemy'),
(10,49,'employee','APM Tools (New Relic/Dynatrace)','Monitoring','Coursera'),
(10,49,'employee','Cloud Performance Testing','AWS/Azure Load','Udacity'),
(10,49,'employee','Performance Engineering','Tuning, Profiling','OReilly');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(10,49,'student','Junior Performance Tester','4 LPA - 7 LPA','Bangalore, Pune','JMeter','Basics'),
(10,49,'student','Load Test Intern','3 LPA - 6 LPA','Hyderabad','Scripting','Analysis'),
(10,49,'student','QA Engineer (Perf)','4 LPA - 8 LPA','Chennai','Metrics','Tools'),
(10,49,'student','Performance Trainee','4 LPA - 7 LPA','Gurgaon','Java/Python','Testing'),
(10,49,'student','Technical Tester','4 LPA - 8 LPA','Mumbai','Automation','Load'),
(10,49,'employee','Senior Performance Engineer','12 LPA - 25 LPA','Bangalore','Engineering','Tuning'),
(10,49,'employee','Performance Test Lead','18 LPA - 30 LPA','Hyderabad','Strategy','Reporting'),
(10,49,'employee','Performance Architect','25 LPA - 45 LPA','Remote','Scalability','Design'),
(10,49,'employee','Site Reliability Engineer (Perf)','20 LPA - 40 LPA','Pune','Reliability','Optimization'),
(10,49,'employee','Load Testing Consultant','15 LPA - 30 LPA','Mumbai','Projects','Client');
-- --- Role 50: Test Lead ---
INSERT INTO quiz_questions
(domain_id, role_id, question, option_a, option_b, option_c, option_d, correct_answer, difficulty_level)
VALUES
-- Easy (7)
(10,50,'A Test Lead is responsible for?','Planning, Strategy, Team','Coding only','Designing UI','Sales','Planning, Strategy, Team','Level 1 (Easy)'),
(10,50,'Test Plan document contains?','Scope, Strategy, Resources','Code','User Data','Marketing Plan','Scope, Strategy, Resources','Level 1 (Easy)'),
(10,50,'Defect Triage Meeting is for?','Prioritizing bugs','Lunch','Playing games','Writing code','Prioritizing bugs','Level 1 (Easy)'),
(10,50,'RTM stands for?','Requirement Traceability Matrix','Run Time Mode','Real Time Map','Read Text Message','Requirement Traceability Matrix','Level 1 (Easy)'),
(10,50,'Exit Criteria means?','Conditions to stop testing','Leaving the office','Quitting job','Closing laptop','Conditions to stop testing','Level 1 (Easy)'),
(10,50,'Entry Criteria means?','Conditions to start testing','Ending testing','Fixing bugs','Deploying code','Conditions to start testing','Level 1 (Easy)'),
(10,50,'Which document tracks defects?','Bug Report','Test Case','User Guide','Design Doc','Bug Report','Level 1 (Easy)'),
-- Medium (7)
(10,50,'Which metric tracks testing progress?','Test Coverage','CPU Usage','Disk Space','Network Speed','Test Coverage','Level 2 (Medium)'),
(10,50,'Which process manages defects lifecycle?','Defect Management','Code Review','Deployment','Design','Defect Management','Level 2 (Medium)'),
(10,50,'Which document maps requirements to tests?','RTM','Test Plan','Bug Report','User Story','RTM','Level 2 (Medium)'),
(10,50,'Which approach reduces project risk?','Risk-Based Testing','Random Testing','Ad-hoc Testing','Manual Testing','Risk-Based Testing','Level 2 (Medium)'),
(10,50,'Which testing phase validates user requirements?','UAT','Unit Testing','Integration Testing','Smoke Testing','UAT','Level 2 (Medium)'),
(10,50,'Which method estimates testing effort?','Estimation Techniques','Random Guess','Trial Method','Manual Count','Estimation Techniques','Level 2 (Medium)'),
(10,50,'Which metric measures defects per module?','Defect Density','Latency','Throughput','Coverage','Defect Density','Level 2 (Medium)'),
-- Hard (6)
(10,50,'Which technique prioritizes testing based on risk?','Risk-Based Testing','Smoke Testing','Unit Testing','UI Testing','Risk-Based Testing','Level 3 (Hard)'),
(10,50,'Which model aligns testing with development phases?','V-Model','Agile','Spiral','Waterfall','V-Model','Level 3 (Hard)'),
(10,50,'Which KPI measures testing effectiveness?','Defect Leakage','CPU Usage','Disk Space','Bandwidth','Defect Leakage','Level 3 (Hard)'),
(10,50,'Which strategy ensures continuous testing?','CI/CD','Manual Testing','Ad-hoc Testing','Unit Testing','CI/CD','Level 3 (Hard)'),
(10,50,'Which metric measures requirement coverage?','Requirement Coverage','Latency','Throughput','Load','Requirement Coverage','Level 3 (Hard)'),
(10,50,'Which approach improves team coordination?','Agile Testing','Waterfall','Spiral','V-Model','Agile Testing','Level 3 (Hard)');
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(10,50,'student','Software Test Management','Planning, Tracking','Udemy'),
(10,50,'student','Agile Leadership','Scrum Master Basics','Coursera'),
(10,50,'student','Jira for Test Managers','Reports, Dashboards','Udemy'),
(10,50,'student','QA Methodologies','Waterfall vs Agile','edX'),
(10,50,'student','Team Communication','Soft Skills','LinkedIn Learning'),
(10,50,'employee','ISTQB Advanced Test Manager','Certification','Udemy'),
(10,50,'employee','Strategic QA Management','Risk, Quality','Coursera'),
(10,50,'employee','DevOps for QA Leads','Pipeline Integration','Udemy'),
(10,50,'employee','Test Automation Strategy','ROI, Tool Selection','Udemy'),
(10,50,'employee','Release Management','Delivery Cycle','Coursera');
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(10,50,'student','Junior QA Lead (Trainee)','5 LPA - 9 LPA','Bangalore','Coordination','Testing'),
(10,50,'student','Test Coordinator','4 LPA - 8 LPA','Pune','Planning','Tracking'),
(10,50,'student','Senior QA (Acting Lead)','6 LPA - 10 LPA','Hyderabad','Mentoring','Execution'),
(10,50,'student','QA Process Associate','4 LPA - 8 LPA','Chennai','Process','Docs'),
(10,50,'student','Management Trainee (QA)','5 LPA - 9 LPA','Gurgaon','Mgmt','Agile'),
(10,50,'employee','QA Lead','15 LPA - 28 LPA','Bangalore','Management','Delivery'),
(10,50,'employee','Test Manager','20 LPA - 35 LPA','Remote','Strategy','Budget'),
(10,50,'employee','QA Director','35 LPA - 60 LPA','Mumbai','Vision','Enterprise'),
(10,50,'employee','Release Manager','18 LPA - 35 LPA','Hyderabad','Coordination','Ops'),
(10,50,'employee','Quality Architect','25 LPA - 50 LPA','Pune','Standards','Automation');
USE ai_career_analyzer;

-- Disable Foreign Keys temporarily to allow clean insertion
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE job_roles; 

-- =======================================================
-- INSERT JOB ROLES FOR ALL 10 DOMAINS
-- =======================================================

-- Domain 1: Artificial Intelligence
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES 
(1, 'AI Engineer', 1),
(2, 'Deep Learning Engineer', 1),
(3, 'NLP Engineer', 1),
(4, 'Computer Vision Engineer', 1),
(5, 'AI Researcher', 1);

-- Domain 2: Data Science
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES 
(6, 'Data Analyst', 2),
(7, 'Data Scientist', 2),
(8, 'Data Engineer', 2),
(9, 'ML Engineer', 2),
(10, 'Business Analyst', 2);

-- Domain 3: Development
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES 
(11, 'Software Developer', 3),
(12, 'Web Developer', 3),
(13, 'Full Stack Developer', 3),
(14, 'Mobile App Developer', 3),
(15, 'Software Architect', 3);

-- Domain 4: Cybersecurity
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES 
(16, 'Ethical Hacker', 4),
(17, 'Security Analyst', 4),
(18, 'Penetration Tester', 4),
(19, 'SOC Analyst', 4),
(20, 'Security Engineer', 4);

-- Domain 5: Cloud Computing
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES 
(21, 'Cloud Engineer', 5),
(22, 'Cloud Architect', 5),
(23, 'AWS Engineer', 5),
(24, 'Azure Administrator', 5),
(25, 'Cloud Security Engineer', 5);

-- Domain 6: UI / UX Design
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES 
(26, 'UI Designer', 6),
(27, 'UX Designer', 6),
(28, 'Product Designer', 6),
(29, 'Interaction Designer', 6), 
(30, 'UX Researcher', 6);

-- Domain 7: Database Management
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES 
(31, 'Database Administrator', 7),
(32, 'SQL Developer', 7),
(33, 'Data Architect', 7),
(34, 'ETL Developer', 7),
(35, 'Database Engineer', 7);

-- Domain 8: Digital Marketing
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES 
(36, 'SEO Specialist', 8),
(37, 'Social Media Manager', 8),
(38, 'Content Strategist', 8),
(39, 'PPC Analyst', 8),
(40, 'Digital Marketing Manager', 8);

-- Domain 9: Networking
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES 
(41, 'Network Engineer', 9),
(42, 'Network Administrator', 9),
(43, 'Network Security Engineer', 9),
(44, 'NOC Engineer', 9),
(45, 'Telecom Engineer', 9);

-- Domain 10: Software Testing
INSERT INTO job_roles (role_id, role_name, domain_id) VALUES 
(46, 'QA Engineer', 10),
(47, 'Automation Tester', 10),
(48, 'Manual Tester', 10),
(49, 'Performance Tester', 10),
(50, 'Test Lead', 10);


-- UI Designer Courses
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(6, 26, 'student', 'UI Design Basics', 'Layout, Colors, Typography', 'Coursera'),
(6, 26, 'student', 'Figma for Beginners', 'Wireframes, Components', 'Udemy'),
(6, 26, 'student', 'Responsive Web Design', 'HTML, CSS Layout', 'freeCodeCamp'),
(6, 26, 'student', 'Mobile UI Design', 'App Interface Design', 'Udemy'),
(6, 26, 'student', 'Visual Design Fundamentals', 'Design Principles', 'Coursera'),
(6, 26, 'employee', 'Advanced UI Design', 'UI Systems, Complex Interfaces', 'Coursera'),
(6, 26, 'employee', 'Design Systems Masterclass', 'Scalable UI Components', 'Udemy'),
(6, 26, 'employee', 'Product UI Design', 'UI for Digital Products', 'Coursera'),
(6, 26, 'employee', 'Motion UI Design', 'Animations & Transitions', 'Udemy'),
(6, 26, 'employee', 'Advanced Figma', 'Design Collaboration', 'Coursera');

-- UI Designer Jobs
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(6, 26, 'student', 'Junior UI Designer', '3 LPA - 6 LPA', 'Bangalore, Chennai', 'UI Design', 'Figma'),
(6, 26, 'student', 'UI Design Intern', '2 LPA - 4 LPA', 'Bangalore, Hyderabad', 'Visual Design', 'Prototyping'),
(6, 26, 'student', 'Web UI Designer', '3 LPA - 7 LPA', 'Chennai, Pune', 'Web UI', 'HTML/CSS'),
(6, 26, 'student', 'Mobile UI Designer', '4 LPA - 8 LPA', 'Bangalore', 'Mobile UI', 'App Layout'),
(6, 26, 'student', 'UI Assistant Designer', '3 LPA - 6 LPA', 'Hyderabad', 'UI Layout', 'Typography'),
(6, 26, 'employee', 'UI Designer', '6 LPA - 15 LPA', 'Bangalore', 'UI Systems', 'Figma'),
(6, 26, 'employee', 'Senior UI Designer', '10 LPA - 25 LPA', 'Bangalore', 'UI Architecture', 'Design Systems'),
(6, 26, 'employee', 'Product UI Designer', '8 LPA - 20 LPA', 'Bangalore', 'Product UI', 'Prototyping'),
(6, 26, 'employee', 'Lead UI Designer', '12 LPA - 30 LPA', 'Bangalore', 'UI Strategy', 'UX Collaboration'),
(6, 26, 'employee', 'UI Design Specialist', '9 LPA - 22 LPA', 'Hyderabad', 'Interface Design', 'Motion UI');


-- =============================================
-- ROLE 27: UX DESIGNER (Originally Role 2)
-- =============================================

-- UX Designer Courses
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(6, 27, 'student', 'UX Design Fundamentals', 'UX Principles, User Research', 'Coursera'),
(6, 27, 'student', 'UX Design Bootcamp', 'Wireframes, Prototypes', 'Udemy'),
(6, 27, 'student', 'Design Thinking', 'Problem Solving', 'Coursera'),
(6, 27, 'student', 'UX Research Basics', 'User Interviews', 'edX'),
(6, 27, 'student', 'Interaction Design', 'UX Flow Design', 'Udacity'),
(6, 27, 'student', 'Human-Computer Interaction', 'HCI, Usability', 'edX'),
(6, 27, 'employee', 'Advanced UX Strategy', 'UX Leadership', 'Coursera'),
(6, 27, 'employee', 'UX Research & Analytics', 'User Data Analysis', 'Udemy'),
(6, 27, 'employee', 'Product UX Design', 'UX for Product Teams', 'Coursera'),
(6, 27, 'employee', 'UX Design Systems', 'Large Scale UX', 'Udemy'),
(6, 27, 'employee', 'UX Management', 'UX Team Leadership', 'Coursera'),
(6, 27, 'employee', 'Enterprise UX Design', 'Complex Systems', 'Udemy');

-- UX Designer Jobs
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(6, 27, 'student', 'Junior UX Designer', '4 LPA - 8 LPA', 'Bangalore', 'UX Design', 'User Research'),
(6, 27, 'student', 'UX Intern', '2 LPA - 4 LPA', 'Bangalore', 'UX Basics', 'Wireframing'),
(6, 27, 'student', 'UX Assistant Designer', '3 LPA - 6 LPA', 'Hyderabad', 'UX Flow', 'Testing'),
(6, 27, 'student', 'Product UX Intern', '3 LPA - 5 LPA', 'Bangalore', 'UX Research', 'User Journey'),
(6, 27, 'student', 'UX Analyst', '4 LPA - 7 LPA', 'Pune', 'UX Data', 'UX Insights'),
(6, 27, 'employee', 'UX Designer', '7 LPA - 18 LPA', 'Bangalore', 'UX Strategy', 'Research'),
(6, 27, 'employee', 'Senior UX Designer', '12 LPA - 30 LPA', 'Bangalore', 'UX Architecture', 'Product UX'),
(6, 27, 'employee', 'UX Consultant', '10 LPA - 25 LPA', 'Mumbai', 'UX Strategy', 'Research'),
(6, 27, 'employee', 'Lead UX Designer', '15 LPA - 35 LPA', 'Bangalore', 'UX Leadership', 'UX Systems'),
(6, 27, 'employee', 'UX Architect', '18 LPA - 40 LPA', 'Bangalore', 'UX Architecture', 'Product Design');


-- =============================================
-- ROLE 28: PRODUCT DESIGNER (Originally Role 3)
-- =============================================

-- Product Designer Courses
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(6, 28, 'student', 'Product Design Fundamentals', 'UX/UI Basics, Product Thinking', 'Coursera'),
(6, 28, 'student', 'Digital Product Design', 'Wireframes, Prototypes', 'Udemy'),
(6, 28, 'student', 'UX/UI Design Bootcamp', 'UI + UX Skills', 'Udacity'),
(6, 28, 'student', 'Design Thinking', 'User Problem Solving', 'Coursera'),
(6, 28, 'student', 'Product Prototyping', 'Interactive Product Design', 'Udemy'),
(6, 28, 'employee', 'Advanced Product Design', 'Product Strategy', 'Coursera'),
(6, 28, 'employee', 'Product Design Systems', 'Scalable Product UI', 'Udemy'),
(6, 28, 'employee', 'Product Thinking Masterclass', 'Business + Design', 'Coursera'),
(6, 28, 'employee', 'Product Leadership', 'Product Management Skills', 'edX'),
(6, 28, 'employee', 'Advanced UX for Products', 'UX Strategy', 'Coursera');

-- Product Designer Jobs
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(6, 28, 'student', 'Junior Product Designer', '4 LPA - 8 LPA', 'Bangalore, Chennai', 'UI/UX', 'Prototyping'),
(6, 28, 'student', 'Product Design Intern', '2 LPA - 4 LPA', 'Bangalore', 'Product UI', 'Wireframes'),
(6, 28, 'student', 'Associate Product Designer', '4 LPA - 9 LPA', 'Hyderabad', 'UX Design', 'User Research'),
(6, 28, 'student', 'Digital Product Designer', '5 LPA - 10 LPA', 'Bangalore', 'UI/UX', 'Product Thinking'),
(6, 28, 'student', 'UX Product Intern', '3 LPA - 6 LPA', 'Pune', 'UX Basics', 'User Flow'),
(6, 28, 'employee', 'Product Designer', '8 LPA - 20 LPA', 'Bangalore', 'Product Design', 'UX Strategy'),
(6, 28, 'employee', 'Senior Product Designer', '12 LPA - 30 LPA', 'Bangalore', 'Product Architecture', 'UX Research'),
(6, 28, 'employee', 'Product UX Designer', '10 LPA - 22 LPA', 'Bangalore', 'UX Design', 'Product Thinking'),
(6, 28, 'employee', 'Lead Product Designer', '15 LPA - 35 LPA', 'Bangalore', 'Product Leadership', 'UX Systems'),
(6, 28, 'employee', 'Product Design Specialist', '9 LPA - 25 LPA', 'Hyderabad', 'UI/UX', 'Design Systems');


-- =============================================
-- ROLE 29: INTERACTION DESIGNER (Originally Role 4)
-- =============================================

-- Interaction Designer Courses
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(6, 29, 'student', 'Interaction Design Basics', 'User Flow, Interface Interaction', 'Coursera'),
(6, 29, 'student', 'UX Interaction Design', 'Microinteractions', 'Udemy'),
(6, 29, 'student', 'Human Computer Interaction', 'UX Principles', 'edX'),
(6, 29, 'student', 'Interactive UI Design', 'Interactive Interfaces', 'Udacity'),
(6, 29, 'student', 'UX Motion Design', 'Animations in UI', 'Udemy'),
(6, 29, 'employee', 'Advanced Interaction Design', 'Complex Interaction Systems', 'Coursera'),
(6, 29, 'employee', 'Motion UI Design', 'Advanced Animations', 'Udemy'),
(6, 29, 'employee', 'UX Interaction Systems', 'UX Architecture', 'Coursera'),
(6, 29, 'employee', 'Product Interaction Design', 'Interaction Strategy', 'edX'),
(6, 29, 'employee', 'Microinteraction Design', 'Interactive Experiences', 'Udemy');

-- Interaction Designer Jobs
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(6, 29, 'student', 'Junior Interaction Designer', '4 LPA - 8 LPA', 'Bangalore', 'Interaction Design', 'Prototyping'),
(6, 29, 'student', 'UX Interaction Intern', '2 LPA - 4 LPA', 'Bangalore', 'UX Flow', 'User Testing'),
(6, 29, 'student', 'Interaction Design Intern', '3 LPA - 6 LPA', 'Hyderabad', 'UI Interaction', 'Microinteractions'),
(6, 29, 'student', 'UX Motion Designer', '4 LPA - 8 LPA', 'Pune', 'Motion UI', 'Animation'),
(6, 29, 'student', 'UI Interaction Assistant', '3 LPA - 6 LPA', 'Chennai', 'UI Design', 'Feedback Systems'),
(6, 29, 'employee', 'Interaction Designer', '7 LPA - 18 LPA', 'Bangalore', 'UX Interaction', 'Prototyping'),
(6, 29, 'employee', 'Senior Interaction Designer', '12 LPA - 30 LPA', 'Bangalore', 'Interaction Systems', 'UX Strategy'),
(6, 29, 'employee', 'Product Interaction Designer', '10 LPA - 25 LPA', 'Bangalore', 'Product Interaction', 'Motion Design'),
(6, 29, 'employee', 'UX Interaction Specialist', '9 LPA - 22 LPA', 'Hyderabad', 'UX Flow', 'Microinteractions'),
(6, 29, 'employee', 'Lead Interaction Designer', '15 LPA - 35 LPA', 'Bangalore', 'Interaction Strategy', 'UX Architecture');


-- =============================================
-- ROLE 30: UX RESEARCHER (Originally Role 5)
-- =============================================

-- UX Researcher Courses
INSERT INTO courses (domain_id, role_id, user_type, course_name, skills_covered, platform) VALUES
(6, 30, 'student', 'UX Research Fundamentals', 'Interviews, Surveys', 'Coursera'),
(6, 30, 'student', 'User Research & Testing', 'Usability Testing', 'Udemy'),
(6, 30, 'student', 'Human Centered Design', 'Design Thinking', 'edX'),
(6, 30, 'student', 'UX Data Analysis', 'UX Metrics', 'Coursera'),
(6, 30, 'student', 'UX Research Methods', 'User Behavior Analysis', 'Udacity'),
(6, 30, 'employee', 'Advanced UX Research', 'Behavioral Research', 'Coursera'),
(6, 30, 'employee', 'UX Research Strategy', 'Product Research', 'Udemy'),
(6, 30, 'employee', 'Data Driven UX', 'UX Analytics', 'Coursera'),
(6, 30, 'employee', 'UX Research Leadership', 'UX Strategy', 'edX'),
(6, 30, 'employee', 'UX Metrics & Insights', 'Data Analysis', 'Coursera');

-- UX Researcher Jobs
INSERT INTO jobs (domain_id, role_id, user_type, job_role, salary_range, location, major_skill, strong_skill) VALUES
(6, 30, 'student', 'UX Research Intern', '2 LPA - 4 LPA', 'Bangalore', 'User Research', 'Surveys'),
(6, 30, 'student', 'Junior UX Researcher', '4 LPA - 8 LPA', 'Bangalore', 'Research Methods', 'Interviews'),
(6, 30, 'student', 'UX Research Assistant', '3 LPA - 6 LPA', 'Hyderabad', 'UX Data', 'Testing'),
(6, 30, 'student', 'UX Analyst', '4 LPA - 7 LPA', 'Pune', 'UX Insights', 'User Behavior'),
(6, 30, 'student', 'Product Research Intern', '3 LPA - 6 LPA', 'Bangalore', 'Product Research', 'UX Data'),
(6, 30, 'employee', 'UX Researcher', '7 LPA - 18 LPA', 'Bangalore', 'User Research', 'UX Testing'),
(6, 30, 'employee', 'Senior UX Researcher', '12 LPA - 30 LPA', 'Bangalore', 'UX Strategy', 'Behavioral Analysis'),
(6, 30, 'employee', 'Product Research Lead', '15 LPA - 35 LPA', 'Bangalore', 'Product Research', 'Data Insights'),
(6, 30, 'employee', 'UX Insights Analyst', '9 LPA - 22 LPA', 'Hyderabad', 'UX Metrics', 'Data Analysis'),
(6, 30, 'employee', 'UX Research Consultant', '12 LPA - 28 LPA', 'Mumbai', 'UX Strategy', 'Research Methods');

USE ai_career_analyzer;

---- 1. CLEANUP: Remove old tables to prevent duplicates
DROP TABLE IF EXISTS skill_gap_analysis;
DROP TABLE IF EXISTS roles;

-- 2. CREATE TABLE: roles
CREATE TABLE roles (
    role_id INT PRIMARY KEY AUTO_INCREMENT,
    user_type_id INT, -- Links to 'Startup' (ID 5)
    role_name VARCHAR(100),
    professional_focus VARCHAR(100),
    core_skill VARCHAR(100),
    advanced_skill VARCHAR(100)
);

-- 3. CREATE TABLE: skill_gap_analysis
CREATE TABLE skill_gap_analysis (
    gap_id INT PRIMARY KEY AUTO_INCREMENT,
    user_type_id INT,
    role_name VARCHAR(100),
    advanced_skill_gap VARCHAR(100),
    recommended_tool VARCHAR(100)
);

-- 4. INSERT DATA: roles
INSERT INTO roles (user_type_id, role_name, professional_focus, core_skill, advanced_skill) VALUES
-- Startup Founder
(5, 'Startup Founder', 'Leadership', 'Leadership', 'Strategic Thinking'),
(5, 'Startup Founder', 'Business Creation', 'Market Research', 'Business Strategy'),
(5, 'Startup Founder', 'Product Development', 'Decision Making', 'Product Strategy'),
(5, 'Startup Founder', 'Market Expansion', 'Communication', 'Growth Strategy'),
(5, 'Startup Founder', 'Investment & Funding', 'Networking', 'Investor Relations'),
-- Product Manager
(5, 'Product Manager', 'Product Strategy', 'Product Planning', 'Strategic Thinking'),
(5, 'Product Manager', 'Product Development', 'UX Understanding', 'Product Roadmapping'),
(5, 'Product Manager', 'Market Analysis', 'Market Research', 'Competitive Analysis'),
(5, 'Product Manager', 'Product Optimization', 'Data Analysis', 'A/B Testing'),
(5, 'Product Manager', 'Customer Value Creation', 'Communication', 'Customer Experience Strategy'),

-- Business Development Executive
(5, 'Business Development Executive', 'Sales Growth', 'Communication', 'Sales Strategy'),
(5, 'Business Development Executive', 'Client Acquisition', 'Networking', 'Lead Generation'),
(5, 'Business Development Executive', 'Partnership Development', 'Negotiation', 'Strategic Partnerships'),
(5, 'Business Development Executive', 'Market Expansion', 'Market Research', 'Market Strategy'),
(5, 'Business Development Executive', 'Business Revenue Growth', 'Relationship Management', 'Revenue Optimization'),

-- Innovation Consultant
(5, 'Innovation Consultant', 'Innovation Strategy', 'Creative Thinking', 'Strategic Innovation'),
(5, 'Innovation Consultant', 'Business Innovation', 'Problem Solving', 'Business Transformation'),
(5, 'Innovation Consultant', 'Product Innovation', 'Design Thinking', 'Prototype Development'),
(5, 'Innovation Consultant', 'Digital Transformation', 'Technology Awareness', 'Digital Strategy'),
(5, 'Innovation Consultant', 'Corporate Innovation', 'Strategic Thinking', 'Innovation Leadership'),

-- Growth Manager
(5, 'Growth Manager', 'Digital Growth', 'Digital Marketing', 'Growth Strategy'),
(5, 'Growth Manager', 'User Acquisition', 'Marketing Strategy', 'Customer Acquisition Strategy'),
(5, 'Growth Manager', 'Product Growth', 'Data Analysis', 'Growth Analytics'),
(5, 'Growth Manager', 'Customer Growth', 'SEO', 'Conversion Optimization'),
(5, 'Growth Manager', 'Marketing Automation', 'Campaign Management', 'Marketing Automation Tools');

-- 5. INSERT DATA: skill_gap_analysis
INSERT INTO skill_gap_analysis (user_type_id, role_name, advanced_skill_gap, recommended_tool) VALUES
-- Startup Founder
(5, 'Startup Founder', 'Business Strategy', 'Notion'),
(5, 'Startup Founder', 'Financial Planning', 'Trello'),
(5, 'Startup Founder', 'Market Analysis', 'Slack'),
(5, 'Startup Founder', 'Startup Scaling', 'Google Workspace'),
(5, 'Startup Founder', 'Product Strategy', 'Asana'),
-- Product Manager
(5, 'Product Manager', 'Product Roadmap Planning', 'Jira'),
(5, 'Product Manager', 'Market Research Analysis', 'Figma'),
(5, 'Product Manager', 'Product Analytics', 'Productboard'),
(5, 'Product Manager', 'Agile Product Development', 'Confluence'),
(5, 'Product Manager', 'Data-Driven Decision Making', 'Tableau'),

-- 👇 THIS IS WHERE THE ERROR WAS (Missing '5') 👇
-- Business Development Executive
(5, 'Business Development Executive', 'Sales Strategy', 'HubSpot CRM'),
(5, 'Business Development Executive', 'Partnership Development', 'LinkedIn Sales Navigator'),
(5, 'Business Development Executive', 'Market Expansion Strategy', 'Salesforce'),
(5, 'Business Development Executive', 'Client Acquisition', 'Zoho CRM'),
(5, 'Business Development Executive', 'Negotiation Strategy', 'Pipedrive'),

-- Innovation Consultant
(5, 'Innovation Consultant', 'Design Thinking', 'Miro'),
(5, 'Innovation Consultant', 'Innovation Strategy', 'Figma'),
(5, 'Innovation Consultant', 'Digital Transformation', 'Power BI'),
(5, 'Innovation Consultant', 'Strategic Planning', 'Notion'),
(5, 'Innovation Consultant', 'Business Model Innovation', 'Lucidchart'),
-- Growth Manager
(5, 'Growth Manager', 'Growth Strategy', 'Google Analytics'),
(5, 'Growth Manager', 'User Acquisition Strategy', 'Mixpanel'),
(5, 'Growth Manager', 'Marketing Automation', 'HubSpot'),
(5, 'Growth Manager', 'SEO Optimization', 'SEMrush'),
(5, 'Growth Manager', 'Product Growth Analytics', 'Amplitude');
-- Create table for Job Roles and Descriptions
-- 1. Create table for Researcher Job Roles and Descriptions
DROP TABLE IF EXISTS researcher_skills;
DROP TABLE IF EXISTS researcher_job_roles;

CREATE TABLE researcher_job_roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_type_id INT,
    track_name VARCHAR(100) NOT NULL,
    career_level VARCHAR(50),
    job_role VARCHAR(100),
    description TEXT
);

-- 2. Create table for Skills, Courses, and Platforms
CREATE TABLE researcher_skills (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_type_id INT,
    track_name VARCHAR(100) NOT NULL,
    skill VARCHAR(100),
    recommended_course VARCHAR(150),
    platform VARCHAR(150)
);

-- 3. Insert Data into researcher_job_roles
INSERT INTO researcher_job_roles (user_type_id, track_name, career_level, job_role, description) VALUES
-- Data Research Analyst Track
(4, 'Data Research Analyst', 'Entry Level', 'Data Research Analyst', 'Research data to identify trends and patterns.'),
(4, 'Data Research Analyst', 'Mid Level', 'Senior Data Analyst', ' Builds advanced analytical models.'),
(4, 'Data Research Analyst', 'Senior Level', 'Lead Data Analyst', ' Mentors junior analysts.'),
(4, 'Data Research Analyst', 'Advanced Level', 'Research Scientist', 'Develops new analytical methodologies.'),

-- AI Research Engineer Track
(4, 'AI Research Engineer', 'Entry Level', 'AI Research Engineer', 'Builds and tests AI models for research. '),
(4, 'AI Research Engineer', 'Mid Level', 'Senior AI Engineer', 'Designs complex AI systems.'),
(4, 'AI Research Engineer', 'Senior Level', 'AI Research Team Lead', 'Coordinates AI research projects.'),
(4, 'AI Research Engineer', 'Advanced Level', 'AI Architect', 'Leads AI system architecture.'),

-- Academic Researcher Track
(4, 'Academic Researcher', 'Entry Level', 'Research Scholar', 'Academic research during postgraduate or PhD programs.'),
(4, 'Academic Researcher', 'Mid Level', 'Assistant Professor', 'Publishes academic research papers.'),
(4, 'Academic Researcher', 'Senior Level', 'Associate Professor', 'Research projects and supervises scholars.'),
(4, 'Academic Researcher', 'Advanced Level', 'Professor', ' Major academic research programs.'),

-- Research Data Scientist Track
(4, 'Research Data Scientist', 'Entry Level', 'Research Data Scientist', 'Applies data science techniques to support research projects.'),
(4, 'Research Data Scientist', 'Mid Level', 'Senior Data Scientist', 'Builds advanced predictive models .'),
(4, 'Research Data Scientist', 'Senior Level', 'Senior Data Scientist', 'Machine learning models for research.'),
(4, 'Research Data Scientist', 'Advanced Level', 'Lead Data Scientist', 'Strategic research initiatives.'),

-- Innovation Research Analyst Track
(4, 'Innovation Research Analyst', 'Entry Level', 'Innovation Analyst', 'Emerging technologies and innovation opportunities.'),
(4, 'Innovation Research Analyst', 'Mid Level', 'Innovation Manager', 'Product development strategies.'),
(4, 'Innovation Research Analyst', 'Senior Level', 'Technology Innovation Lead', 'Leads technology transformation.'),
(4, 'Innovation Research Analyst', 'Advanced Level', 'Innovation Director',  'Company innovation strategy and technology transformation.');

-- 4. Insert Data into researcher_skills
INSERT INTO researcher_skills (user_type_id, track_name, skill, recommended_course, platform) VALUES
-- Data Research Analyst Skills
(4, 'Data Research Analyst', 'Data Analysis', 'Data Analysis with Python', 'IEEE'),
(4, 'Data Research Analyst', 'Statistics', 'Statistics for Data Science', 'Elsevier'),
(4, 'Data Research Analyst', 'Research Methodology', 'Research Methods for Data Analysis', 'Springer Nature'),
(4, 'Data Research Analyst', 'Data Visualization', 'Data Visualization with Tableau', 'Association for Computing Machinery'),

-- AI Research Engineer Skills
(4, 'AI Research Engineer', 'Machine Learning', 'Machine Learning Specialization', 'NeurIPS'),
(4, 'AI Research Engineer', 'Deep Learning', 'Deep Learning Specialization', 'ICML'),
(4, 'AI Research Engineer', 'AI Model Development', 'AI Engineering Course', 'IEEE'),
(4, 'AI Research Engineer', 'Algorithm Design', 'Advanced Algorithms', 'Association for Computing Machinery'),

-- Academic Researcher Skills
(4, 'Academic Researcher', 'Academic Writing', 'Academic Writing for Research', 'Springer Nature'),
(4, 'Academic Researcher', 'Literature Review', 'Systematic Literature Review', 'Elsevier'),
(4, 'Academic Researcher', 'Research Methodology', 'Advanced Research Methods', 'IEEE'),
(4, 'Academic Researcher', 'Citation Management', 'Research Citation Tools', 'Google Scholar'),

-- Research Data Scientist Skills
(4, 'Research Data Scientist', 'Data Science', 'Data Science Professional Course', 'Association for Computing Machinery'),
(4, 'Research Data Scientist', 'Machine Learning', 'Machine Learning for Data Science', 'NeurIPS'),
(4, 'Research Data Scientist', 'Big Data Analysis', 'Big Data Analytics', 'IEEE'),
(4, 'Research Data Scientist', 'Data Visualization', 'Advanced Data Visualization', 'Springer Nature'),

-- Innovation Research Analyst Skills
(4, 'Innovation Research Analyst', 'Technology Research', 'Emerging Technology Course', 'IEEE'),
(4, 'Innovation Research Analyst', 'Market Analysis', 'Market Research and Analytics', 'Association for Computing Machinery'),
(4, 'Innovation Research Analyst', 'Innovation Management', 'Innovation Management Course', 'Springer Nature'),
(4, 'Innovation Research Analyst', 'Strategic Thinking', 'Strategic Innovation Course', 'Elsevier');

USE ai_career_analyzer;

-- ==============================================================================
-- 1️⃣ TABLE: Professor Current Role (Academic Recommendation + Salary)
-- ==============================================================================
DROP TABLE IF EXISTS professor_academic_recommendation;

CREATE TABLE professor_academic_recommendation (
    id INT AUTO_INCREMENT PRIMARY KEY,
    department VARCHAR(50),
    current_role VARCHAR(100),
    academic_domain VARCHAR(100),
    research_focus VARCHAR(150),
    recommended_activity VARCHAR(150),
    average_salary_india VARCHAR(50),
    average_salary_abroad VARCHAR(50)
);

INSERT INTO professor_academic_recommendation 
(department, current_role, academic_domain, research_focus, recommended_activity, average_salary_india, average_salary_abroad) 
VALUES
-- CSE
('CSE', 'Professor', 'Artificial Intelligence', 'Deep Learning', 'Publish Research', '₹8–18 LPA', '$90k–$150k'),
('CSE', 'Professor', 'Data Science', 'Big Data Analytics', 'Guide PhD', '₹8–16 LPA', '$95k–$140k'),
('CSE', 'Professor', 'Cybersecurity', 'Network Security', 'Research Grants', '₹7–15 LPA', '$90k–$135k'),
('CSE', 'Professor', 'Cloud Computing', 'Distributed Systems', 'Industry Collaboration', '₹8–17 LPA', '$95k–$145k'),
('CSE', 'Professor', 'Software Engineering', 'Agile Development', 'Curriculum Development', '₹7–14 LPA', '$85k–$130k'),
-- ECE
('ECE', 'Professor', 'Embedded Systems', 'IoT Hardware', 'Lab Development', '₹7–14 LPA', '$85k–$130k'),
('ECE', 'Professor', 'VLSI Design', 'Chip Architecture', 'Semiconductor Research', '₹8–16 LPA', '$95k–$150k'),
('ECE', 'Professor', 'Signal Processing', 'Image Processing', 'Publish Journals', '₹7–13 LPA', '$85k–$120k'),
('ECE', 'Professor', 'Wireless Communication', '5G Networks', 'Telecom Projects', '₹7–14 LPA', '$90k–$130k'),
('ECE', 'Professor', 'IoT Systems', 'Smart Devices', 'Research Projects', '₹7–14 LPA', '$85k–$125k'),
-- EEE
('EEE', 'Professor', 'Power Systems', 'Smart Grid', 'Govt Projects', '₹7–14 LPA', '$80k–$120k'),
('EEE', 'Professor', 'Renewable Energy', 'Solar Systems', 'Energy Research', '₹7–15 LPA', '$85k–$130k'),
('EEE', 'Professor', 'Power Electronics', 'Electric Drives', 'Industry Collaboration', '₹7–13 LPA', '$85k–$120k'),
('EEE', 'Professor', 'Smart Grid', 'Energy Automation', 'Research Grants', '₹7–14 LPA', '$90k–$125k'),
('EEE', 'Professor', 'Electric Vehicles', 'Battery Systems', 'EV Research', '₹8–16 LPA', '$95k–$140k'),
-- MECH
('MECH', 'Professor', 'Robotics', 'Automation Systems', 'Robotics Lab', '₹7–14 LPA', '$90k–$135k'),
('MECH', 'Professor', 'Thermal Engineering', 'Heat Transfer', 'Research Papers', '₹7–13 LPA', '$80k–$120k'),
('MECH', 'Professor', 'Manufacturing', 'Smart Manufacturing', 'Industry Projects', '₹7–14 LPA', '$85k–$125k'),
('MECH', 'Professor', 'Automobile', 'EV Technology', 'Automotive Research', '₹8–15 LPA', '$90k–$140k'),
('MECH', 'Professor', 'CAD/CAM', 'Product Design', 'Lab Development', '₹7–13 LPA', '$85k–$120k');


-- ==============================================================================
-- 2️⃣ TABLE: Professor → Industry Transition (Top 5 + Company)
-- ==============================================================================
DROP TABLE IF EXISTS professor_industry_transition;

CREATE TABLE professor_industry_transition (
    id INT AUTO_INCREMENT PRIMARY KEY,
    department VARCHAR(50),
    popular_domain VARCHAR(100),
    industry_role VARCHAR(100),
    required_skills VARCHAR(200),
    recommended_courses VARCHAR(200),
    top_companies VARCHAR(200),
    average_salary_india VARCHAR(50)
);

INSERT INTO professor_industry_transition 
(department, popular_domain, industry_role, required_skills, recommended_courses, top_companies, average_salary_india) 
VALUES
-- CSE
('CSE', 'Artificial Intelligence', 'ML Engineer', 'Python, TensorFlow, Deep Learning', 'Machine Learning', 'TCS, Infosys, Google, Microsoft', '₹10–30 LPA'),
('CSE', 'Data Science', 'Data Scientist', 'Python, SQL, Machine Learning', 'Data Science', 'Amazon, Accenture, IBM', '₹12–35 LPA'),
('CSE', 'Cloud Computing', 'Cloud Architect', 'AWS, Kubernetes, DevOps', 'AWS Certification', 'AWS, Oracle, Wipro', '₹15–40 LPA'),
('CSE', 'Cybersecurity', 'Security Analyst', 'Ethical Hacking, Network Security', 'CEH', 'Cisco, Deloitte, IBM', '₹10–25 LPA'),
('CSE', 'Software Development', 'Backend Engineer', 'Java, APIs, Spring', 'Full Stack Development', 'Zoho, Capgemini, Google', '₹8–25 LPA'),
-- ECE
('ECE', 'IoT', 'IoT Engineer', 'Embedded C, Sensors', 'IoT Certification', 'Bosch, Intel, Qualcomm', '₹8–20 LPA'),
('ECE', 'VLSI Design', 'VLSI Engineer', 'Verilog, FPGA', 'VLSI Design', 'Intel, AMD, NVIDIA', '₹10–28 LPA'),
('ECE', '5G Communication', 'Telecom Engineer', 'RF Design, Networks', 'Telecom Course', 'Nokia, Ericsson, Airtel', '₹9–22 LPA'),
('ECE', 'Robotics', 'Robotics Engineer', 'ROS, Automation', 'Robotics Engineering', 'ABB, Siemens', '₹10–25 LPA'),
('ECE', 'Semiconductor', 'Chip Design Engineer', 'FPGA, ASIC', 'Semiconductor Design', 'Intel, Qualcomm', '₹12–30 LPA'),
-- EEE
('EEE', 'Renewable Energy', 'Energy Analyst', 'Solar Systems', 'Renewable Energy', 'Tata Power, Adani Green', '₹8–18 LPA'),
('EEE', 'Smart Grid', 'Power System Engineer', 'Grid Automation', 'Smart Grid Course', 'Siemens, Schneider', '₹9–20 LPA'),
('EEE', 'Electric Vehicles', 'EV Engineer', 'Battery Technology', 'EV Certification', 'Tesla, Tata Motors', '₹10–25 LPA'),
('EEE', 'Power Electronics', 'Power Engineer', 'Converters', 'Power Electronics', 'ABB, Siemens', '₹8–18 LPA'),
('EEE', 'Industrial Automation', 'Automation Engineer', 'PLC, SCADA', 'Automation Course', 'Siemens, Honeywell', '₹9–22 LPA'),
-- MECH
('MECH', 'Robotics', 'Robotics Engineer', 'Automation, ROS', 'Robotics Course', 'ABB, KUKA', '₹10–25 LPA'),
('MECH', 'Automobile', 'EV Engineer', 'Electric Vehicle Tech', 'EV Course', 'Tata Motors, Mahindra', '₹10–24 LPA'),
('MECH', 'Aerospace', 'Aerospace Engineer', 'Aerodynamics', 'Aerospace Engineering', 'ISRO, Boeing', '₹12–30 LPA'),
('MECH', 'Manufacturing', 'Production Engineer', 'Lean Manufacturing', 'Six Sigma', 'Toyota, Bosch', '₹8–18 LPA'),
('MECH', 'CAD Design', 'Design Engineer', 'SolidWorks', 'CAD Certification', 'L&T, Ashok Leyland', '₹8–20 LPA');


-- ==============================================================================
-- 3️⃣ TABLE: Global Career Trends
-- ==============================================================================
DROP TABLE IF EXISTS global_career_trends;

CREATE TABLE global_career_trends (
    id INT AUTO_INCREMENT PRIMARY KEY,
    department VARCHAR(50),
    country_region VARCHAR(50),
    popular_domains VARCHAR(200),
    top_skills VARCHAR(200),
    typical_courses VARCHAR(200),
    career_opportunities VARCHAR(200),
    average_salary VARCHAR(50)
);

INSERT INTO global_career_trends 
(department, country_region, popular_domains, top_skills, typical_courses, career_opportunities, average_salary) 
VALUES
-- CSE
('CSE', 'India', 'AI, Data Science, Cloud', 'Python, ML', 'AI Certification', 'IT Companies', '₹8–30 LPA'),
('CSE', 'USA', 'AI, Cybersecurity', 'ML, Cloud', 'MS AI', 'Tech Companies', '$100k–$180k'),
('CSE', 'Germany', 'Data Engineering', 'Big Data', 'Data Engineering', 'Tech Firms', '$90k–$150k'),
('CSE', 'Canada', 'Data Science', 'Python, Analytics', 'Data Science', 'Research + Tech', '$90k–$150k'),
('CSE', 'Singapore', 'FinTech AI', 'Blockchain', 'FinTech', 'Banking Tech', '$100k–$160k'),
-- ECE
('ECE', 'India', 'IoT, VLSI', 'Embedded C', 'VLSI Design', 'Semiconductor Companies', '₹7–22 LPA'),
('ECE', 'USA', 'Semiconductor', 'FPGA, ASIC', 'MS VLSI', 'Chip Companies', '$110k–$170k'),
('ECE', 'Germany', 'Automotive Electronics', 'Embedded Systems', 'Embedded Systems', 'Automotive Industry', '$95k–$140k'),
('ECE', 'Canada', 'Wireless Communication', 'RF Design', 'Telecom Engineering', 'Telecom Companies', '$90k–$140k'),
('ECE', 'Singapore', 'IoT Systems', 'Sensors, Embedded', 'IoT Certification', 'Smart Tech Firms', '$95k–$150k'),
-- EEE
('EEE', 'India', 'Renewable Energy', 'Power Systems', 'Renewable Energy', 'Energy Companies', '₹7–18 LPA'),
('EEE', 'USA', 'Smart Grid', 'Grid Automation', 'Power Engineering', 'Energy Research', '$100k–$150k'),
('EEE', 'Germany', 'Industrial Automation', 'PLC, SCADA', 'Automation', 'Manufacturing', '$90k–$140k'),
('EEE', 'Canada', 'Power Electronics', 'Electric Drives', 'Power Electronics', 'Energy Industry', '$90k–$130k'),
('EEE', 'Singapore', 'Smart Energy', 'Energy Analytics', 'Energy Systems', 'Smart Grid Firms', '$95k–$140k'),
-- MECH
('MECH', 'India', 'Robotics, EV', 'Automation', 'Robotics', 'Manufacturing', '₹7–20 LPA'),
('MECH', 'USA', 'Aerospace', 'Aerodynamics', 'Aerospace Engineering', 'Aerospace Companies', '$110k–$180k'),
('MECH', 'Germany', 'Automotive Engineering', 'CAD, Automation', 'Automotive', 'Car Industry', '$100k–$150k'),
('MECH', 'Canada', 'Manufacturing', 'Lean Manufacturing', 'Production Engineering', 'Manufacturing Firms', '$90k–$140k'),
('MECH', 'Singapore', 'Industrial Robotics', 'Robotics Automation', 'Robotics Engineering', 'Smart Manufacturing', '$95k–$150k');

SHOW TABLES;
USE ai_career_analyzer;

-- 1️⃣ Drop the old table
DROP TABLE IF EXISTS required_skills;

-- 2️⃣ Create the new Required Skills Table linked ONLY to domain_id and score_level
CREATE TABLE required_skills (
    req_skill_id INT AUTO_INCREMENT PRIMARY KEY,
    domain_id INT,
    score_level VARCHAR(20), -- 'LOW', 'MEDIUM', 'HIGH'
    skill_name VARCHAR(100),
    FOREIGN KEY (domain_id) REFERENCES main_domains(domain_id)
);

-- ========================================================
-- 3️⃣ INSERT REQUIRED SKILLS FOR ALL 10 DOMAINS
-- ========================================================

-- 🧠 DOMAIN 1: Artificial Intelligence
INSERT INTO required_skills (domain_id, score_level, skill_name) VALUES
-- LOW (10)
(1,'LOW','Python '),
(1,'LOW','Basic Machine Learning'), (1,'LOW','TensorFlow Basics'), (1,'LOW','PyTorch Basics'),
(1,'LOW','Deep Learning Fundamentals'), (1,'LOW','NLP'), 
(1,'LOW','Computer Vision Basics'), (1,'LOW','AI Ethics'),
-- MEDIUM (8)
(1,'MEDIUM',' Deep Learning'), (1,'MEDIUM','NLP Transformers (BERT/GPT)'), 
 (1,'MEDIUM','Model Optimization'), 
(1,'MEDIUM','AI Deployment (Flask/FastAPI)'),
(1,'MEDIUM','Time Series Forecasting'), (1,'MEDIUM','Reinforcement Learning'),
-- HIGH (3)
(1,'HIGH','AI Model Architecture Design'), (1,'HIGH','Scalable MLOps & Deployment'), 
(1,'HIGH','Advanced AI Research Techniques');

-- 📊 DOMAIN 2: Data Science
INSERT INTO required_skills (domain_id, score_level, skill_name) VALUES
-- LOW (10)
(2,'LOW','Python / R Programming'), (2,'LOW','Basic Statistics'), (2,'LOW','SQL Basics'),
(2,'LOW','Data Cleaning'), (2,'LOW','Data Visualization (Matplotlib/Seaborn)'), 
(2,'LOW','Exploratory Data Analysis (EDA)'), (2,'LOW','Pandas & NumPy'), 
(2,'LOW','Basic Machine Learning'), (2,'LOW','Excel for Data Analysis'), (2,'LOW','Business Metrics'),
-- MEDIUM (8)
(2,'MEDIUM','Predictive Modeling'), (2,'MEDIUM','Big Data Tools (Spark/Hadoop)'), 
(2,'MEDIUM','A/B Testing & Experimentation'), (2,'MEDIUM','Feature Engineering'), 
(2,'MEDIUM','Advanced SQL & Data Pipelines'), (2,'MEDIUM','Tableau / PowerBI'),
(2,'MEDIUM','Statistical Modeling'), (2,'MEDIUM','Machine Learning Pipelines'),
-- HIGH (3)
(2,'HIGH','Deep Learning for Data Science'), (2,'HIGH','Enterprise Data Architecture'), 
(2,'HIGH','Advanced Data Strategy & AI integration');

-- 💻 DOMAIN 3: Development (Full Stack / Web)
INSERT INTO required_skills (domain_id, score_level, skill_name) VALUES
-- LOW (10)
(3,'LOW','HTML & CSS'), (3,'LOW','JavaScript Basics'), (3,'LOW','Git & Version Control'),
(3,'LOW','Responsive Web Design'), (3,'LOW','DOM Manipulation'), (3,'LOW','Basic Command Line'),
(3,'LOW','JSON & Data Formats'), (3,'LOW','Basic UI/UX principles'), 
(3,'LOW','Web Hosting Basics'), (3,'LOW','Debugging Basics'),
-- MEDIUM (8)
(3,'MEDIUM','Frontend Frameworks (React/Angular)'), (3,'MEDIUM','Backend Development (Node.js/Django)'), 
(3,'MEDIUM','RESTful API Integration'), (3,'MEDIUM','Database Handling (SQL/NoSQL)'), 
(3,'MEDIUM','Authentication (JWT/OAuth)'), (3,'MEDIUM','Docker Basics'),
(3,'MEDIUM','CI/CD Pipelines'), (3,'MEDIUM','System Design Fundamentals'),
-- HIGH (3)
(3,'HIGH','Microservices Architecture'), (3,'HIGH','Cloud-Native Development'), 
(3,'HIGH','High-Scalability System Design');

-- 🔐 DOMAIN 4: Cybersecurity
INSERT INTO required_skills (domain_id, score_level, skill_name) VALUES
-- LOW (10)
(4,'LOW','Networking Fundamentals'), (4,'LOW','Linux Administration'), (4,'LOW','Basic Cryptography'),
(4,'LOW','OS Security'), (4,'LOW','Vulnerability Scanning'), (4,'LOW','Firewall Configuration'),
(4,'LOW','Threat Landscape Knowledge'), (4,'LOW','Malware Basics'), 
(4,'LOW','Wireshark & Packet Analysis'), (4,'LOW','Security Policies'),
-- MEDIUM (8)
(4,'MEDIUM','Ethical Hacking'), (4,'MEDIUM','Penetration Testing'), 
(4,'MEDIUM','Incident Response'), (4,'MEDIUM','SIEM Tools (Splunk)'), 
(4,'MEDIUM','Security Compliance (ISO/GDPR)'), (4,'MEDIUM','Scripting for Security (Python/Bash)'),
(4,'MEDIUM','Web Application Security'), (4,'MEDIUM','Cloud Security Basics'),
-- HIGH (3)
(4,'HIGH','Zero-day Exploit Research'), (4,'HIGH','Advanced Red Teaming'), 
(4,'HIGH','Enterprise Security Architecture');

-- ☁️ DOMAIN 5: Cloud Computing
INSERT INTO required_skills (domain_id, score_level, skill_name) VALUES
-- LOW (10)
(5,'LOW','Networking Basics'), (5,'LOW','Virtualization Concepts'), (5,'LOW','Linux/Unix Basics'),
(5,'LOW','AWS/Azure Console Navigation'), (5,'LOW','Cloud Storage Basics'), (5,'LOW','IAM & Access Control'),
(5,'LOW','Basic Shell Scripting'), (5,'LOW','Cloud Pricing Concepts'), 
(5,'LOW','Database Basics'), (5,'LOW','Web Server Configuration'),
-- MEDIUM (8)
(5,'MEDIUM','Docker Containerization'), (5,'MEDIUM','Kubernetes Orchestration'), 
(5,'MEDIUM','Infrastructure as Code (Terraform)'), (5,'MEDIUM','CI/CD Automation'), 
(5,'MEDIUM','Serverless Computing'), (5,'MEDIUM','Cloud Security Management'),
(5,'MEDIUM','System Monitoring (Prometheus/Grafana)'), (5,'MEDIUM','Cost Optimization'),
-- HIGH (3)
(5,'HIGH','Multi-Cloud Architecture Design'), (5,'HIGH','Advanced Cloud Networking'), 
(5,'HIGH','Site Reliability Engineering (SRE)');

-- 🎨 DOMAIN 6: UI / UX Design
INSERT INTO required_skills (domain_id, score_level, skill_name) VALUES
-- LOW (10)
(6,'LOW','Color Theory'), (6,'LOW','Typography'), (6,'LOW','Wireframing Basics'),
(6,'LOW','Figma / Adobe XD Basics'), (6,'LOW','Empathy Mapping'), (6,'LOW','User Journey Mapping'),
(6,'LOW','UI Grid Systems'), (6,'LOW','Basic Prototyping'), 
(6,'LOW','Visual Hierarchy'), (6,'LOW','Web Accessibility Basics'),
-- MEDIUM (8)
(6,'MEDIUM','Advanced Prototyping'), (6,'MEDIUM','Usability Testing'), 
(6,'MEDIUM','Design Systems Creation'), (6,'MEDIUM','Microinteractions'), 
(6,'MEDIUM','A/B Testing for UX'), (6,'MEDIUM','Interaction Design'),
(6,'MEDIUM','Information Architecture'), (6,'MEDIUM','Developer Handoff'),
-- HIGH (3)
(6,'HIGH','Strategic UX Leadership'), (6,'HIGH','AR/VR Interface Design'), 
(6,'HIGH','Advanced Behavioral Psychology in Design');

-- 🗄️ DOMAIN 7: Database Management
INSERT INTO required_skills (domain_id, score_level, skill_name) VALUES
-- LOW (10)
(7,'LOW','Relational Database Concepts'), (7,'LOW','Basic SQL Queries'), (7,'LOW','Primary & Foreign Keys'),
(7,'LOW','Normalization Basics'), (7,'LOW','CRUD Operations'), (7,'LOW','Data Types Selection'),
(7,'LOW','Table Joins'), (7,'LOW','ER Diagram Design'), 
(7,'LOW','Basic Indexing'), (7,'LOW','Data Export & Import'),
-- MEDIUM (8)
(7,'MEDIUM','Advanced Query Optimization'), (7,'MEDIUM','NoSQL Databases (MongoDB)'), 
(7,'MEDIUM','Database Security & Roles'), (7,'MEDIUM','Replication & Sharding'), 
(7,'MEDIUM','Stored Procedures & Triggers'), (7,'MEDIUM','Backup & Disaster Recovery'),
(7,'MEDIUM','Data Warehousing'), (7,'MEDIUM','ETL Pipeline Development'),
-- HIGH (3)
(7,'HIGH','Distributed Database Architecture'), (7,'HIGH','High Availability Cluster Setup'), 
(7,'HIGH','Advanced Graph Database Management');

-- 📱 DOMAIN 8: Digital Marketing
INSERT INTO required_skills (domain_id, score_level, skill_name) VALUES
-- LOW (10)
(8,'LOW','Marketing Fundamentals'), (8,'LOW','Copywriting Basics'), (8,'LOW','Social Media Management'),
(8,'LOW','Basic SEO Principles'), (8,'LOW','Keyword Research'), (8,'LOW','Content Creation'),
(8,'LOW','Email Marketing Basics'), (8,'LOW','Google Analytics Setup'), 
(8,'LOW','Basic Paid Ads (PPC)'), (8,'LOW','Brand Voice Understanding'),
-- MEDIUM (8)
(8,'MEDIUM','Technical SEO'), (8,'MEDIUM','Advanced PPC Campaign Management'), 
(8,'MEDIUM','Conversion Rate Optimization (CRO)'), (8,'MEDIUM','A/B Testing'), 
(8,'MEDIUM','CRM Tools (HubSpot/Salesforce)'), (8,'MEDIUM','Marketing Automation'),
(8,'MEDIUM','Affiliate Marketing'), (8,'MEDIUM','Marketing Data Analysis'),
-- HIGH (3)
(8,'HIGH','Omnichannel Marketing Strategy'), (8,'HIGH','Predictive Marketing Analytics'), 
(8,'HIGH','Enterprise Growth Hacking');

-- 🌐 DOMAIN 9: Networking
INSERT INTO required_skills (domain_id, score_level, skill_name) VALUES
-- LOW (10)
(9,'LOW','OSI & TCP/IP Models'), (9,'LOW','IP Addressing & Subnetting'), (9,'LOW','Cables & Hardware Config'),
(9,'LOW','LAN / WAN Basics'), (9,'LOW','Basic Router Configuration'), (9,'LOW','Ping & Traceroute Diagnostics'),
(9,'LOW','DNS & DHCP Principles'), (9,'LOW','Switch Configuration Basics'), 
(9,'LOW','Wireless Network Setup'), (9,'LOW','Basic Port Knowledge'),
-- MEDIUM (8)
(9,'MEDIUM','Advanced Routing (OSPF/BGP)'), (9,'MEDIUM','VLAN Configuration'), 
(9,'MEDIUM','Network Security & Firewalls'), (9,'MEDIUM','VPN Configuration'), 
(9,'MEDIUM','Network Monitoring Tools'), (9,'MEDIUM','IPv6 Implementation'),
(9,'MEDIUM','Load Balancing'), (9,'MEDIUM','VoIP Basics'),
-- HIGH (3)
(9,'HIGH','Software-Defined Networking (SDN)'), (9,'HIGH','Cloud Networking Architecture'), 
(9,'HIGH','Telecom 5G Core Architecture');

-- 🐛 DOMAIN 10: Software Testing
INSERT INTO required_skills (domain_id, score_level, skill_name) VALUES
-- LOW (10)
(10,'LOW','SDLC & STLC Basics'), (10,'LOW','Manual Testing Principles'), (10,'LOW','Writing Test Cases'),
(10,'LOW','Bug Reporting'), (10,'LOW','Jira / Bugzilla Basics'), (10,'LOW','Test Execution'),
(10,'LOW','Smoke & Sanity Testing'), (10,'LOW','Regression Testing Basics'), 
(10,'LOW','Agile Testing Concepts'), (10,'LOW','Boundary Value Analysis'),
-- MEDIUM (8)
(10,'MEDIUM','Automation Testing Strategy'), (10,'MEDIUM','Selenium WebDriver'), 
(10,'MEDIUM','API Testing (Postman/REST Assured)'), (10,'MEDIUM','Performance Testing (JMeter)'), 
(10,'MEDIUM','SQL for Backend Testing'), (10,'MEDIUM','CI/CD Test Integration'),
(10,'MEDIUM','Behavior Driven Dev (Cucumber)'), (10,'MEDIUM','Test Frameworks (TestNG/JUnit)'),
-- HIGH (3)
(10,'HIGH','Custom Automation Framework Architecture'), (10,'HIGH','AI-Driven Testing Tools'), 
(10,'HIGH','Enterprise QA Strategy & Leadership');
USE ai_career_analyzer;

CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
USE ai_career_analyzer;

-- Create the missing chat history table
CREATE TABLE IF NOT EXISTS chat_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    sender VARCHAR(10),
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Double check that your skills table is named correctly
-- Your previous SQL named it 'required_skills'
SHOW TABLES;
-- 1. Create Table
CREATE TABLE career_future_outlook (
    outlook_id INT AUTO_INCREMENT PRIMARY KEY,
    role_id INT,
    future_role VARCHAR(100),
    potential_salary VARCHAR(50),
    top_locations VARCHAR(150),
    FOREIGN KEY (role_id) REFERENCES job_roles(role_id)
);

-- 2. Insert Data (Fixed Syntax)
INSERT INTO career_future_outlook (role_id, future_role, potential_salary, top_locations) VALUES
(1,'Senior AI Engineer / AI Lead','₹18 – 35 LPA','Bangalore, Pune, Remote'),
(1,'AI Architect / AI Manager','₹40 LPA – ₹1 Cr+','Hyderabad, Gurgaon, USA/EU'),
(2,'Senior Deep Learning Engineer','₹20 – 40 LPA','Bangalore, Hyderabad'),
(2,'AI Research Architect','₹45 LPA – ₹1 Cr+','USA, Canada, Europe'),
(3,'Senior NLP Engineer','₹18 – 32 LPA','Bangalore, Chennai'),
(3,'AI Language Architect','₹40 – 90 LPA','USA, UK, Germany'),
(4,'Senior Computer Vision Engineer','₹18 – 35 LPA','Bangalore, Pune'),
(4,'Vision AI Architect','₹45 LPA – ₹1 Cr+','USA, Japan, Germany'),
(5,'Senior AI Research Scientist','₹22 – 40 LPA','Bangalore, Hyderabad'),
(5,'AI Research Director','₹50 LPA – ₹1 Cr+','USA, Europe'),
(6,'Senior Data Analyst','₹10 – 20 LPA','Bangalore, Pune'),
(6,'Analytics Manager','₹25 – 50 LPA','USA, UK, Singapore'),
(7,'Senior Data Scientist','₹20 – 40 LPA','Bangalore, Hyderabad'),
(7,'Chief Data Scientist','₹50 LPA – ₹1 Cr+','USA, Europe'),
(8,'Senior Data Engineer','₹18 – 35 LPA','Bangalore, Chennai'),
(8,'Data Architect','₹40 – 90 LPA','USA, Canada'),
(9,'Senior ML Engineer','₹20 – 38 LPA','Bangalore, Hyderabad'),
(9,'Machine Learning Architect','₹45 LPA – ₹1 Cr+','USA, Europe'),
(10,'Senior Business Analyst','₹15 – 28 LPA','Bangalore, Mumbai'),
(10,'Business Strategy Manager','₹35 – 80 LPA','USA, UK'),
(11,'Senior Software Engineer','₹18 – 35 LPA','Bangalore, Pune'),
(11,'Tech Architect','₹40 LPA – ₹1 Cr+','USA, Germany'),
(12,'Senior Web Developer','₹12 – 25 LPA','Bangalore, Remote'),
(12,'Frontend Architect','₹30 – 70 LPA','USA, Europe'),
(13,'Senior Full Stack Developer','₹18 – 35 LPA','Bangalore, Hyderabad'),
(13,'Tech Lead / Software Architect','₹40 – 90 LPA','USA, UK'),
(14,'Senior Mobile Developer','₹18 – 32 LPA','Bangalore, Remote'),
(14,'Mobile App Architect','₹35 – 80 LPA','USA, Canada'),
(15,'Principal Software Architect','₹35 – 80 LPA','Bangalore, Hyderabad'),
(15,'CTO / Engineering Director','₹1 Cr+','USA, Europe'),
(16,'Senior Ethical Hacker','₹15 – 30 LPA','Bangalore, Pune'),
(16,'Cybersecurity Consultant','₹35 – 80 LPA','USA, UK'),
(17,'Senior Security Analyst','₹15 – 28 LPA','Hyderabad, Bangalore'),
(17,'Security Operations Manager','₹35 – 70 LPA','USA, Europe'),
(18,'Senior Penetration Tester','₹18 – 35 LPA','Bangalore, Remote'),
(18,'Security Architect','₹40 – 90 LPA','USA, Germany'),
(19,'SOC Team Lead','₹15 – 30 LPA','Hyderabad, Pune'),
(19,'Cyber Defense Manager','₹35 – 75 LPA','USA, Europe'),
(20,'Senior Security Engineer','₹20 – 40 LPA','Bangalore, Chennai'),
(20,'Chief Security Architect','₹50 LPA – ₹1 Cr+','USA, UK'),
(21,'Senior Cloud Engineer','₹18 – 35 LPA','Bangalore, Hyderabad'),
(21,'Cloud Solutions Architect','₹40 – 90 LPA','USA, Europe'),
(22,'Principal Cloud Architect','₹35 – 80 LPA','Bangalore'),
(22,'Cloud Director','₹1 Cr+','USA, UK'),
(23,'Senior AWS Engineer','₹20 – 38 LPA','Bangalore, Pune'),
(23,'Cloud Infrastructure Architect','₹45 – 90 LPA','USA, Germany'),
(24,'Azure Cloud Specialist','₹18 – 35 LPA','Hyderabad, Bangalore'),
(24,'Enterprise Cloud Architect','₹40 – 85 LPA','USA, Canada'),
(25,'Senior Cloud Security Engineer','₹22 – 40 LPA','Bangalore'),
(25,'Cloud Security Architect','₹50 LPA – ₹1 Cr+','USA, Europe'),
(26,'Senior UI Designer','₹12 – 25 LPA','Bangalore, Remote'),
(26,'Design Lead','₹30 – 60 LPA','USA, Europe'),
(27,'Senior UX Designer','₹15 – 30 LPA','Bangalore'),
(27,'UX Director','₹40 – 80 LPA','USA, UK'),
(28,'Senior Product Designer','₹18 – 35 LPA','Bangalore'),
(28,'Head of Product Design','₹50 LPA – ₹1 Cr+','USA, Europe'),
(29,'Senior Interaction Designer','₹15 – 28 LPA','Bangalore'),
(29,'Design Architect','₹35 – 70 LPA','USA, Canada'),
(30,'Senior UX Researcher','₹15 – 30 LPA','Bangalore'),
(30,'UX Research Director','₹40 – 85 LPA','USA, Europe'),
(31,'Senior Database Administrator','₹15 – 28 LPA','Bangalore'),
(31,'Database Architect','₹35 – 70 LPA','USA, Europe'),
(32,'Senior SQL Developer','₹12 – 25 LPA','Bangalore'),
(32,'Data Platform Architect','₹30 – 65 LPA','USA'),
(33,'Enterprise Data Architect','₹35 – 80 LPA','Bangalore'),
(33,'Chief Data Architect','₹1 Cr+','USA, Europe'),
(34,'Senior ETL Developer','₹15 – 28 LPA','Hyderabad'),
(34,'Data Integration Architect','₹35 – 70 LPA','USA'),
(35,'Senior Database Engineer','₹18 – 32 LPA','Bangalore'),
(35,'Cloud Data Architect','₹40 – 85 LPA','USA, Europe'),
(36,'Senior SEO Specialist','₹8 – 18 LPA','Bangalore'),
(36,'SEO Manager','₹20 – 40 LPA','USA, UK'),
(37,'Senior Social Media Manager','₹10 – 20 LPA','Mumbai, Bangalore'),
(37,'Digital Brand Manager','₹25 – 50 LPA','USA'),
(38,'Senior Content Strategist','₹12 – 22 LPA','Bangalore'),
(38,'Head of Content Marketing','₹30 – 60 LPA','USA'),
(39,'Senior PPC Analyst','₹12 – 22 LPA','Bangalore'),
(39,'Digital Advertising Manager','₹30 – 65 LPA','USA'),
(40,'Digital Marketing Director','₹25 – 50 LPA','Bangalore'),
(40,'Chief Marketing Officer','₹1 Cr+','USA, Europe'),
(41,'Senior Network Engineer','₹15 – 28 LPA','Bangalore'),
(41,'Network Architect','₹35 – 70 LPA','USA'),
(42,'Senior Network Administrator','₹12 – 25 LPA','Bangalore'),
(42,'Infrastructure Manager','₹30 – 60 LPA','USA'),
(43,'Senior Network Security Engineer','₹20 – 38 LPA','Bangalore'),
(43,'Cyber Network Architect','₹45 – 90 LPA','USA'),
(44,'NOC Team Lead','₹12 – 25 LPA','Hyderabad'),
(44,'Network Operations Manager','₹30 – 65 LPA','USA'),
(45,'Senior Telecom Engineer','₹15 – 28 LPA','Bangalore'),
(45,'Telecom Network Architect','₹35 – 70 LPA','USA'),
(46,'Senior QA Engineer','₹12 – 25 LPA','Bangalore'),
(46,'QA Manager','₹30 – 65 LPA','USA'),
(47,'Senior Automation Tester','₹15 – 30 LPA','Bangalore'),
(47,'Test Automation Architect','₹35 – 75 LPA','USA'),
(48,'Senior Manual Tester','₹10 – 20 LPA','Bangalore'),
(48,'QA Lead','₹25 – 50 LPA','USA'),
(49,'Senior Performance Tester','₹15 – 28 LPA','Bangalore'),
(49,'Performance Test Architect','₹35 – 70 LPA','USA'),
(50,'Test Lead','₹18 – 32 LPA','Bangalore'),
(50,'Quality Engineering Manager','₹40 – 80 LPA','USA');
CREATE TABLE IF NOT EXISTS contact_messages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
show tables;
SELECT role_id, difficulty_level, COUNT(*) as count
FROM quiz_questions 
WHERE role_id = 30
GROUP BY role_id, difficulty_level;
SELECT 
    jr.role_name,
    COUNT(qq.question_id) as total_questions
FROM job_roles jr
LEFT JOIN quiz_questions qq ON jr.role_id = qq.role_id
GROUP BY jr.role_id, jr.role_name
HAVING total_questions != 20
ORDER BY total_questions ASC;
-- ═══════════════════════════════════════════════════════════════
--  CareerStudio — Database Setup for 36 New Features
--  Run this in your MySQL: source setup_features.sql
-- ═══════════════════════════════════════════════════════════════

USE ai_career_analyzer;

-- ─────────────────────────────────────────────
-- FEATURE 8 — LEADERBOARD TABLE
-- ─────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS leaderboard (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    user_id    INT NOT NULL,
    full_name  VARCHAR(100),
    score      INT DEFAULT 0,
    user_type  VARCHAR(50),
    created_at DATETIME DEFAULT NOW(),
    updated_at DATETIME DEFAULT NOW(),
    INDEX idx_user_id (user_id),
    INDEX idx_score   (score)
);

-- ─────────────────────────────────────────────
-- FEATURE 7 — GOAL TRACKER TABLE
-- ─────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS user_goals (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    user_id    INT NOT NULL,
    goal_text  TEXT NOT NULL,
    deadline   DATE,
    done       TINYINT DEFAULT 0,
    created_at DATETIME DEFAULT NOW(),
    INDEX idx_user_id (user_id)
);
CREATE TABLE IF NOT EXISTS feedback (
    feedback_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    rating INT,
    user_type_status VARCHAR(50),
    feedback_text TEXT,
    score_percent INT,
    access_count INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
SELECT user_type_status, COUNT(*), AVG(rating) FROM ai_career_analyzer.user_feedback GROUP BY user_type_status;
