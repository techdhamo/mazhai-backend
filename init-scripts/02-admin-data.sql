-- Mazhai Backend Admin Data
-- This script creates admin users and initial system data

-- Switch to main database
\c mazhai;

-- =============================================
-- ADMIN USERS
-- =============================================

-- Create admin user
INSERT INTO users (id, name, email, current_view, email_verified, is_active) VALUES 
('550e8400-e29b-41d4-a716-446655440001', 'Admin User', 'admin@mazhai.dev', 'TUTOR', TRUE, TRUE)
ON CONFLICT (id) DO NOTHING;

-- Create admin profile
INSERT INTO profiles (id, user_id, education, experience, rating, jobs_completed, bio, location, languages, hourly_rate, availability, skills) VALUES 
('550e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', 
'M.S. Computer Science, Stanford University', 
'10+ years of experience in full-stack development, system architecture, and team leadership. Expert in React Native, Java, Python, and cloud technologies.', 
5.0, 1000, 
'System administrator and platform architect. Responsible for maintaining the Mazhai platform and ensuring optimal performance.', 
'San Francisco, CA', 
'["English", "Spanish", "Mandarin"]', 
150.00, 
'FULL_TIME', 
'["React Native", "Java", "Spring Boot", "PostgreSQL", "Redis", "Docker", "Kubernetes", "AWS", "Python", "Node.js"]')
ON CONFLICT (id) DO NOTHING;

-- Update user with profile reference
UPDATE users SET profile_id = '550e8400-e29b-41d4-a716-446655440002' WHERE id = '550e8400-e29b-41d4-a716-446655440001';

-- Create support admin user
INSERT INTO users (id, name, email, current_view, email_verified, is_active) VALUES 
('550e8400-e29b-41d4-a716-446655440003', 'Support Team', 'support@mazhai.dev', 'TUTOR', TRUE, TRUE)
ON CONFLICT (id) DO NOTHING;

-- Create support admin profile
INSERT INTO profiles (id, user_id, education, experience, rating, jobs_completed, bio, location, languages, hourly_rate, availability, skills) VALUES 
('550e8400-e29b-41d4-a716-446655440004', '550e8400-e29b-41d4-a716-446655440003', 
'B.S. Computer Science, MIT', 
'5+ years of experience in customer support and user assistance. Specialized in helping users navigate the platform and resolve issues.', 
4.8, 500, 
'Customer support specialist dedicated to helping users have the best experience on Mazhai. Available 24/7 for critical issues.', 
'Remote', 
'["English", "French", "German"]', 
75.00, 
'FULL_TIME', 
'["Customer Support", "User Experience", "Platform Navigation", "Troubleshooting", "Communication"]')
ON CONFLICT (id) DO NOTHING;

-- Update support user with profile reference
UPDATE users SET profile_id = '550e8400-e29b-41d4-a716-446655440004' WHERE id = '550e8400-e29b-41d4-a716-446655440003';

-- =============================================
-- SYSTEM WALLET FOR ADMIN
-- =============================================

-- Switch to wallet database
\c mazhai_wallets;

-- Create admin wallet
INSERT INTO wallets (id, user_id, balance, currency, is_active) VALUES 
('550e8400-e29b-41d4-a716-446655440005', '550e8400-e29b-41d4-a716-446655440001', 10000.00, 'COINS', TRUE)
ON CONFLICT (id) DO NOTHING;

-- Create support wallet
INSERT INTO wallets (id, user_id, balance, currency, is_active) VALUES 
('550e8400-e29b-41d4-a716-446655440006', '550e8400-e29b-41d4-a716-446655440003', 5000.00, 'COINS', TRUE)
ON CONFLICT (id) DO NOTHING;

-- Update main user records with wallet references
\c mazhai;
UPDATE users SET wallet_id = '550e8400-e29b-41d4-a716-446655440005' WHERE id = '550e8400-e29b-41d4-a716-446655440001';
UPDATE users SET wallet_id = '550e8400-e29b-41d4-a716-446655440006' WHERE id = '550e8400-e29b-41d4-a716-446655440003';

-- =============================================
-- ADMIN TRANSACTIONS (Initial funding)
-- =============================================

