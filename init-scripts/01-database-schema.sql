-- Mazhai Backend Database Schema
-- This script creates the complete database structure for all services

-- Create database if not exists
CREATE DATABASE IF NOT EXISTS mazhai_notifications;
CREATE DATABASE IF NOT EXISTS mazhai_assignments;
CREATE DATABASE IF NOT EXISTS mazhai_wallets;

-- Use main database
\c mazhai;

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- =============================================
-- USER SERVICE TABLES
-- =============================================

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    current_view VARCHAR(20) NOT NULL CHECK (current_view IN ('LEARNER', 'TUTOR')),
    wallet_id UUID REFERENCES wallets(id),
    profile_id UUID REFERENCES profiles(id),
    email_verified BOOLEAN DEFAULT FALSE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Profiles table
CREATE TABLE IF NOT EXISTS profiles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    intro_video_url VARCHAR(500),
    education TEXT,
    experience TEXT,
    rating DECIMAL(3,2) DEFAULT 0.0 CHECK (rating >= 0 AND rating <= 5),
    jobs_completed INTEGER DEFAULT 0,
    bio TEXT,
    location VARCHAR(255),
    languages JSONB,
    hourly_rate DECIMAL(10,2),
    availability VARCHAR(50),
    skills JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- =============================================
-- WALLET SERVICE TABLES
-- =============================================

