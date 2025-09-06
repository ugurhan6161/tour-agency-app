# Database Setup Script for Tour Agency App (PowerShell)
# This script provides instructions for setting up the complete database schema

Write-Host "🚀 Tour Agency Database Setup Guide" -ForegroundColor Green
Write-Host ""

# Check if .env.local exists
if (-not (Test-Path ".env.local")) {
    Write-Host "❌ .env.local file not found. Please create it with your Supabase credentials." -ForegroundColor Red
    exit 1
}

Write-Host "✅ Environment file found!" -ForegroundColor Green
Write-Host ""

Write-Host "📋 Database Migration Files to Execute (in order):" -ForegroundColor Yellow
$sqlFiles = @(
    "scripts\001_create_profiles_and_drivers.sql",
    "scripts\002_create_tasks_and_files.sql", 
    "scripts\003_create_profile_trigger.sql",
    "scripts\004_create_indexes_and_functions.sql",
    "scripts\005_create_storage_buckets.sql",
    "scripts\010_fix_rls_final.sql",
    "scripts\011_add_tracking_and_ratings.sql"
)

$counter = 1
foreach ($sqlFile in $sqlFiles) {
    if (Test-Path $sqlFile) {
        Write-Host "$counter. ✅ $sqlFile" -ForegroundColor Green
    } else {
        Write-Host "$counter. ⚠️ $sqlFile (file not found)" -ForegroundColor Yellow
    }
    $counter++
}

Write-Host ""
Write-Host "📋 Manual Setup Instructions:" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. 🌐 Go to your Supabase dashboard:" -ForegroundColor White
Write-Host "   https://mcmgazglyeuqjzqqbtms.supabase.co" -ForegroundColor Blue
Write-Host ""
Write-Host "2. 📝 Navigate to SQL Editor in the left sidebar" -ForegroundColor White
Write-Host ""
Write-Host "3. 🔄 Run each SQL file in the exact order shown above:" -ForegroundColor White
Write-Host "   - Copy the content of each file" -ForegroundColor Gray
Write-Host "   - Paste into SQL Editor" -ForegroundColor Gray
Write-Host "   - Click 'Run' button" -ForegroundColor Gray
Write-Host "   - Verify success before proceeding to next file" -ForegroundColor Gray
Write-Host ""
Write-Host "4. ✅ Verify table creation:" -ForegroundColor White
Write-Host "   - Check 'Table Editor' tab" -ForegroundColor Gray
Write-Host "   - Ensure all tables are visible" -ForegroundColor Gray
Write-Host ""
Write-Host "🔧 Additional Configuration Required:" -ForegroundColor Magenta
Write-Host ""
Write-Host "📧 Authentication Settings:" -ForegroundColor White
Write-Host "   - Go to Authentication > Settings" -ForegroundColor Gray
Write-Host "   - Enable Email provider" -ForegroundColor Gray
Write-Host "   - Configure email templates (optional)" -ForegroundColor Gray
Write-Host ""
Write-Host "🗄️ Storage Settings:" -ForegroundColor White
Write-Host "   - Go to Storage" -ForegroundColor Gray
Write-Host "   - Verify buckets: 'task-files', 'driver-photos'" -ForegroundColor Gray
Write-Host "   - Check policies are applied correctly" -ForegroundColor Gray
Write-Host ""
Write-Host "👥 Initial User Setup:" -ForegroundColor White
Write-Host "   - Create admin user account" -ForegroundColor Gray
Write-Host "   - Set role to 'admin' in profiles table" -ForegroundColor Gray
Write-Host "   - Test login functionality" -ForegroundColor Gray
Write-Host ""
Write-Host "🎉 After setup, your tour agency app will be ready!" -ForegroundColor Green
Write-Host ""

# Show current environment configuration
Write-Host "🔑 Current Environment Configuration:" -ForegroundColor Cyan
if (Test-Path ".env.local") {
    $envContent = Get-Content ".env.local" | Where-Object { $_ -match "NEXT_PUBLIC_SUPABASE" }
    foreach ($line in $envContent) {
        if ($line -match "URL") {
            Write-Host "   Database URL: Configured ✅" -ForegroundColor Green
        }
        if ($line -match "ANON_KEY") {
            Write-Host "   Anon Key: Configured ✅" -ForegroundColor Green
        }
    }
}

Write-Host ""
Write-Host "🚀 Ready to start development:" -ForegroundColor Green
Write-Host "   pnpm dev" -ForegroundColor Blue
Write-Host ""