\c mazhai_wallets;

-- Add initial funding transactions for admin
INSERT INTO transactions (id, wallet_id, amount, type, description, reference_id, reference_type, status) VALUES 
('550e8400-e29b-41d4-a716-446655440007', '550e8400-e29b-41d4-a716-446655440005', 10000.00, 'BONUS', 'Initial admin wallet funding', '550e8400-e29b-41d4-a716-446655440001', 'USER', 'COMPLETED'),
('550e8400-e29b-41d4-a716-446655440008', '550e8400-e29b-41d4-a716-446655440006', 5000.00, 'BONUS', 'Initial support wallet funding', '550e8400-e29b-41d4-a716-446655440003', 'USER', 'COMPLETED')
ON CONFLICT (id) DO NOTHING;

-- =============================================
-- SAMPLE ADMIN ASSIGNMENTS (for testing)
-- =============================================

\c mazhai_assignments;

-- Create sample assignments posted by admin
INSERT INTO assignments (id, title, description, deadline, status, required_skills, budget, posted_by, complexity) VALUES 
('550e8400-e29b-41d4-a716-446655440009', 'Platform Security Audit', 'Comprehensive security audit of the Mazhai platform including penetration testing, vulnerability assessment, and security recommendations.', '2024-12-31 23:59:59+00', 'POSTED', '["Cybersecurity", "Penetration Testing", "Security Auditing", "Risk Assessment"]', 500.00, '550e8400-e29b-41d4-a716-446655440001', 'HIGH'),
('550e8400-e29b-41d4-a716-446655440010', 'UI/UX Design Review', 'Review and improve the user interface and user experience of the Mazhai mobile app. Create design guidelines and implement improvements.', '2024-12-15 23:59:59+00', 'POSTED', '["UI/UX Design", "Figma", "React Native", "User Research", "Design Systems"]', 300.00, '550e8400-e29b-41d4-a716-446655440001', 'MEDIUM'),
('550e8400-e29b-41d4-a716-446655440011', 'Performance Optimization', 'Optimize the performance of the Mazhai backend services. Improve response times, reduce latency, and enhance scalability.', '2024-12-20 23:59:59+00', 'POSTED', '["Java", "Spring Boot", "Performance Tuning", "Virtual Threads", "GraalVM", "Redis"]', 400.00, '550e8400-e29b-41d4-a716-446655440001', 'HIGH')
ON CONFLICT (id) DO NOTHING;

-- =============================================
-- ADMIN NOTIFICATIONS
-- =============================================

\c mazhai_notifications;

-- Create system notifications for admin
INSERT INTO notifications (id, user_id, title, message, type, category, status, data) VALUES 
('550e8400-e29b-41d4-a716-446655440012', '550e8400-e29b-41d4-a716-446655440001', 'System Initialized', 'Mazhai backend system has been successfully initialized with all services running.', 'IN_APP', 'SYSTEM', 'READ', '{"event": "system_init", "timestamp": "2024-03-29T00:00:00Z"}'),
('550e8400-e29b-41d4-a716-446655440013', '550e8400-e29b-41d4-a716-446655440003', 'Support Account Ready', 'Your support account has been created and is ready to assist users.', 'IN_APP', 'SYSTEM', 'READ', '{"event": "support_ready", "timestamp": "2024-03-29T00:00:00Z"}')
ON CONFLICT (id) DO NOTHING;

-- Email logs for admin notifications
INSERT INTO email_logs (id, notification_id, to_email, subject, template_name, status, sent_at) VALUES 
('550e8400-e29b-41d4-a716-446655440014', '550e8400-e29b-41d4-a716-446655440012', 'admin@mazhai.dev', 'Welcome to Mazhai Admin Console', 'welcome', 'SENT', '2024-03-29T00:00:00Z'),
('550e8400-e29b-41d4-a716-446655440015', '550e8400-e29b-41d4-a716-446655440013', 'support@mazhai.dev', 'Mazhai Support Account Activated', 'welcome', 'SENT', '2024-03-29T00:00:00Z')
ON CONFLICT (id) DO NOTHING;

COMMIT;