-- Switch to wallet database
\c mazhai_wallets;

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Wallets table
CREATE TABLE IF NOT EXISTS wallets (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID UNIQUE NOT NULL,
    balance DECIMAL(15,2) DEFAULT 0.0 CHECK (balance >= 0),
    currency VARCHAR(10) DEFAULT 'COINS',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Transactions table
CREATE TABLE IF NOT EXISTS transactions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    wallet_id UUID REFERENCES wallets(id) ON DELETE CASCADE,
    amount DECIMAL(15,2) NOT NULL,
    type VARCHAR(20) NOT NULL CHECK (type IN ('EARN', 'SPEND', 'BONUS', 'REFUND')),
    description TEXT,
    reference_id UUID, -- Reference to assignment, user, etc.
    reference_type VARCHAR(50), -- 'ASSIGNMENT', 'USER', 'BONUS', etc.
    status VARCHAR(20) DEFAULT 'COMPLETED' CHECK (status IN ('PENDING', 'COMPLETED', 'FAILED')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- =============================================
-- ASSIGNMENT SERVICE TABLES
-- =============================================

-- Switch to assignment database
\c mazhai_assignments;

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Assignments table
CREATE TABLE IF NOT EXISTS assignments (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    deadline TIMESTAMP WITH TIME ZONE NOT NULL,
    status VARCHAR(20) DEFAULT 'DRAFT' CHECK (status IN ('DRAFT', 'POSTED', 'ASSIGNED', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED')),
    required_skills JSONB,
    budget DECIMAL(10,2) NOT NULL CHECK (budget > 0),
    posted_by UUID NOT NULL, -- User ID who posted the assignment
    assigned_to UUID, -- User ID who is assigned
    complexity VARCHAR(20) DEFAULT 'MEDIUM' CHECK (complexity IN ('LOW', 'MEDIUM', 'HIGH')),
    attachments JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Assignment Applications table
CREATE TABLE IF NOT EXISTS assignment_applications (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    assignment_id UUID REFERENCES assignments(id) ON DELETE CASCADE,
    tutor_id UUID NOT NULL, -- User ID of tutor applying
    proposal TEXT,
    proposed_price DECIMAL(10,2),
    estimated_hours INTEGER,
    status VARCHAR(20) DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'ACCEPTED', 'REJECTED')),
    applied_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(assignment_id, tutor_id)
);

-- =============================================
-- NOTIFICATION SERVICE TABLES
-- =============================================

-- Switch to notification database
\c mazhai_notifications;

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Notifications table
CREATE TABLE IF NOT EXISTS notifications (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL,
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    type VARCHAR(50) NOT NULL, -- 'EMAIL', 'PUSH', 'IN_APP', 'SMS'
    category VARCHAR(50), -- 'ASSIGNMENT', 'PAYMENT', 'SYSTEM', 'WELCOME'
    status VARCHAR(20) DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'SENT', 'FAILED', 'READ')),
    data JSONB, -- Additional notification data
    sent_at TIMESTAMP WITH TIME ZONE,
    read_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Email Logs table
CREATE TABLE IF NOT EXISTS email_logs (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    notification_id UUID REFERENCES notifications(id),
    to_email VARCHAR(255) NOT NULL,
    subject VARCHAR(255) NOT NULL,
    template_name VARCHAR(100),
    status VARCHAR(20) DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'SENT', 'FAILED')),
    error_message TEXT,
    sent_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- =============================================
-- INDEXES FOR PERFORMANCE
-- =============================================

-- Switch back to main database for user indexes
\c mazhai;

-- User indexes
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_users_current_view ON users(current_view);
CREATE INDEX IF NOT EXISTS idx_users_created_at ON users(created_at);

-- Profile indexes
CREATE INDEX IF NOT EXISTS idx_profiles_user_id ON profiles(user_id);
CREATE INDEX IF NOT EXISTS idx_profiles_rating ON profiles(rating);
CREATE INDEX IF NOT EXISTS idx_profiles_location ON profiles(location);
CREATE INDEX IF NOT EXISTS idx_profiles_skills ON profiles USING GIN(skills);

-- Switch to wallet database for wallet indexes
\c mazhai_wallets;

-- Wallet indexes
CREATE INDEX IF NOT EXISTS idx_wallets_user_id ON wallets(user_id);
CREATE INDEX IF NOT EXISTS idx_wallets_balance ON wallets(balance);

-- Transaction indexes
CREATE INDEX IF NOT EXISTS idx_transactions_wallet_id ON transactions(wallet_id);
CREATE INDEX IF NOT EXISTS idx_transactions_type ON transactions(type);
CREATE INDEX IF NOT EXISTS idx_transactions_created_at ON transactions(created_at);
CREATE INDEX IF NOT EXISTS idx_transactions_reference ON transactions(reference_type, reference_id);

-- Switch to assignment database for assignment indexes
\c mazhai_assignments;

-- Assignment indexes
CREATE INDEX IF NOT EXISTS idx_assignments_posted_by ON assignments(posted_by);
CREATE INDEX IF NOT EXISTS idx_assignments_assigned_to ON assignments(assigned_to);
CREATE INDEX IF NOT EXISTS idx_assignments_status ON assignments(status);
CREATE INDEX IF NOT EXISTS idx_assignments_deadline ON assignments(deadline);
CREATE INDEX IF NOT EXISTS idx_assignments_created_at ON assignments(created_at);
CREATE INDEX IF NOT EXISTS idx_assignments_skills ON assignments USING GIN(required_skills);

-- Application indexes
CREATE INDEX IF NOT EXISTS idx_applications_assignment_id ON assignment_applications(assignment_id);
CREATE INDEX IF NOT EXISTS idx_applications_tutor_id ON assignment_applications(tutor_id);
CREATE INDEX IF NOT EXISTS idx_applications_status ON assignment_applications(status);

-- Switch to notification database for notification indexes
\c mazhai_notifications;

-- Notification indexes
CREATE INDEX IF NOT EXISTS idx_notifications_user_id ON notifications(user_id);
CREATE INDEX IF NOT EXISTS idx_notifications_type ON notifications(type);
CREATE INDEX IF NOT EXISTS idx_notifications_status ON notifications(status);
CREATE INDEX IF NOT EXISTS idx_notifications_created_at ON notifications(created_at);

-- Email log indexes
CREATE INDEX IF NOT EXISTS idx_email_logs_notification_id ON email_logs(notification_id);
CREATE INDEX IF NOT EXISTS idx_email_logs_status ON email_logs(status);
CREATE INDEX IF NOT EXISTS idx_email_logs_created_at ON email_logs(created_at);

-- =============================================
-- TRIGGERS FOR UPDATED_AT
-- =============================================

-- Function to update updated_at column
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Add triggers to all tables with updated_at
\c mazhai;
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_profiles_updated_at BEFORE UPDATE ON profiles FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

\c mazhai_wallets;
CREATE TRIGGER update_wallets_updated_at BEFORE UPDATE ON wallets FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

\c mazhai_assignments;
CREATE TRIGGER update_assignments_updated_at BEFORE UPDATE ON assignments FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_applications_updated_at BEFORE UPDATE ON assignment_applications FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

\c mazhai_notifications;
-- No updated_at for notifications as they are immutable after creation

-- =============================================
-- VIEWS FOR COMMON QUERIES
-- =============================================

\c mazhai;

-- User Profile View
CREATE OR REPLACE VIEW user_profiles AS
SELECT 
    u.id,
    u.name,
    u.email,
    u.current_view,
    u.email_verified,
    u.is_active,
    u.created_at,
    p.rating,
    p.jobs_completed,
    p.bio,
    p.location,
    p.languages,
    p.hourly_rate,
    p.availability,
    p.skills,
    p.education,
    p.experience
FROM users u
LEFT JOIN profiles p ON u.id = p.user_id;

\c mazhai_wallets;

-- Wallet Balance View
CREATE OR REPLACE VIEW wallet_balances AS
SELECT 
    w.id,
    w.user_id,
    w.balance,
    w.currency,
    w.created_at,
    COALESCE(t.total_earned, 0) as total_earned,
    COALESCE(t.total_spent, 0) as total_spent,
    COALESCE(t.transaction_count, 0) as transaction_count
FROM wallets w
LEFT JOIN (
    SELECT 
        wallet_id,
        SUM(CASE WHEN type = 'EARN' THEN amount ELSE 0 END) as total_earned,
        SUM(CASE WHEN type = 'SPEND' THEN amount ELSE 0 END) as total_spent,
        COUNT(*) as transaction_count
    FROM transactions 
    WHERE status = 'COMPLETED'
    GROUP BY wallet_id
) t ON w.id = t.wallet_id;

\c mazhai_assignments;

-- Assignment Statistics View
CREATE OR REPLACE VIEW assignment_stats AS
SELECT 
    a.posted_by,
    COUNT(*) as total_assignments,
    COUNT(CASE WHEN a.status = 'COMPLETED' THEN 1 END) as completed_assignments,
    COUNT(CASE WHEN a.status = 'POSTED' THEN 1 END) as active_assignments,
    SUM(CASE WHEN a.status = 'COMPLETED' THEN a.budget ELSE 0 END) as total_spent,
    AVG(CASE WHEN a.status = 'COMPLETED' THEN a.budget END) as avg_assignment_cost
FROM assignments a
GROUP BY a.posted_by;

-- Tutor Performance View
CREATE OR REPLACE VIEW tutor_performance AS
SELECT 
    aa.tutor_id,
    COUNT(*) as total_applications,
    COUNT(CASE WHEN aa.status = 'ACCEPTED' THEN 1 END) as accepted_applications,
    COUNT(CASE WHEN a.status = 'COMPLETED' AND a.assigned_to = aa.tutor_id THEN 1 END) as completed_assignments,
    AVG(a.budget) as avg_assignment_value,
    SUM(CASE WHEN a.status = 'COMPLETED' AND a.assigned_to = aa.tutor_id THEN a.budget ELSE 0 END) as total_earnings
FROM assignment_applications aa
LEFT JOIN assignments a ON aa.assignment_id = a.id
GROUP BY aa.tutor_id;

COMMIT;
