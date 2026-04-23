-- Mazhai Backend Test Data
-- This script creates comprehensive test data for development and testing

-- Switch to main database
\c mazhai;

-- =============================================
-- TEST USERS (LEARNERS & TUTORS)
-- =============================================

-- Test Learners
INSERT INTO users (id, name, email, current_view, email_verified, is_active) VALUES 
('550e8400-e29b-41d4-a716-446655440100', 'Alex Johnson', 'alex.johnson@test.com', 'LEARNER', TRUE, TRUE),
('550e8400-e29b-41d4-a716-446655440101', 'Sarah Williams', 'sarah.williams@test.com', 'LEARNER', TRUE, TRUE),
('550e8400-e29b-41d4-a716-446655440102', 'Michael Brown', 'michael.brown@test.com', 'LEARNER', TRUE, TRUE),
('550e8400-e29b-41d4-a716-446655440103', 'Emma Davis', 'emma.davis@test.com', 'LEARNER', TRUE, TRUE),
('550e8400-e29b-41d4-a716-446655440104', 'James Wilson', 'james.wilson@test.com', 'LEARNER', TRUE, TRUE)
ON CONFLICT (id) DO NOTHING;

-- Test Tutors
INSERT INTO users (id, name, email, current_view, email_verified, is_active) VALUES 
('550e8400-e29b-41d4-a716-446655440200', 'Dr. Robert Chen', 'robert.chen@test.com', 'TUTOR', TRUE, TRUE),
('550e8400-e29b-41d4-a716-446655440201', 'Prof. Maria Garcia', 'maria.garcia@test.com', 'TUTOR', TRUE, TRUE),
('550e8400-e29b-41d4-a716-446655440202', 'David Lee', 'david.lee@test.com', 'TUTOR', TRUE, TRUE),
('550e8400-e29b-41d4-a716-446655440203', 'Lisa Anderson', 'lisa.anderson@test.com', 'TUTOR', TRUE, TRUE),
('550e8400-e29b-41d4-a716-446655440204', 'Dr. James Taylor', 'james.taylor@test.com', 'TUTOR', TRUE, TRUE)
ON CONFLICT (id) DO NOTHING;

-- =============================================
-- TEST PROFILES
-- =============================================

-- Learner Profiles
INSERT INTO profiles (id, user_id, education, experience, rating, jobs_completed, bio, location, languages, hourly_rate, availability, skills) VALUES 
('550e8400-e29b-41d4-a716-446655440105', '550e8400-e29b-41d4-a716-446655440100', 
'B.S. Computer Science, UC Berkeley', 
'2 years of experience in mobile app development. Currently working on React Native projects and looking to improve skills.', 
0.0, 0, 
'Computer science graduate passionate about mobile development. Learning React Native and looking for expert guidance.', 
'San Francisco, CA', 
'["English"]', 
0.00, 
'PART_TIME', 
'["React Native", "JavaScript", "CSS", "HTML"]'),

('550e8400-e29b-41d4-a716-446655440106', '550e8400-e29b-41d4-a716-446655440101', 
'B.A. Graphic Design, Parsons School of Design', 
'3 years of experience in UI/UX design. Recently transitioned to digital product design and need help with technical aspects.', 
0.0, 0, 
'Graphic designer moving into digital product design. Need help with React Native and mobile app development.', 
'New York, NY', 
'["English", "Spanish"]', 
0.00, 
'FULL_TIME', 
'["UI Design", "UX Research", "Figma", "Adobe Creative Suite"]'),

('550e8400-e29b-41d4-a716-446655440107', '550e8400-e29b-41d4-a716-446655440102', 
'M.S. Data Science, Stanford University', 
'1 year of experience in data analysis. Working on machine learning projects and need help with deployment.', 
0.0, 0, 
'Data scientist looking to improve software engineering skills and deploy ML models.', 
'Seattle, WA', 
'["English", "Mandarin"]', 
0.00, 
'PART_TIME', 
'["Python", "TensorFlow", "Pandas", "Machine Learning"]'),

