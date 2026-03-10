-- schema.sql

DROP TABLE IF EXISTS quotations;
DROP TABLE IF EXISTS hotels;
DROP TABLE IF EXISTS meals;
DROP TABLE IF EXISTS transport;
DROP TABLE IF EXISTS guides;
DROP TABLE IF EXISTS options;
DROP TABLE IF EXISTS packages;

CREATE TABLE hotels (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    grade TEXT,
    location TEXT,
    base_rate_krw REAL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE meals (
    id TEXT PRIMARY KEY,
    type TEXT NOT NULL,
    description TEXT,
    cost_per_pax_thb REAL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE transport (
    id TEXT PRIMARY KEY,
    vehicle_type TEXT NOT NULL,
    capacity INTEGER,
    daily_rate_thb REAL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE guides (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    language TEXT,
    level TEXT,
    daily_fee_thb REAL,
    performance_score REAL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE options (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    type TEXT, -- Shopping, Excursion
    commission_rate REAL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE packages (
    id TEXT PRIMARY KEY,
    tier_name TEXT NOT NULL, -- Save, Standard, Premium
    min_hotel_grade TEXT,
    target_margin REAL,
    foc_ratio INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE quotations (
    id TEXT PRIMARY KEY,
    client_name TEXT NOT NULL,
    event_type TEXT,
    pax INTEGER,
    nights INTEGER,
    package_tier TEXT,
    total_net_cost REAL,
    gross_total REAL,
    status TEXT DEFAULT 'DRAFT',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
