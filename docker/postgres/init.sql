-- Create additional databases for Strapi and Mautic
CREATE DATABASE healthconnector_strapi;
CREATE DATABASE healthconnector_mautic;

-- Grant permissions
GRANT ALL PRIVILEGES ON DATABASE healthconnector_db TO healthconnector;
GRANT ALL PRIVILEGES ON DATABASE healthconnector_strapi TO healthconnector;
GRANT ALL PRIVILEGES ON DATABASE healthconnector_mautic TO healthconnector;

-- Connect to main database and create tables
\c healthconnector_db;

-- Organizations table (shared with FastAPI product)
CREATE TABLE IF NOT EXISTS organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) UNIQUE NOT NULL,
    epic_client_id VARCHAR(500),
    epic_private_key TEXT,
    epic_environment VARCHAR(50) DEFAULT 'sandbox',
    subscription_tier VARCHAR(50) DEFAULT 'free',
    subscription_status VARCHAR(50) DEFAULT 'trial',
    monthly_api_calls INTEGER DEFAULT 1000,
    api_calls_used INTEGER DEFAULT 0,
    stripe_customer_id VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    organization_id INTEGER REFERENCES organizations(id) ON DELETE CASCADE,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(500) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role VARCHAR(50) DEFAULT 'user',
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- API Keys table
CREATE TABLE IF NOT EXISTS api_keys (
    id SERIAL PRIMARY KEY,
    organization_id INTEGER REFERENCES organizations(id) ON DELETE CASCADE,
    key_hash VARCHAR(500) NOT NULL,
    key_prefix VARCHAR(20) NOT NULL,
    name VARCHAR(255),
    last_used_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    revoked_at TIMESTAMP
);

-- Usage statistics table
CREATE TABLE IF NOT EXISTS usage_stats (
    id SERIAL PRIMARY KEY,
    organization_id INTEGER REFERENCES organizations(id) ON DELETE CASCADE,
    date DATE NOT NULL,
    api_calls INTEGER DEFAULT 0,
    providers_searched INTEGER DEFAULT 0,
    appointments_booked INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(organization_id, date)
);

-- Create indexes
CREATE INDEX idx_users_org ON users(organization_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_api_keys_org ON api_keys(organization_id);
CREATE INDEX idx_usage_stats_org_date ON usage_stats(organization_id, date);

-- Insert sample data for development
INSERT INTO organizations (name, slug, subscription_tier, subscription_status, monthly_api_calls)
VALUES ('Demo Healthcare System', 'demo-healthcare', 'professional', 'active', 10000)
ON CONFLICT (slug) DO NOTHING;

