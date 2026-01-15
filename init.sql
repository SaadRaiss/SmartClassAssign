-- ============================================
-- SmartClassAssign - Script d'initialisation
-- Base de données MySQL
-- ============================================

-- Création de la base de données
CREATE DATABASE IF NOT EXISTS smartclassassign;
USE smartclassassign;

-- ============================================
-- Table: users (authentification)
-- ============================================
DROP TABLE IF EXISTS student_assignments;
DROP TABLE IF EXISTS course_sessions;
DROP TABLE IF EXISTS course_modules;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS class_groups;
DROP TABLE IF EXISTS rooms;
DROP TABLE IF EXISTS teachers;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(60) NOT NULL,
    password_hash VARCHAR(200) NOT NULL,
    role VARCHAR(10) NOT NULL,
    CONSTRAINT uk_user_username UNIQUE (username)
);

-- ============================================
-- Table: teachers (8 professeurs)
-- ============================================
CREATE TABLE teachers (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    matricule VARCHAR(30) NOT NULL,
    nom VARCHAR(80) NOT NULL,
    prenom VARCHAR(80) NOT NULL,
    email VARCHAR(120) NOT NULL,
    departement VARCHAR(80) NOT NULL,
    CONSTRAINT uk_teacher_matricule UNIQUE (matricule),
    CONSTRAINT uk_teacher_email UNIQUE (email)
);

-- ============================================
-- Table: students (étudiants)
-- ============================================
CREATE TABLE students (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    matricule VARCHAR(30) NOT NULL,
    nom VARCHAR(80) NOT NULL,
    prenom VARCHAR(80) NOT NULL,
    email VARCHAR(120) NOT NULL,
    filiere VARCHAR(80) NOT NULL,
    semestre INT NOT NULL,
    CONSTRAINT uk_student_matricule UNIQUE (matricule),
    CONSTRAINT uk_student_email UNIQUE (email)
);

-- ============================================
-- Table: class_groups (groupes de classe)
-- ============================================
CREATE TABLE class_groups (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(40) NOT NULL,
    filiere VARCHAR(80) NOT NULL,
    semestre INT NOT NULL,
    capacite INT NOT NULL,
    CONSTRAINT uk_class_code UNIQUE (code)
);

-- ============================================
-- Table: rooms (salles)
-- ============================================
CREATE TABLE rooms (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(30) NOT NULL,
    batiment VARCHAR(60) NOT NULL,
    capacite INT NOT NULL,
    CONSTRAINT uk_room_code UNIQUE (code)
);

-- ============================================
-- Table: course_modules (modules de cours)
-- ============================================
CREATE TABLE course_modules (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(30) NOT NULL,
    intitule VARCHAR(120) NOT NULL,
    filiere VARCHAR(80) NOT NULL,
    semestre INT NOT NULL,
    volume_horaire INT NOT NULL,
    teacher_id BIGINT,
    CONSTRAINT uk_module_code UNIQUE (code),
    CONSTRAINT fk_module_teacher FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

-- ============================================
-- Table: course_sessions (séances planifiées)
-- ============================================
CREATE TABLE course_sessions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    module_id BIGINT NOT NULL,
    room_id BIGINT NOT NULL,
    day VARCHAR(10) NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    CONSTRAINT fk_session_module FOREIGN KEY (module_id) REFERENCES course_modules(id),
    CONSTRAINT fk_session_room FOREIGN KEY (room_id) REFERENCES rooms(id)
);

-- ============================================
-- Table: student_assignments (affectations)
-- ============================================
CREATE TABLE student_assignments (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    classgroup_id BIGINT NOT NULL,
    CONSTRAINT fk_assign_student FOREIGN KEY (student_id) REFERENCES students(id),
    CONSTRAINT fk_assign_group FOREIGN KEY (classgroup_id) REFERENCES class_groups(id),
    CONSTRAINT uk_assignment_student UNIQUE (student_id)
);

-- ============================================
-- DONNÉES INITIALES
-- ============================================

