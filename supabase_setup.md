# Supabase Configuration Guide

To deploy this Flutter application to a live database, you will need to provision a Supabase project and connect it to the app.

## 1. Create a Supabase Project

1. Go to [database.new](https://database.new) and create a new project.
2. Note your **Project URL** and **anon public key**. You will find these under `Project Settings` -> `API`.

## 2. Configure `.env` in Flutter

Create a file named `.env` in the root of your Flutter project (`travel_admin/`) with the following contents:

```env
SUPABASE_URL=your_project_url_here
SUPABASE_ANON_KEY=your_anon_key_here
```

*Ensure `.env` is added to your `.gitignore` to prevent leaking your keys.*

## 3. Apply the Database Schema

You need to execute the following SQL in the Supabase **SQL Editor** to create the tables that match the Flutter app's Freezed models.

```sql
-- Create Clients Table
CREATE TABLE clients (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  company_name TEXT NOT NULL,
  contact_person TEXT NOT NULL,
  email TEXT NOT NULL,
  phone TEXT,
  status TEXT DEFAULT 'active'
);

-- Create Guides Table
CREATE TABLE guides (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  full_name TEXT NOT NULL,
  languages_spoken TEXT[] DEFAULT '{}',
  performance_grade TEXT,
  hourly_rate_thb NUMERIC,
  hourly_rate_krw NUMERIC
);

-- Create Events / Bookings Table
CREATE TABLE events (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  title TEXT NOT NULL,
  client_id UUID REFERENCES clients(id) ON DELETE CASCADE,
  destination TEXT NOT NULL,
  start_date TIMESTAMP WITH TIME ZONE NOT NULL,
  end_date TIMESTAMP WITH TIME ZONE NOT NULL,
  pax_count INTEGER DEFAULT 0,
  status TEXT DEFAULT 'pending'
);

-- Create Quotations Table
CREATE TABLE quotations (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  event_id UUID REFERENCES events(id) ON DELETE CASCADE,
  client_id UUID REFERENCES clients(id) ON DELETE CASCADE,
  version INTEGER DEFAULT 1,
  package_type TEXT,
  base_exchange_rate NUMERIC,
  margin_percentage NUMERIC DEFAULT 15.0,
  total_net_cost_thb NUMERIC,
  total_net_cost_krw NUMERIC,
  gross_total_krw NUMERIC,
  status TEXT DEFAULT 'draft',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create Cost Components Table (Links to Quotations)
CREATE TABLE cost_components (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  quotation_id UUID REFERENCES quotations(id) ON DELETE CASCADE,
  category TEXT NOT NULL,
  description TEXT NOT NULL,
  currency TEXT DEFAULT 'THB',
  net_cost NUMERIC NOT NULL,
  quantity INTEGER DEFAULT 1,
  remarks TEXT
);

-- Enable Row Level Security (RLS)
ALTER TABLE clients ENABLE ROW LEVEL SECURITY;
ALTER TABLE guides ENABLE ROW LEVEL SECURITY;
ALTER TABLE events ENABLE ROW LEVEL SECURITY;
ALTER TABLE quotations ENABLE ROW LEVEL SECURITY;
ALTER TABLE cost_components ENABLE ROW LEVEL SECURITY;

-- Note: You will need to write proper RLS policies based on your Auth requirements.
-- For initial development, you might create a policy allowing authenticated users full access.
CREATE POLICY "Allow authenticated full access" ON clients FOR ALL TO authenticated USING (true);
CREATE POLICY "Allow authenticated full access" ON guides FOR ALL TO authenticated USING (true);
CREATE POLICY "Allow authenticated full access" ON events FOR ALL TO authenticated USING (true);
CREATE POLICY "Allow authenticated full access" ON quotations FOR ALL TO authenticated USING (true);
CREATE POLICY "Allow authenticated full access" ON cost_components FOR ALL TO authenticated USING (true);
```

## 4. Setup Authentication

1. In Supabase Dashboard, go to **Authentication -> Providers**.
2. Enable Email (and optionally Google) authentication.
3. Your users will log in and Supabase Auth will securely pass their token to PostgreSQL for row-level access.
