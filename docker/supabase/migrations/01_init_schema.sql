-- KisanMitra Database Initialization Schema

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 1. Farms Table
CREATE TABLE IF NOT EXISTS public.farms (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID,
    name TEXT NOT NULL,
    location TEXT NOT NULL,
    area_acres NUMERIC(5,2) DEFAULT 1.00,
    active_crop TEXT NOT NULL,
    soil_health_score INT DEFAULT 85,
    irrigation_type TEXT DEFAULT 'Drip System',
    created_at TIMESTAMPTZ DEFAULT now()
);

-- 2. Soil Metrics Table
CREATE TABLE IF NOT EXISTS public.soil_metrics (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    farm_id UUID REFERENCES public.farms(id) ON DELETE CASCADE,
    nitrogen_ppm INT DEFAULT 140,
    phosphorus_ppm INT DEFAULT 45,
    potassium_ppm INT DEFAULT 210,
    ph_level NUMERIC(3,1) DEFAULT 6.8,
    moisture_percent INT DEFAULT 62,
    organic_matter_percent NUMERIC(3,1) DEFAULT 2.4,
    tested_at TIMESTAMPTZ DEFAULT now()
);

-- 3. Marketplace Products Table
CREATE TABLE IF NOT EXISTS public.marketplace_products (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    category TEXT NOT NULL, -- 'seeds', 'fertilizer', 'rentals', 'produce'
    price NUMERIC(10,2) NOT NULL,
    unit TEXT DEFAULT 'item',
    seller_name TEXT NOT NULL,
    rating NUMERIC(2,1) DEFAULT 4.8,
    badge TEXT,
    image_url TEXT,
    description TEXT,
    created_at TIMESTAMPTZ DEFAULT now()
);

-- 4. Crop Scans Table
CREATE TABLE IF NOT EXISTS public.crop_scans (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID,
    crop_type TEXT NOT NULL,
    image_url TEXT,
    diagnosis TEXT NOT NULL,
    severity TEXT NOT NULL, -- 'Low', 'Moderate', 'Severe'
    confidence INT DEFAULT 95,
    treatment_recommendation TEXT NOT NULL,
    scanned_at TIMESTAMPTZ DEFAULT now()
);

-- 5. Community Posts Table
CREATE TABLE IF NOT EXISTS public.community_posts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    author_name TEXT NOT NULL,
    author_role TEXT DEFAULT 'Farmer',
    content TEXT NOT NULL,
    category TEXT DEFAULT 'General',
    likes_count INT DEFAULT 0,
    comments_count INT DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT now()
);

-- 6. Financial Schemes Table
CREATE TABLE IF NOT EXISTS public.financial_schemes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    category TEXT NOT NULL, -- 'Subsidy', 'Loan', 'Insurance'
    max_benefit TEXT NOT NULL,
    eligibility_criteria TEXT NOT NULL,
    provider TEXT NOT NULL,
    apply_url TEXT,
    created_at TIMESTAMPTZ DEFAULT now()
);

-- 7. Crop Calendar Events Table
CREATE TABLE IF NOT EXISTS public.crop_calendar_events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    date TEXT NOT NULL,
    time TEXT NOT NULL,
    event_type TEXT DEFAULT 'Task', -- 'Irrigation', 'Fertilization', 'Pesticide', 'Harvesting', 'Task'
    notes TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT now()
);

-- Seed Initial Data

-- Seed Farms
INSERT INTO public.farms (id, name, location, area_acres, active_crop, soil_health_score, irrigation_type) VALUES
('11111111-1111-1111-1111-111111111111', 'Green Acres - Field A', 'Ludhiana, Punjab', 4.50, 'Paddy (Basmati)', 88, 'Drip System'),
('22222222-2222-2222-2222-222222222222', 'Surya Organic Farm', 'Karnal, Haryana', 2.80, 'Sugarcane', 76, 'Canal & Sprinkler')
ON CONFLICT DO NOTHING;