-- Utilisateurs avec mots de passe hashés en SHA-256
-- admin123 = 240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9
-- chef123 = fa0990ab6f2ecfd562611cedad67152e8c1117f91c22d15094d1e242314243af
-- prof123 = 00624b02e1f9b996a3278f559d5d55313552ad2c0bafc82adfd975c12df61eaf
-- etud123 = 8285f134eeefb1b59dcde5eb4c322e5939f52e053480b9d3757517d3b93e20bb
INSERT INTO users (username, password_hash, role) VALUES
('admin', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 'ADMIN'),
('chef', 'fa0990ab6f2ecfd562611cedad67152e8c1117f91c22d15094d1e242314243af', 'CHEF'),
('prof1', '00624b02e1f9b996a3278f559d5d55313552ad2c0bafc82adfd975c12df61eaf', 'PROFESSEUR'),
('etudiant1', '8285f134eeefb1b59dcde5eb4c322e5939f52e053480b9d3757517d3b93e20bb', 'ETUDIANT');

-- ============================================
-- 8 PROFESSEURS
-- ============================================
-- Le premier professeur a le matricule 'prof1' pour correspondre au compte utilisateur
INSERT INTO teachers (matricule, nom, prenom, email, departement) VALUES
('prof1', 'Benali', 'Mohamed', 'mohamed.benali@univ.ma', 'Intelligence Artificielle'),
('PROF002', 'Alaoui', 'Fatima', 'fatima.alaoui@univ.ma', 'Big Data'),
('PROF003', 'Tazi', 'Ahmed', 'ahmed.tazi@univ.ma', 'Développement Web'),
('PROF004', 'Bennani', 'Khadija', 'khadija.bennani@univ.ma', 'Robotique'),
('PROF005', 'El Mansouri', 'Youssef', 'youssef.elmansouri@univ.ma', 'Cybersécurité'),
('PROF006', 'Chraibi', 'Samira', 'samira.chraibi@univ.ma', 'Intelligence Artificielle'),
('PROF007', 'Fassi', 'Omar', 'omar.fassi@univ.ma', 'Big Data'),
('PROF008', 'Idrissi', 'Amina', 'amina.idrissi@univ.ma', 'Développement Web');

-- ============================================
-- 5 FILIÈRES : AI, BigData, Web, Robotique, Cyber
-- avec GROUPES DE CLASSE
-- ============================================

-- AI - Intelligence Artificielle (26 étudiants)
INSERT INTO class_groups (code, filiere, semestre, capacite) VALUES
('AI-S1-A', 'AI', 1, 30),
('AI-S3-A', 'AI', 3, 28),
('AI-S5-A', 'AI', 5, 25);

-- BigData - Big Data & Analytics (22 étudiants)
INSERT INTO class_groups (code, filiere, semestre, capacite) VALUES
('BIGDATA-S1-A', 'BigData', 1, 28),
('BIGDATA-S3-A', 'BigData', 3, 25),
('BIGDATA-S5-A', 'BigData', 5, 22);

-- Web - Développement Web & Mobile (30 étudiants)
INSERT INTO class_groups (code, filiere, semestre, capacite) VALUES
('WEB-S1-A', 'Web', 1, 35),
('WEB-S1-B', 'Web', 1, 35),
('WEB-S3-A', 'Web', 3, 30);

-- Robotique - Robotique & Systèmes Embarqués (18 étudiants)
INSERT INTO class_groups (code, filiere, semestre, capacite) VALUES
('ROBO-S1-A', 'Robotique', 1, 25),
('ROBO-S3-A', 'Robotique', 3, 22);

-- Cyber - Cybersécurité (24 étudiants)
INSERT INTO class_groups (code, filiere, semestre, capacite) VALUES
('CYBER-S1-A', 'Cyber', 1, 28),
('CYBER-S3-A', 'Cyber', 3, 25),
('CYBER-S5-A', 'Cyber', 5, 22);