('550e8400-e29b-41d4-a716-446655440108', '550e8400-e29b-41d4-a716-446655440103', 
'B.S. Marketing, University of Texas', 
'4 years of digital marketing experience. Building a mobile app for my startup and need technical help.', 
0.0, 0, 
'Digital marketer turned entrepreneur. Building a mobile app and need help with React Native development.', 
'Austin, TX', 
'["English"]', 
0.00, 
'PART_TIME', 
'["Digital Marketing", "SEO", "Content Strategy", "Analytics"]'),

('550e8400-e29b-41d4-a716-446655440109', '550e8400-e29b-41d4-a716-446655440104', 
'M.B.A. Harvard Business School', 
'5 years of product management experience. Learning to code to better understand technical aspects of products.', 
0.0, 0, 
'Product manager learning to code. Want to build technical skills to work better with engineering teams.', 
'Boston, MA', 
'["English", "French"]', 
0.00, 
'PART_TIME', 
'["Product Management", "Strategy", "Analytics", "Leadership"]')
ON CONFLICT (id) DO NOTHING;

-- Tutor Profiles
INSERT INTO profiles (id, user_id, education, experience, rating, jobs_completed, bio, location, languages, hourly_rate, availability, skills) VALUES 
('550e8400-e29b-41d4-a716-446655440205', '550e8400-e29b-41d4-a716-446655440200', 
'Ph.D. Computer Science, MIT', 
'15+ years of experience in software development and teaching. Expert in React Native, Java, and system architecture.', 
4.9, 250, 
'Computer science professor and industry consultant. Passionate about teaching and helping students solve complex problems.', 
'Cambridge, MA', 
'["English", "Spanish", "Mandarin"]', 
200.00, 
'FULL_TIME', 
'["React Native", "Java", "Spring Boot", "System Architecture", "Teaching", "Mentoring"]'),

('550e8400-e29b-41d4-a716-446655440206', '550e8400-e29b-41d4-a716-446655440201', 
'M.S. Computer Science, Carnegie Mellon', 
'12+ years of experience in full-stack development. Specialized in React Native and mobile app performance optimization.', 
4.8, 180, 
'Full-stack developer with expertise in mobile technologies. Love helping students build production-ready applications.', 
'Pittsburgh, PA', 
'["English", "Portuguese"]', 
175.00, 
'FULL_TIME', 
'["React Native", "JavaScript", "TypeScript", "Performance Optimization", "Mobile Development"]'),

('550e8400-e29b-41d4-a716-446655440207', '550e8400-e29b-41d4-a716-446655440202', 
'B.S. Computer Science, UC Berkeley', 
'8+ years of experience in frontend development. Expert in React, React Native, and modern JavaScript frameworks.', 
4.7, 150, 
'Frontend specialist focused on creating beautiful and performant user interfaces. Enjoy teaching best practices.', 
'San Francisco, CA', 
'["English", "Korean"]', 
150.00, 
'FULL_TIME', 
'["React", "React Native", "JavaScript", "TypeScript", "CSS", "UI/UX"]'),

('550e8400-e29b-41d4-a716-446655440208', '550e8400-e29b-41d4-a716-446655440203', 
'M.S. Human-Computer Interaction, University of Washington', 
'10+ years of experience in UX/UI design and research. Specialized in mobile app design and user experience.', 
4.9, 200, 
'UX designer and researcher passionate about creating intuitive mobile experiences. Love teaching design principles.', 
'Seattle, WA', 
'["English", "Japanese"]', 
160.00, 
'PART_TIME', 
'["UX Design", "UI Design", "User Research", "Figma", "Prototyping", "Mobile Design"]'),

