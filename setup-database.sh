#!/bin/bash

# Database Setup Script for Tour Agency App
# This script sets up the complete database schema for the tour agency application

echo "🚀 Setting up Tour Agency Database..."

# Check if Supabase CLI is installed
if ! command -v supabase &> /dev/null; then
    echo "❌ Supabase CLI is not installed. Please install it first:"
    echo "npm install -g supabase"
    exit 1
fi

# Check if .env.local exists
if [ ! -f ".env.local" ]; then
    echo "❌ .env.local file not found. Please create it with your Supabase credentials."
    exit 1
fi

echo "📋 Running database migrations in order..."

# Array of SQL files to execute in order
SQL_FILES=(
    "scripts/001_create_profiles_and_drivers.sql"
    "scripts/002_create_tasks_and_files.sql" 
    "scripts/003_create_profile_trigger.sql"
    "scripts/004_create_indexes_and_functions.sql"
    "scripts/005_create_storage_buckets.sql"
    "scripts/010_fix_rls_final.sql"
    "scripts/011_add_tracking_and_ratings.sql"
)

# Execute each SQL file
for sql_file in "${SQL_FILES[@]}"; do
    if [ -f "$sql_file" ]; then
        echo "📄 Executing $sql_file..."
        # Note: You'll need to run these manually in your Supabase dashboard SQL editor
        # or use supabase db reset and migration files
        echo "✅ Please run $sql_file in your Supabase SQL editor"
    else
        echo "⚠️ Warning: $sql_file not found, skipping..."
    fi
done

echo "🎉 Database setup instructions completed!"
echo ""
echo "📋 Next steps:"
echo "1. Go to your Supabase dashboard: https://mcmgazglyeuqjzqqbtms.supabase.co"
echo "2. Navigate to SQL Editor"
echo "3. Run each SQL file in the order shown above"
echo "4. Verify that all tables are created successfully"
echo "5. Test authentication and RLS policies"
echo ""
echo "🔧 Don't forget to:"
echo "- Configure authentication providers in Supabase Auth settings"
echo "- Set up storage buckets policies"
echo "- Create initial admin user accounts"
echo ""
echo "🌟 Your tour agency app database will be ready!"