-- ============================================
-- SALLES (2 bâtiments x 10 salles)
-- ============================================
INSERT INTO rooms (code, batiment, capacite) VALUES
('A-01', 'Bâtiment A', 35),
('A-02', 'Bâtiment A', 40),
('A-03', 'Bâtiment A', 45),
('A-04', 'Bâtiment A', 50),
('A-05', 'Bâtiment A', 55),
('A-06', 'Bâtiment A', 60),
('A-07', 'Bâtiment A', 30),
('A-08', 'Bâtiment A', 25),
('A-09', 'Bâtiment A', 35),
('A-10', 'Bâtiment A', 40),
('B-01', 'Bâtiment B', 35),
('B-02', 'Bâtiment B', 40),
('B-03', 'Bâtiment B', 45),
('B-04', 'Bâtiment B', 50),
('B-05', 'Bâtiment B', 55),
('B-06', 'Bâtiment B', 60),
('B-07', 'Bâtiment B', 30),
('B-08', 'Bâtiment B', 25),
('B-09', 'Bâtiment B', 35),
('B-10', 'Bâtiment B', 40);

-- ============================================
-- MODULES DE COURS (par filière)
-- ============================================
INSERT INTO course_modules (code, intitule, filiere, semestre, volume_horaire, teacher_id) VALUES
-- AI
('AI101', 'Introduction à l\'IA', 'AI', 1, 60, 1),
('AI102', 'Machine Learning Fondamentaux', 'AI', 1, 50, 6),
('AI201', 'Deep Learning', 'AI', 3, 55, 1),
('AI301', 'NLP & Vision par Ordinateur', 'AI', 5, 50, 6),
-- BigData
('BD101', 'Fondements Big Data', 'BigData', 1, 55, 2),
('BD102', 'Hadoop & Spark', 'BigData', 1, 50, 7),
('BD201', 'Data Mining', 'BigData', 3, 50, 2),
('BD301', 'Real-time Analytics', 'BigData', 5, 45, 7),
-- Web
('WEB101', 'HTML/CSS/JavaScript', 'Web', 1, 60, 3),
('WEB102', 'Backend Development', 'Web', 1, 55, 8),
('WEB201', 'Frameworks Frontend (React/Vue)', 'Web', 3, 50, 3),
-- Robotique
('ROB101', 'Introduction à la Robotique', 'Robotique', 1, 55, 4),
('ROB102', 'Microcontrôleurs & Arduino', 'Robotique', 1, 50, 4),
('ROB201', 'ROS & Systèmes Autonomes', 'Robotique', 3, 55, 4),
-- Cyber
('CYB101', 'Fondements Cybersécurité', 'Cyber', 1, 55, 5),
('CYB102', 'Cryptographie', 'Cyber', 1, 50, 5),
('CYB201', 'Ethical Hacking', 'Cyber', 3, 55, 5),
('CYB301', 'Forensics & Incident Response', 'Cyber', 5, 50, 5);

-- ============================================
-- SÉANCES DE COURS (Planning)
-- ============================================
INSERT INTO course_sessions (module_id, room_id, day, start_time, end_time) VALUES
-- Lundi
(1, 1, 'MONDAY', '08:30:00', '10:30:00'),    -- AI101 - A-01
(5, 2, 'MONDAY', '08:30:00', '10:30:00'),    -- BD101 - A-02
(9, 3, 'MONDAY', '10:45:00', '12:45:00'),    -- WEB101 - A-03
(12, 4, 'MONDAY', '14:00:00', '16:00:00'),   -- ROB101 - A-04
(15, 5, 'MONDAY', '14:00:00', '16:00:00'),   -- CYB101 - A-05
-- Mardi
(2, 1, 'TUESDAY', '08:30:00', '10:30:00'),   -- AI102 - A-01
(6, 2, 'TUESDAY', '08:30:00', '10:30:00'),   -- BD102 - A-02
(10, 3, 'TUESDAY', '10:45:00', '12:45:00'),  -- WEB102 - A-03
(13, 4, 'TUESDAY', '14:00:00', '16:00:00'),  -- ROB102 - A-04
(16, 5, 'TUESDAY', '14:00:00', '16:00:00'),  -- CYB102 - A-05
-- Mercredi
(3, 6, 'WEDNESDAY', '08:30:00', '10:30:00'), -- AI201 - A-06
(7, 7, 'WEDNESDAY', '10:45:00', '12:45:00'), -- BD201 - A-07
(11, 8, 'WEDNESDAY', '14:00:00', '16:00:00'),-- WEB201 - A-08
(14, 9, 'WEDNESDAY', '14:00:00', '16:00:00'),-- ROB201 - A-09
(17, 10, 'WEDNESDAY', '16:15:00', '18:15:00'),-- CYB201 - A-10
-- Jeudi
(4, 11, 'THURSDAY', '08:30:00', '10:30:00'), -- AI301 - B-01
(8, 12, 'THURSDAY', '10:45:00', '12:45:00'), -- BD301 - B-02
(18, 13, 'THURSDAY', '14:00:00', '16:00:00');-- CYB301 - B-03

