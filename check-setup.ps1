# Tour Agency App - Setup Status Check (PowerShell)

Write-Host "Tour Agency App - Supabase Integration Status" -ForegroundColor Green
Write-Host "=================================================" -ForegroundColor Green
Write-Host ""

# Check environment file
if (Test-Path ".env.local") {
    Write-Host "Environment Configuration" -ForegroundColor Green
    Write-Host "   .env.local file: EXISTS" -ForegroundColor White
    
    $envContent = Get-Content ".env.local" -Raw
    if ($envContent -match "mcmgazglyeuqjzqqbtms") {
        Write-Host "   Supabase URL: CONFIGURED" -ForegroundColor Green
    } else {
        Write-Host "   Supabase URL: MISSING" -ForegroundColor Red
    }
    
    if ($envContent -match "eyJhbGciOiJIUzI1NiIs") {
        Write-Host "   Supabase Key: CONFIGURED" -ForegroundColor Green
    } else {
        Write-Host "   Supabase Key: MISSING" -ForegroundColor Red
    }
} else {
    Write-Host ".env.local file not found" -ForegroundColor Red
}

Write-Host ""

# Check database schema files
Write-Host "Database Schema Files" -ForegroundColor Cyan
$schemaFiles = @(
    "scripts\001_create_profiles_and_drivers.sql",
    "scripts\002_create_tasks_and_files.sql",
    "scripts\003_create_profile_trigger.sql", 
    "scripts\004_create_indexes_and_functions.sql",
    "scripts\005_create_storage_buckets.sql",
    "scripts\010_fix_rls_final.sql",
    "scripts\011_add_tracking_and_ratings.sql"
)

foreach ($file in $schemaFiles) {
    if (Test-Path $file) {
        Write-Host "   $file - EXISTS" -ForegroundColor Green
    } else {
        Write-Host "   $file - MISSING" -ForegroundColor Red
    }
}

Write-Host ""

# Check key application files
Write-Host "Application Files" -ForegroundColor Cyan
$appFiles = @(
    "lib\supabase\client.ts",
    "lib\supabase\server.ts",
    "package.json",
    "next.config.mjs"
)

foreach ($file in $appFiles) {
    if (Test-Path $file) {
        Write-Host "   $file - EXISTS" -ForegroundColor Green
    } else {
        Write-Host "   $file - MISSING" -ForegroundColor Red
    }
}

Write-Host ""

# Check if dependencies are installed
if (Test-Path "node_modules") {
    Write-Host "Dependencies: INSTALLED" -ForegroundColor Green
} else {
    Write-Host "Dependencies: NOT INSTALLED (run: pnpm install)" -ForegroundColor Red
}

Write-Host ""

# Check if development server can start
Write-Host "Development Server" -ForegroundColor Cyan
try {
    $null = Get-Command pnpm -ErrorAction Stop
    Write-Host "   PNPM: Available" -ForegroundColor Green
    Write-Host "   Start server: pnpm dev" -ForegroundColor Yellow
    Write-Host "   Access at: http://localhost:3000" -ForegroundColor Blue
} catch {
    Write-Host "   PNPM: Not installed" -ForegroundColor Red
}

Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Magenta
Write-Host "1. Go to your Supabase dashboard: https://mcmgazglyeuqjzqqbtms.supabase.co" -ForegroundColor White
Write-Host "2. Run the SQL migration files in order (see SUPABASE_SETUP.md)" -ForegroundColor White
Write-Host "3. Configure authentication settings" -ForegroundColor White
Write-Host "4. Create initial admin user" -ForegroundColor White
Write-Host "5. Test the application functionality" -ForegroundColor White
Write-Host ""
Write-Host "For detailed setup instructions, see:" -ForegroundColor Cyan
Write-Host "   - SUPABASE_SETUP.md (comprehensive guide)" -ForegroundColor Gray
Write-Host "   - setup-database.ps1 (PowerShell script)" -ForegroundColor Gray
Write-Host ""
Write-Host "Your tour agency app is ready for database setup!" -ForegroundColor Green
Write-Host ""