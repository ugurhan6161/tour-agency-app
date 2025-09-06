#!/bin/bash

# Tour Agency App - Setup Status Check
echo "🏢 Tour Agency App - Supabase Integration Status"
echo "================================================="
echo ""

# Check environment file
if [ -f ".env.local" ]; then
    echo "✅ Environment Configuration"
    echo "   📁 .env.local file: EXISTS"
    
    if grep -q "mcmgazglyeuqjzqqbtms" ".env.local"; then
        echo "   🔗 Supabase URL: CONFIGURED"
    else
        echo "   ❌ Supabase URL: MISSING"
    fi
    
    if grep -q "eyJhbGciOiJIUzI1NiIs" ".env.local"; then
        echo "   🔑 Supabase Key: CONFIGURED"
    else
        echo "   ❌ Supabase Key: MISSING"
    fi
else
    echo "❌ .env.local file not found"
fi

echo ""

# Check database schema files
echo "📊 Database Schema Files"
schema_files=(
    "scripts/001_create_profiles_and_drivers.sql"
    "scripts/002_create_tasks_and_files.sql"
    "scripts/003_create_profile_trigger.sql"
    "scripts/004_create_indexes_and_functions.sql"
    "scripts/005_create_storage_buckets.sql"
    "scripts/010_fix_rls_final.sql"
    "scripts/011_add_tracking_and_ratings.sql"
)

for file in "${schema_files[@]}"; do
    if [ -f "$file" ]; then
        echo "   ✅ $file"
    else
        echo "   ❌ $file - MISSING"
    fi
done

echo ""

# Check key application files
echo "🔧 Application Files"
app_files=(
    "lib/supabase/client.ts"
    "lib/supabase/server.ts"
    "package.json"
    "next.config.mjs"
)

for file in "${app_files[@]}"; do
    if [ -f "$file" ]; then
        echo "   ✅ $file"
    else
        echo "   ❌ $file - MISSING"
    fi
done

echo ""

# Check if dependencies are installed
if [ -d "node_modules" ]; then
    echo "✅ Dependencies: INSTALLED"
else
    echo "❌ Dependencies: NOT INSTALLED (run: pnpm install)"
fi

echo ""

# Check if development server can start
echo "🚀 Development Server"
if command -v pnpm &> /dev/null; then
    echo "   ✅ PNPM: Available"
    echo "   💡 Start server: pnpm dev"
    echo "   🌐 Access at: http://localhost:3000"
else
    echo "   ❌ PNPM: Not installed"
fi

echo ""
echo "📋 Next Steps:"
echo "1. Go to your Supabase dashboard: https://mcmgazglyeuqjzqqbtms.supabase.co"
echo "2. Run the SQL migration files in order (see SUPABASE_SETUP.md)"
echo "3. Configure authentication settings"
echo "4. Create initial admin user"
echo "5. Test the application functionality"
echo ""
echo "📖 For detailed setup instructions, see:"
echo "   - SUPABASE_SETUP.md (comprehensive guide)"
echo "   - setup-database.ps1 (PowerShell script)"
echo ""
echo "🎉 Your tour agency app is ready for database setup!"