-- ============================================
-- ÉTUDIANTS (120 étudiants répartis)
-- AI: 26, BigData: 22, Web: 30, Robotique: 18, Cyber: 24
-- ============================================

-- AI - 26 étudiants
-- Le premier étudiant a le matricule 'etudiant1' pour correspondre au compte utilisateur
INSERT INTO students (matricule, nom, prenom, email, filiere, semestre) VALUES
('etudiant1', 'Amrani', 'Yassine', 'yassine.amrani@etu.univ.ma', 'AI', 1),
('STU002', 'Belmkaddem', 'Sara', 'sara.belmkaddem@etu.univ.ma', 'AI', 1),
('STU003', 'Chakir', 'Mehdi', 'mehdi.chakir@etu.univ.ma', 'AI', 1),
('STU004', 'Dahbi', 'Nadia', 'nadia.dahbi@etu.univ.ma', 'AI', 1),
('STU005', 'El Amrani', 'Karim', 'karim.elamrani@etu.univ.ma', 'AI', 1),
('STU006', 'Filali', 'Hajar', 'hajar.filali@etu.univ.ma', 'AI', 1),
('STU007', 'Guessous', 'Amine', 'amine.guessous@etu.univ.ma', 'AI', 1),
('STU008', 'Hajji', 'Imane', 'imane.hajji@etu.univ.ma', 'AI', 1),
('STU009', 'Ibrahimi', 'Rachid', 'rachid.ibrahimi@etu.univ.ma', 'AI', 3),
('STU010', 'Jaafar', 'Laila', 'laila.jaafar@etu.univ.ma', 'AI', 3),
('STU011', 'Kadiri', 'Hamza', 'hamza.kadiri@etu.univ.ma', 'AI', 3),
('STU012', 'Lahlou', 'Salma', 'salma.lahlou@etu.univ.ma', 'AI', 3),
('STU013', 'Mernissi', 'Zakaria', 'zakaria.mernissi@etu.univ.ma', 'AI', 3),
('STU014', 'Naciri', 'Fatima Zahra', 'fatimazahra.naciri@etu.univ.ma', 'AI', 3),
('STU015', 'Ouazzani', 'Soufiane', 'soufiane.ouazzani@etu.univ.ma', 'AI', 3),
('STU016', 'Ait Taleb', 'Meryem', 'meryem.aittaleb@etu.univ.ma', 'AI', 3),
('STU017', 'Qasmi', 'Othmane', 'othmane.qasmi@etu.univ.ma', 'AI', 5),
('STU018', 'Rahmouni', 'Sanaa', 'sanaa.rahmouni@etu.univ.ma', 'AI', 5),
('STU019', 'Saidi', 'Younes', 'younes.saidi@etu.univ.ma', 'AI', 5),
('STU020', 'Tahiri', 'Asmae', 'asmae.tahiri@etu.univ.ma', 'AI', 5),
('STU021', 'Bekkali', 'Hassan', 'hassan.bekkali@etu.univ.ma', 'AI', 5),
('STU022', 'Zouak', 'Nisrine', 'nisrine.zouak@etu.univ.ma', 'AI', 5),
('STU023', 'Haddad', 'Anas', 'anas.haddad@etu.univ.ma', 'AI', 5),
('STU024', 'Kettani', 'Zineb', 'zineb.kettani@etu.univ.ma', 'AI', 5),
('STU025', 'Senhaji', 'Badr', 'badr.senhaji@etu.univ.ma', 'AI', 5),
('STU026', 'Benkirane', 'Houda', 'houda.benkirane@etu.univ.ma', 'AI', 5);