-- Seed Soil Metrics
INSERT INTO public.soil_metrics (farm_id, nitrogen_ppm, phosphorus_ppm, potassium_ppm, ph_level, moisture_percent, organic_matter_percent) VALUES
('11111111-1111-1111-1111-111111111111', 145, 48, 215, 6.8, 64, 2.5),
('22222222-2222-2222-2222-222222222222', 110, 32, 180, 7.2, 55, 1.9)
ON CONFLICT DO NOTHING;

-- Seed Marketplace Products
INSERT INTO public.marketplace_products (title, category, price, unit, seller_name, rating, badge, description) VALUES
('Pusa Basmati 1509 Seeds', 'seeds', 1250.00, '25kg bag', 'IARI Certified', 4.9, 'Top Rated', 'High yielding aromatic paddy seeds'),
('Nano Urea Liquid (500ml)', 'fertilizer', 240.00, 'bottle', 'IFFCO', 4.8, 'Govt Subsidy', 'Eco-friendly foliar nitrogen spray'),
('Mahindra 575 DI Tractor', 'rentals', 800.00, 'per hour', 'Rajesh Agri Services', 4.7, 'Verified Owner', '45 HP tractor with rotavator attachment'),
('Fresh Organic Tomatoes', 'produce', 40.00, 'per kg', 'Green Valley Farm', 4.9, 'Organic', 'Farm fresh Grade-A tomatoes')
ON CONFLICT DO NOTHING;

-- Seed Financial Schemes
INSERT INTO public.financial_schemes (title, category, max_benefit, eligibility_criteria, provider) VALUES
('PM-Kisan Samman Nidhi', 'Subsidy', '₹6,000 / year', 'Small and Marginal Farmers with cultivable land', 'Ministry of Agriculture'),
('Kisan Credit Card (KCC)', 'Loan', 'Up to ₹3,000,000 at 4% interest', 'Farmers, Tenant Farmers & SHGs', 'NABARD / Commercial Banks'),
('Pradhan Mantri Fasal Bima Yojana', 'Insurance', 'Full crop loss coverage', 'All farmers growing notified crops', 'AIC of India')
ON CONFLICT DO NOTHING;

-- Seed Crop Scans
INSERT INTO public.crop_scans (crop_type, diagnosis, severity, confidence, treatment_recommendation) VALUES
('Paddy', 'Bacterial Leaf Blight (Xanthomonas oryzae)', 'Moderate', 94, 'Apply Copper Oxychloride (2.5g/L) + Streptocycline (0.5g/L). Maintain proper field drainage.'),
('Wheat', 'Yellow Rust (Puccinia striiformis)', 'Low', 98, 'Spray Propiconazole 25% EC @ 1ml per liter of water during morning hours.')
ON CONFLICT DO NOTHING;

-- Seed Community Posts
INSERT INTO public.community_posts (author_name, author_role, content, category, likes_count, comments_count) VALUES
('Gurpreet Singh', 'Progressive Farmer', 'Tried Drip Irrigation in Paddy this season. Water usage reduced by 35% with zero yield impact! Highly recommended for Punjab farmers.', 'Irrigation', 42, 12),
('Dr. Ramesh Kumar', 'Agri Scientist', 'Alert: Expect heavy rain spell in Northern plains next week. Pause fertilizer application on standing crops until weather clears.', 'Advisory', 89, 24)
ON CONFLICT DO NOTHING;

-- Seed Calendar Events
INSERT INTO public.crop_calendar_events (title, date, time, event_type, notes, is_completed) VALUES
('Drip Irrigation Phase 2', '2026-08-12', '08:00 AM', 'Irrigation', 'Run drip pump for 45 mins in Field A', false),
('Nano Urea Foliar Spray', '2026-08-15', '10:00 AM', 'Fertilization', '500ml per acre dilution in 200L water', false),
('Soil pH & NPK Retest', '2026-08-20', '02:00 PM', 'Task', 'Collect 5 soil sample cores across grid', false)
ON CONFLICT DO NOTHING;