('550e8400-e29b-41d4-a716-446655440209', '550e8400-e29b-41d4-a716-446655440204', 
'Ph.D. Mathematics, Princeton University', 
'20+ years of experience in teaching and algorithm development. Expert in data structures and algorithms.', 
4.6, 300, 
'Mathematics professor and algorithm expert. Love helping students understand complex concepts and solve problems.', 
'Princeton, NJ', 
'["English", "German", "French"]', 
180.00, 
'PART_TIME', 
'["Algorithms", "Data Structures", "Mathematics", "Problem Solving", "Teaching"])
ON CONFLICT (id) DO NOTHING;

-- Update users with profile references
UPDATE users SET profile_id = '550e8400-e29b-41d4-a716-446655440105' WHERE id = '550e8400-e29b-41d4-a716-446655440100';
UPDATE users SET profile_id = '550e8400-e29b-41d4-a716-446655440106' WHERE id = '550e8400-e29b-41d4-a716-446655440101';
UPDATE users SET profile_id = '550e8400-e29b-41d4-a716-446655440107' WHERE id = '550e8400-e29b-41d4-a716-446655440102';
UPDATE users SET profile_id = '550e8400-e29b-41d4-a716-446655440108' WHERE id = '550e8400-e29b-41d4-a716-446655440103';
UPDATE users SET profile_id = '550e8400-e29b-41d4-a716-446655440109' WHERE id = '550e8400-e29b-41d4-a716-446655440104';

UPDATE users SET profile_id = '550e8400-e29b-41d4-a716-446655440205' WHERE id = '550e8400-e29b-41d4-a716-446655440200';
UPDATE users SET profile_id = '550e8400-e29b-41d4-a716-446655440206' WHERE id = '550e8400-e29b-41d4-a716-446655440201';
UPDATE users SET profile_id = '550e8400-e29b-41d4-a716-446655440207' WHERE id = '550e8400-e29b-41d4-a716-446655440202';
UPDATE users SET profile_id = '550e8400-e29b-41d4-a716-446655440208' WHERE id = '550e8400-e29b-41d4-a716-446655440203';
UPDATE users SET profile_id = '550e8400-e29b-41d4-a716-446655440209' WHERE id = '550e8400-e29b-41d4-a716-446655440204';

-- =============================================
-- TEST WALLETS
-- =============================================

\c mazhai_wallets;

-- Create learner wallets
INSERT INTO wallets (id, user_id, balance, currency, is_active) VALUES 
('550e8400-e29b-41d4-a716-446655440300', '550e8400-e29b-41d4-a716-446655440100', 200.00, 'COINS', TRUE),
('550e8400-e29b-41d4-a716-446655440301', '550e8400-e29b-41d4-a716-446655440101', 150.00, 'COINS', TRUE),
('550e8400-e29b-41d4-a716-446655440302', '550e8400-e29b-41d4-a716-446655440102', 300.00, 'COINS', TRUE),
('550e8400-e29b-41d4-a716-446655440303', '550e8400-e29b-41d4-a716-446655440103', 250.00, 'COINS', TRUE),
('550e8400-e29b-41d4-a716-446655440304', '550e8400-e29b-41d4-a716-446655440104', 180.00, 'COINS', TRUE)
ON CONFLICT (id) DO NOTHING;

-- Create tutor wallets
INSERT INTO wallets (id, user_id, balance, currency, is_active) VALUES 
('550e8400-e29b-41d4-a716-446655440305', '550e8400-e29b-41d4-a716-446655440200', 1500.00, 'COINS', TRUE),
('550e8400-e29b-41d4-a716-446655440306', '550e8400-e29b-41d4-a716-446655440201', 1200.00, 'COINS', TRUE),
('550e8400-e29b-41d4-a716-446655440307', '550e8400-e29b-41d4-a716-446655440202', 800.00, 'COINS', TRUE),
('550e8400-e29b-41d4-a716-446655440308', '550e8400-e29b-41d4-a716-446655440203', 1000.00, 'COINS', TRUE),
('550e8400-e29b-41d4-a716-446655440309', '550e8400-e29b-41d4-a716-446655440204', 900.00, 'COINS', TRUE)
ON CONFLICT (id) DO NOTHING;

-- Update main user records with wallet references
\c mazhai;
UPDATE users SET wallet_id = '550e8400-e29b-41d4-a716-446655440300' WHERE id = '550e8400-e29b-41d4-a716-446655440100';
UPDATE users SET wallet_id = '550e8400-e29b-41d4-a716-446655440301' WHERE id = '550e8400-e29b-41d4-a716-446655440101';
UPDATE users SET wallet_id = '550e8400-e29b-41d4-a716-446655440302' WHERE id = '550e8400-e29b-41d4-a716-446655440102';
UPDATE users SET wallet_id = '550e8400-e29b-41d4-a716-446655440303' WHERE id = '550e8400-e29b-41d4-a716-446655440103';
UPDATE users SET wallet_id = '550e8400-e29b-41d4-a716-446655440304' WHERE id = '550e8400-e29b-41d4-a716-446655440104';

UPDATE users SET wallet_id = '550e8400-e29b-41d4-a716-446655440305' WHERE id = '550e8400-e29b-41d4-a716-446655440200';
UPDATE users SET wallet_id = '550e8400-e29b-41d4-a716-446655440306' WHERE id = '550e8400-e29b-41d4-a716-446655440201';
UPDATE users SET wallet_id = '550e8400-e29b-41d4-a716-446655440307' WHERE id = '550e8400-e29b-41d4-a716-446655440202';
UPDATE users SET wallet_id = '550e8400-e29b-41d4-a716-446655440308' WHERE id = '550e8400-e29b-41d4-a716-446655440203';
UPDATE users SET wallet_id = '550e8400-e29b-41d4-a716-446655440309' WHERE id = '550e8400-e29b-41d4-a716-446655440204';

-- =============================================
-- TEST TRANSACTIONS
-- =============================================

\c mazhai_wallets;

-- Add initial funding transactions for test users
INSERT INTO transactions (id, wallet_id, amount, type, description, reference_id, reference_type, status) VALUES 
('550e8400-e29b-41d4-a716-446655440310', '550e8400-e29b-41d4-a716-446655440300', 200.00, 'BONUS', 'Welcome bonus for new learner', '550e8400-e29b-41d4-a716-446655440100', 'USER', 'COMPLETED'),
('550e8400-e29b-41d4-a716-446655440311', '550e8400-e29b-41d4-a716-446655440301', 150.00, 'BONUS', 'Welcome bonus for new learner', '550e8400-e29b-41d4-a716-446655440101', 'USER', 'COMPLETED'),
('550e8400-e29b-41d4-a716-446655440312', '550e8400-e29b-41d4-a716-446655440302', 300.00, 'BONUS', 'Welcome bonus for new learner', '550e8400-e29b-41d4-a716-446655440102', 'USER', 'COMPLETED'),
('550e8400-e29b-41d4-a716-446655440313', '550e8400-e29b-41d4-a716-446655440303', 250.00, 'BONUS', 'Welcome bonus for new learner', '550e8400-e29b-41d4-a716-446655440103', 'USER', 'COMPLETED'),
('550e8400-e29b-41d4-a716-446655440314', '550e8400-e29b-41d4-a716-446655440304', 180.00, 'BONUS', 'Welcome bonus for new learner', '550e8400-e29b-41d4-a716-446655440104', 'USER', 'COMPLETED'),

('550e8400-e29b-41d4-a716-446655440315', '550e8400-e29b-41d4-a716-446655440305', 1500.00, 'BONUS', 'Welcome bonus for expert tutor', '550e8400-e29b-41d4-a716-446655440200', 'USER', 'COMPLETED'),
('550e8400-e29b-41d4-a716-446655440316', '550e8400-e29b-41d4-a716-446655440306', 1200.00, 'BONUS', 'Welcome bonus for expert tutor', '550e8400-e29b-41d4-a716-446655440201', 'USER', 'COMPLETED'),
('550e8400-e29b-41d4-a716-446655440317', '550e8400-e29b-41d4-a716-446655440307', 800.00, 'BONUS', 'Welcome bonus for expert tutor', '550e8400-e29b-41d4-a716-446655440202', 'USER', 'COMPLETED'),
('550e8400-e29b-41d4-a716-446655440318', '550e8400-e29b-41d4-a716-446655440308', 1000.00, 'BONUS', 'Welcome bonus for expert tutor', '550e8400-e29b-41d4-a716-446655440203', 'USER', 'COMPLETED'),
('550e8400-e29b-41d4-a716-446655440319', '550e8400-e29b-41d4-a716-446655440309', 900.00, 'BONUS', 'Welcome bonus for expert tutor', '550e8400-e29b-41d4-a716-446655440204', 'USER', 'COMPLETED')
ON CONFLICT (id) DO NOTHING;

-- =============================================
-- TEST ASSIGNMENTS
-- =============================================

\c mazhai_assignments;

-- Create test assignments posted by learners
INSERT INTO assignments (id, title, description, deadline, status, required_skills, budget, posted_by, complexity) VALUES 
('550e8400-e29b-41d4-a716-446655440400', 'React Native Navigation Help', 'I need help implementing complex navigation patterns in my React Native app. Currently having issues with nested navigators and state management.', '2024-12-15 23:59:59+00', 'POSTED', '["React Native", "TypeScript", "Navigation", "State Management"]', 120.00, '550e8400-e29b-41d4-a716-446655440100', 'MEDIUM'),

('550e8400-e29b-41d4-a716-446655440401', 'Mobile App UI Design Review', 'Looking for an expert to review and improve the UI design of my mobile app. Need help with color schemes, typography, and overall user experience.', '2024-12-20 23:59:59+00', 'POSTED', '["UI Design", "UX Design", "Mobile Design", "Figma"]', 150.00, '550e8400-e29b-41d4-a716-446655440101', 'MEDIUM'),

('550e8400-e29b-41d4-a716-446655440402', 'Machine Learning Model Deployment', 'Need help deploying a TensorFlow model to production. Looking for someone with experience in ML Ops and cloud deployment.', '2024-12-25 23:59:59+00', 'POSTED', '["Machine Learning", "Python", "TensorFlow", "AWS", "Docker"]', 200.00, '550e8400-e29b-41d4-a716-446655440102', 'HIGH'),

('550e8400-e29b-41d4-a716-446655440403', 'React Performance Optimization', 'My React app is running slow and need help optimizing performance. Looking for someone expert in React optimization techniques.', '2024-12-18 23:59:59+00', 'POSTED', '["React", "JavaScript", "Performance", "Optimization"]', 100.00, '550e8400-e29b-41d4-a716-446655440103', 'MEDIUM'),

('550e8400-e29b-41d4-a716-446655440404', 'API Integration Help', 'Need help integrating third-party APIs into my mobile app. Looking for someone with REST API and authentication experience.', '2024-12-22 23:59:59+00', 'POSTED', '["API Integration", "REST", "Authentication", "React Native"]', 80.00, '550e8400-e29b-41d4-a716-446655440104', 'LOW'),

('550e8400-e29b-41d4-a716-446655440405', 'TypeScript Migration', 'Want to migrate my JavaScript project to TypeScript. Need help with type definitions and best practices.', '2024-12-28 23:59:59+00', 'POSTED', '["TypeScript", "JavaScript", "Migration"]', 90.00, '550e8400-e29b-41d4-a716-446655440100', 'MEDIUM'),

('550e8400-e29b-41d4-a716-446655440406', 'Database Design Consultation', 'Need help designing database schema for a new application. Looking for someone with PostgreSQL and database design experience.', '2024-12-30 23:59:59+00', 'POSTED', '["Database Design", "PostgreSQL", "SQL", "Architecture"]', 160.00, '550e8400-e29b-41d4-a716-446655440101', 'HIGH'),

('550e8400-e29b-41d4-a716-446655440407', 'Mobile App Testing Strategy', 'Need help creating a comprehensive testing strategy for my mobile app. Looking for someone with unit testing and integration testing experience.', '2024-12-16 23:59:59+00', 'POSTED', '["Testing", "Unit Testing", "Integration Testing", "React Native"]', 110.00, '550e8400-e29b-41d4-a716-446655440102', 'MEDIUM')
ON CONFLICT (id) DO NOTHING;

-- =============================================
-- TEST ASSIGNMENT APPLICATIONS
-- =============================================

-- Create test applications for assignments
INSERT INTO assignment_applications (id, assignment_id, tutor_id, proposal, proposed_price, estimated_hours, status) VALUES 
('550e8400-e29b-41d4-a716-446655440500', '550e8400-e29b-41d4-a716-446655440400', '550e8400-e29b-41d4-a716-446655440200', 'I have extensive experience with React Native navigation and can help you implement complex nested navigators with proper state management. I\'ll provide best practices and optimize your navigation structure.', 130.00, 8, 'ACCEPTED'),

('550e8400-e29b-41d4-a716-446655440501', '550e8400-e29b-41d4-a716-446655440400', '550e8400-e29b-41d4-a716-446655440201', 'I specialize in React Native performance and can help you with navigation optimization. I\'ll review your current setup and provide improvements.', 125.00, 7, 'PENDING'),

('550e8400-e29b-41d4-a716-446655440502', '550e8400-e29b-41d4-a716-446655440401', '550e8400-e29b-41d4-a716-446655440203', 'As a UX design expert, I can review your mobile app design and provide comprehensive feedback on UI, UX, and user experience. I\'ll help you create a more intuitive and engaging interface.', 160.00, 10, 'ACCEPTED'),

('550e8400-e29b-41d4-a716-446655440503', '550e8400-e29b-41d4-a716-446655440402', '550e8400-e29b-41d4-a716-446655440200', 'I have extensive experience with ML deployment and can help you deploy your TensorFlow model to production. I\'ll set up the infrastructure and ensure scalability.', 220.00, 12, 'PENDING'),

('550e8400-e29b-41d4-a716-446655440504', '550e8400-e29b-41d4-a716-446655440402', '550e8400-e29b-41d4-a716-446655440204', 'As a mathematics and algorithm expert, I can help you optimize your ML model and deployment strategy. I\'ll focus on performance and efficiency.', 210.00, 10, 'PENDING'),

('550e8400-e29b-41d4-a716-446655440505', '550e8400-e29b-41d4-a716-446655440403', '550e8400-e29b-41d4-a716-446655440202', 'I specialize in React performance optimization and can help you identify and fix performance bottlenecks in your app.', 110.00, 6, 'ACCEPTED'),

('550e8400-e29b-41d4-a716-446655440506', '550e8400-e29b-41d4-a716-446655440404', '550e8400-e29b-41d4-a716-446655440201', 'I have extensive experience with API integration and authentication. I can help you integrate third-party APIs securely and efficiently.', 85.00, 5, 'PENDING'),

('550e8400-e29b-41d4-a716-446655440507', '550e8400-e29b-41d4-a716-446655440405', '550e8400-e29b-41d4-a716-446655440202', 'I\'ve helped many teams migrate from JavaScript to TypeScript. I can guide you through the process and ensure you follow best practices.', 95.00, 7, 'ACCEPTED')
ON CONFLICT (id) DO NOTHING;

-- Update some assignments to ASSIGNED status
UPDATE assignments SET assigned_to = '550e8400-e29b-41d4-a716-446655440200', status = 'ASSIGNED', updated_at = '2024-03-29 12:00:00+00' WHERE id = '550e8400-e29b-41d4-a716-446655440400';
UPDATE assignments SET assigned_to = '550e8400-e29b-41d4-a716-446655440203', status = 'ASSIGNED', updated_at = '2024-03-29 12:00:00+00' WHERE id = '550e8400-e29b-41d4-a716-446655440401';
UPDATE assignments SET assigned_to = '550e8400-e29b-41d4-a716-446655440202', status = 'ASSIGNED', updated_at = '2024-03-29 12:00:00+00' WHERE id = '550e8400-e29b-41d4-a716-446655440403';
UPDATE assignments SET assigned_to = '550e8400-e29b-41d4-a716-446655440202', status = 'ASSIGNED', updated_at = '2024-03-29 12:00:00+00' WHERE id = '550e8400-e29b-41d4-a716-446655440405';

-- =============================================
-- TEST NOTIFICATIONS
-- =============================================

\c mazhai_notifications;

-- Create test notifications
INSERT INTO notifications (id, user_id, title, message, type, category, status, data) VALUES 
('550e8400-e29b-41d4-a716-446655440600', '550e8400-e29b-41d4-a716-446655440100', 'Assignment Application Received', 'Dr. Robert Chen has applied to your React Native Navigation assignment.', 'IN_APP', 'ASSIGNMENT', 'READ', '{"assignment_id": "550e8400-e29b-41d4-a716-446655440400", "tutor_id": "550e8400-e29b-41d4-a716-446655440200"}'),

('550e8400-e29b-41d4-a716-446655440601', '550e8400-e29b-41d4-a716-446655440200', 'Assignment Assigned', 'You have been assigned to the React Native Navigation assignment.', 'IN_APP', 'ASSIGNMENT', 'READ', '{"assignment_id": "550e8400-e29b-41d4-a716-446655440400", "learner_id": "550e8400-e29b-41d4-a716-446655440100"}'),

('550e8400-e29b-41d4-a716-446655440602', '550e8400-e29b-41d4-a716-446655440101', 'Assignment Application Received', 'Lisa Anderson has applied to your Mobile App UI Design Review assignment.', 'IN_APP', 'ASSIGNMENT', 'READ', '{"assignment_id": "550e8400-e29b-41d4-a716-446655440401", "tutor_id": "550e8400-e29b-41d4-a716-446655440203"}'),

('550e8400-e29b-41d4-a716-446655440603', '550e8400-e29b-41d4-a716-446655440203', 'Assignment Assigned', 'You have been assigned to the Mobile App UI Design Review assignment.', 'IN_APP', 'ASSIGNMENT', 'READ', '{"assignment_id": "550e8400-e29b-41d4-a716-446655440401", "learner_id": "550e8400-e29b-41d4-a716-446655440101"}'),

('550e8400-e29b-41d4-a716-446655440604', '550e8400-e29b-41d4-a716-446655440100', 'Wallet Transaction', '120 coins have been deducted from your wallet for assignment payment.', 'IN_APP', 'PAYMENT', 'READ', '{"amount": 120, "type": "SPEND", "assignment_id": "550e8400-e29b-41d4-a716-446655440400"}'),

('550e8400-e29b-41d4-a716-446655440605', '550e8400-e29b-41d4-a716-446655440200', 'Wallet Transaction', '117 coins have been added to your wallet for completed assignment.', 'IN_APP', 'PAYMENT', 'READ', '{"amount": 117, "type": "EARN", "assignment_id": "550e8400-e29b-41d4-a716-446655440400"}')
ON CONFLICT (id) DO NOTHING;

-- Email logs for test notifications
INSERT INTO email_logs (id, notification_id, to_email, subject, template_name, status, sent_at) VALUES 
('550e8400-e29b-41d4-a716-446655440606', '550e8400-e29b-41d4-a716-446655440600', 'alex.johnson@test.com', 'Assignment Application Received', 'assignment-created', 'SENT', '2024-03-29 10:00:00Z'),
('550e8400-e29b-41d4-a716-446655440607', '550e8400-e29b-41d4-a716-446655440601', 'robert.chen@test.com', 'Assignment Assigned', 'assignment-assigned', 'SENT', '2024-03-29 10:00:00Z'),
('550e8400-e29b-41d4-a716-446655440608', '550e8400-e29b-41d4-a716-446655440604', 'alex.johnson@test.com', 'Payment Processed', 'payment-processed', 'SENT', '2024-03-29 11:00:00Z'),
('550e8400-e29b-41d4-a716-446655440609', '550e8400-e29b-41d4-a716-446655440605', 'robert.chen@test.com', 'Payment Processed', 'payment-processed', 'SENT', '2024-03-29 11:00:00Z')
ON CONFLICT (id) DO NOTHING;

COMMIT;