-- BigData - 22 étudiants
INSERT INTO students (matricule, nom, prenom, email, filiere, semestre) VALUES
('STU027', 'Alami', 'Iliass', 'iliass.alami@etu.univ.ma', 'BigData', 1),
('STU028', 'Berrada', 'Ghita', 'ghita.berrada@etu.univ.ma', 'BigData', 1),
('STU029', 'Cherkaoui', 'Mouad', 'mouad.cherkaoui@etu.univ.ma', 'BigData', 1),
('STU030', 'Daoudi', 'Loubna', 'loubna.daoudi@etu.univ.ma', 'BigData', 1),
('STU031', 'El Fakir', 'Ayoub', 'ayoub.elfakir@etu.univ.ma', 'BigData', 1),
('STU032', 'Fikri', 'Rim', 'rim.fikri@etu.univ.ma', 'BigData', 1),
('STU033', 'Gharbaoui', 'Tarik', 'tarik.gharbaoui@etu.univ.ma', 'BigData', 1),
('STU034', 'Hakimi', 'Salwa', 'salwa.hakimi@etu.univ.ma', 'BigData', 3),
('STU035', 'Imrani', 'Adil', 'adil.imrani@etu.univ.ma', 'BigData', 3),
('STU036', 'Jelti', 'Nawal', 'nawal.jelti@etu.univ.ma', 'BigData', 3),
('STU037', 'Kabbaj', 'Sami', 'sami.kabbaj@etu.univ.ma', 'BigData', 3),
('STU038', 'Lmrabet', 'Dounia', 'dounia.lmrabet@etu.univ.ma', 'BigData', 3),
('STU039', 'Marzouki', 'Walid', 'walid.marzouki@etu.univ.ma', 'BigData', 3),
('STU040', 'Naji', 'Lamia', 'lamia.naji@etu.univ.ma', 'BigData', 3),
('STU041', 'Ouahabi', 'Youssef', 'youssef.ouahabi@etu.univ.ma', 'BigData', 5),
('STU042', 'Pelissier', 'Abdellatif', 'abdellatif.pelissier@etu.univ.ma', 'BigData', 5),
('STU043', 'Qorchi', 'Ikram', 'ikram.qorchi@etu.univ.ma', 'BigData', 5),
('STU044', 'Rifai', 'Hamid', 'hamid.rifai@etu.univ.ma', 'BigData', 5),
('STU045', 'Sbai', 'Malika', 'malika.sbai@etu.univ.ma', 'BigData', 5),
('STU046', 'Touzani', 'Oussama', 'oussama.touzani@etu.univ.ma', 'BigData', 5),
('STU047', 'Wazani', 'Leila', 'leila.wazani@etu.univ.ma', 'BigData', 5),
('STU048', 'Yazidi', 'Nabil', 'nabil.yazidi@etu.univ.ma', 'BigData', 5);

-- Web - 30 étudiants
INSERT INTO students (matricule, nom, prenom, email, filiere, semestre) VALUES
('STU049', 'Abouelfaraj', 'Hind', 'hind.abouelfaraj@etu.univ.ma', 'Web', 1),
('STU050', 'Bencheikh', 'Saad', 'saad.bencheikh@etu.univ.ma', 'Web', 1),
('STU051', 'Chaabi', 'Widad', 'widad.chaabi@etu.univ.ma', 'Web', 1),
('STU052', 'Driouech', 'Khalil', 'khalil.driouech@etu.univ.ma', 'Web', 1),
('STU053', 'El Ghazi', 'Oumaima', 'oumaima.elghazi@etu.univ.ma', 'Web', 1),
('STU054', 'Fadili', 'Brahim', 'brahim.fadili@etu.univ.ma', 'Web', 1),
('STU055', 'Guerraoui', 'Safia', 'safia.guerraoui@etu.univ.ma', 'Web', 1),
('STU056', 'Hajjami', 'Mourad', 'mourad.hajjami@etu.univ.ma', 'Web', 1),
('STU057', 'Ibnattia', 'Nour', 'nour.ibnattia@etu.univ.ma', 'Web', 1),
('STU058', 'Jouahri', 'Taha', 'taha.jouahri@etu.univ.ma', 'Web', 1),
('STU059', 'Khalfi', 'Rajae', 'rajae.khalfi@etu.univ.ma', 'Web', 1),
('STU060', 'Lachgar', 'Aymen', 'aymen.lachgar@etu.univ.ma', 'Web', 1),
('STU061', 'Moutaouakil', 'Siham', 'siham.moutaouakil@etu.univ.ma', 'Web', 1),
('STU062', 'Nadir', 'Issam', 'issam.nadir@etu.univ.ma', 'Web', 1),
('STU063', 'Ouladali', 'Chaimae', 'chaimae.ouladali@etu.univ.ma', 'Web', 1),
('STU064', 'Priti', 'Mustapha', 'mustapha.priti@etu.univ.ma', 'Web', 3),
('STU065', 'Raghib', 'Soukaina', 'soukaina.raghib@etu.univ.ma', 'Web', 3),
('STU066', 'Skirej', 'Abdellah', 'abdellah.skirej@etu.univ.ma', 'Web', 3),
('STU067', 'Aboudrar', 'Kawtar', 'kawtar.aboudrar@etu.univ.ma', 'Web', 3),
('STU068', 'Belhadj', 'Yassir', 'yassir.belhadj@etu.univ.ma', 'Web', 3),
('STU069', 'Chami', 'Hanane', 'hanane.chami@etu.univ.ma', 'Web', 3),
('STU070', 'Demnati', 'Simo', 'simo.demnati@etu.univ.ma', 'Web', 3),
('STU071', 'El Alaoui', 'Ibtissam', 'ibtissam.elalaoui@etu.univ.ma', 'Web', 3),
('STU072', 'Fellous', 'Hicham', 'hicham.fellous@etu.univ.ma', 'Web', 3),
('STU073', 'Goumiri', 'Firdaous', 'firdaous.goumiri@etu.univ.ma', 'Web', 3),
('STU074', 'Hassouni', 'Naoufal', 'naoufal.hassouni@etu.univ.ma', 'Web', 3),
('STU075', 'Idali', 'Assia', 'assia.idali@etu.univ.ma', 'Web', 3),
('STU076', 'Jorio', 'Mounir', 'mounir.jorio@etu.univ.ma', 'Web', 3),
('STU077', 'Kamili', 'Hasnae', 'hasnae.kamili@etu.univ.ma', 'Web', 3),
('STU078', 'Laroui', 'Bilal', 'bilal.laroui@etu.univ.ma', 'Web', 3);

-- Robotique - 18 étudiants
INSERT INTO students (matricule, nom, prenom, email, filiere, semestre) VALUES
('STU079', 'Mossadeq', 'Aicha', 'aicha.mossadeq@etu.univ.ma', 'Robotique', 1),
('STU080', 'Najib', 'Faysal', 'faysal.najib@etu.univ.ma', 'Robotique', 1),
('STU081', 'Oukarroum', 'Ilham', 'ilham.oukarroum@etu.univ.ma', 'Robotique', 1),
('STU082', 'Palassy', 'Driss', 'driss.palassy@etu.univ.ma', 'Robotique', 1),
('STU083', 'Qamri', 'Hafsa', 'hafsa.qamri@etu.univ.ma', 'Robotique', 1),
('STU084', 'Ramzi', 'Jamal', 'jamal.ramzi@etu.univ.ma', 'Robotique', 1),
('STU085', 'Sakhi', 'Maha', 'maha.sakhi@etu.univ.ma', 'Robotique', 1),
('STU086', 'Talbi', 'Anass', 'anass.talbi@etu.univ.ma', 'Robotique', 1),
('STU087', 'Ouzri', 'Soumia', 'soumia.ouzri@etu.univ.ma', 'Robotique', 1),
('STU088', 'Valfrid', 'Said', 'said.valfrid@etu.univ.ma', 'Robotique', 3),
('STU089', 'Wahbi', 'Ikram', 'ikram.wahbi@etu.univ.ma', 'Robotique', 3),
('STU090', 'Xiri', 'Mohammed', 'mohammed.xiri@etu.univ.ma', 'Robotique', 3),
('STU091', 'Abbassi', 'Lamiaa', 'lamiaa.abbassi@etu.univ.ma', 'Robotique', 3),
('STU092', 'Benzakour', 'Ismail', 'ismail.benzakour@etu.univ.ma', 'Robotique', 3),
('STU093', 'Choukri', 'Fatima', 'fatima.choukri@etu.univ.ma', 'Robotique', 3),
('STU094', 'Drissi', 'Youssef', 'youssef.drissi@etu.univ.ma', 'Robotique', 3),
('STU095', 'El Baz', 'Wafae', 'wafae.elbaz@etu.univ.ma', 'Robotique', 3),
('STU096', 'Fathi', 'Abderrahim', 'abderrahim.fathi@etu.univ.ma', 'Robotique', 3);

-- Cyber - 24 étudiants
INSERT INTO students (matricule, nom, prenom, email, filiere, semestre) VALUES
('STU097', 'Ghanem', 'Bouchra', 'bouchra.ghanem@etu.univ.ma', 'Cyber', 1),
('STU098', 'Haddaoui', 'Taoufik', 'taoufik.haddaoui@etu.univ.ma', 'Cyber', 1),
('STU099', 'Izem', 'Mariem', 'mariem.izem@etu.univ.ma', 'Cyber', 1),
('STU100', 'Jabri', 'Amine', 'amine.jabri@etu.univ.ma', 'Cyber', 1),
('STU101', 'Karimi', 'Naima', 'naima.karimi@etu.univ.ma', 'Cyber', 1),
('STU102', 'Louardi', 'Rachida', 'rachida.louardi@etu.univ.ma', 'Cyber', 1),
('STU103', 'Mabrouk', 'Abdessalam', 'abdessalam.mabrouk@etu.univ.ma', 'Cyber', 1),
('STU104', 'Nouh', 'Salima', 'salima.nouh@etu.univ.ma', 'Cyber', 1),
('STU105', 'Ouali', 'Fouad', 'fouad.ouali@etu.univ.ma', 'Cyber', 3),
('STU106', 'Qandil', 'Amira', 'amira.qandil@etu.univ.ma', 'Cyber', 3),
('STU107', 'Redouane', 'Hassan', 'hassan.redouane@etu.univ.ma', 'Cyber', 3),
('STU108', 'Sabri', 'Meriem', 'meriem.sabri@etu.univ.ma', 'Cyber', 3),
('STU109', 'Touhami', 'Abdelkader', 'abdelkader.touhami@etu.univ.ma', 'Cyber', 3),
('STU110', 'Umari', 'Souad', 'souad.umari@etu.univ.ma', 'Cyber', 3),
('STU111', 'Vijay', 'Abdelhak', 'abdelhak.vijay@etu.univ.ma', 'Cyber', 3),
('STU112', 'Wakrim', 'Nabila', 'nabila.wakrim@etu.univ.ma', 'Cyber', 3),
('STU113', 'Yaacoubi', 'Tarik', 'tarik.yaacoubi@etu.univ.ma', 'Cyber', 5),
('STU114', 'Zahiri', 'Hayat', 'hayat.zahiri@etu.univ.ma', 'Cyber', 5),
('STU115', 'Aabid', 'Nouredine', 'nouredine.aabid@etu.univ.ma', 'Cyber', 5),
('STU116', 'Bouhadi', 'Latifa', 'latifa.bouhadi@etu.univ.ma', 'Cyber', 5),
('STU117', 'Chrifi', 'Mohamed', 'mohamed.chrifi@etu.univ.ma', 'Cyber', 5),
('STU118', 'Dali', 'Amina', 'amina.dali@etu.univ.ma', 'Cyber', 5),
('STU119', 'El Hani', 'Kamal', 'kamal.elhani@etu.univ.ma', 'Cyber', 5),
('STU120', 'Fadel', 'Soumaya', 'soumaya.fadel@etu.univ.ma', 'Cyber', 5);

-- ============================================
-- Résumé des données
-- ============================================
-- 4 Utilisateurs (admin, chef, prof1, etudiant1)
-- 8 Professeurs
-- 5 Filières: AI, BigData, Web, Robotique, Cyber
-- 120 Étudiants (26 AI, 22 BigData, 30 Web, 18 Robotique, 24 Cyber)
-- 14 Groupes de classe
-- 20 Salles
-- 18 Modules de cours
-- 18 Séances planifiées

