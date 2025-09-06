# 🚀 Tour Agency App - Supabase Integration Setup

This guide will help you set up the complete Supabase integration for your tour agency mobile application with Turkish language support and all the required features.

## 📋 Features Overview

Your tour agency app includes:

### 🔐 Authentication & User Management
- **Unified Login**: Email/Password authentication for drivers and operations staff
- **Role-based Access Control**: Automatic redirection based on user roles
- **Profile Management**: Driver and operations staff profile management

### 🚗 Driver Panel Features  
- **Profile Section**: Display driver info (name, phone, vehicle plate)
- **Task Management**: View assigned trips with filtering (New, Completed, Canceled)
- **Task Details**: Complete trip information with document viewing
- **File Upload**: Multiple passport image uploads with preview
- **Real-time Updates**: Push notifications and manual refresh
- **Status Updates**: Mark tasks as completed or report issues

### 🏢 Operations Panel Features
- **Task Creation**: Complete trip management form
- **Master Task List**: Advanced filtering and search capabilities  
- **Task Management**: Edit, reassign, cancel, or complete tasks
- **Driver Management**: Manage driver accounts and assignments
- **File Management**: Upload trip documents
- **Live Map**: Real-time driver location tracking
- **Customer Communication**: WhatsApp integration with tracking links

### 🌐 Public Customer Tracking
- **No Login Required**: Access via unique shareable links
- **Multi-language**: Turkish/English language switcher
- **Driver Information**: Name, photo, vehicle details, contact info
- **Live Map**: Real-time driver location and route tracking
- **Distance Calculation**: Real-time distance between customer and driver
- **Rating System**: Post-trip driver rating and reviews

## 🔧 Environment Configuration

Your `.env.local` file has been configured with your Supabase credentials:

```env
# Supabase Configuration
NEXT_PUBLIC_SUPABASE_URL=https://mcmgazglyeuqjzqqbtms.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1jbWdhemdseWV1cWp6cXFidG1zIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTU5NzMyMzYsImV4cCI6MjA3MTU0OTIzNn0.9MYv3O0dYFcgQngSET7o_-nKdXWKk-1plbxq-2-IRTc
```

## 📊 Database Schema Setup

### Step 1: Access Supabase Dashboard
1. Go to: https://mcmgazglyeuqjzqqbtms.supabase.co
2. Navigate to **SQL Editor** in the left sidebar

### Step 2: Execute Migration Files (In Order)

Run the following SQL files in **exact order**:

#### 1. `scripts/001_create_profiles_and_drivers.sql`
- Creates `profiles` table for user management
- Creates `drivers` table for driver-specific information
- Sets up initial RLS policies

#### 2. `scripts/002_create_tasks_and_files.sql`
- Creates `tasks` table for trip management
- Creates `task_files` table for document uploads
- Configures task-related RLS policies

#### 3. `scripts/003_create_profile_trigger.sql`
- Sets up automatic profile creation trigger
- Links authentication with profile management

#### 4. `scripts/004_create_indexes_and_functions.sql`
- Creates performance indexes
- Adds utility functions

#### 5. `scripts/005_create_storage_buckets.sql`
- Creates storage buckets for file uploads
- Configures storage policies

#### 6. `scripts/010_fix_rls_final.sql`
- Fixes RLS policies to prevent infinite recursion
- Simplifies security rules

#### 7. `scripts/011_add_tracking_and_ratings.sql` ⭐ **NEW**
- Adds customer tracking functionality
- Creates rating and review system
- Implements real-time location tracking
- Sets up public tracking links

## 🗃️ Database Tables Overview

### Core Tables
- **`profiles`**: User accounts and roles (driver, operations, admin)
- **`drivers`**: Driver-specific information (vehicle details, license)
- **`tasks`**: Trip/mission management
- **`task_files`**: Document and passport uploads

### New Tracking & Rating Tables
- **`tracking_links`**: Public tracking URLs for customers
- **`customer_ratings`**: Post-trip ratings and reviews
- **`driver_locations`**: Real-time GPS tracking data
- **`driver_photos`**: Driver profile photos for customers

### Storage Buckets
- **`task-files`**: Trip documents and passport uploads
- **`driver-photos`**: Driver profile images (public access)

## ⚙️ Authentication Setup

### 1. Enable Email Authentication
1. Go to **Authentication > Settings**
2. Enable **Email** provider
3. Configure email templates (optional)
4. Set up email confirmation (recommended)

### 2. Create Initial Admin User
1. Go to **Authentication > Users**
2. Create new user with admin email
3. Go to **Table Editor > profiles**
4. Set user's `role` to `'admin'`

## 🔒 Security Configuration

### Row Level Security (RLS)
All tables have RLS enabled with appropriate policies:

- **Drivers**: Can only see their own data
- **Operations/Admin**: Can see and manage all data
- **Public**: Can access tracking links and submit ratings
- **File Access**: Restricted based on task assignment

### Storage Security
- **task-files**: Private bucket with role-based access
- **driver-photos**: Public bucket for customer tracking

## 🚀 Development Setup

### 1. Install Dependencies
```bash
pnpm install
```

### 2. Start Development Server
```bash
pnpm dev
```

### 3. Access Application
- **Driver Panel**: http://localhost:3000/driver
- **Operations Panel**: http://localhost:3000/operations  
- **Authentication**: http://localhost:3000/auth/login
- **Public Tracking**: http://localhost:3000/track/[tracking_code]

## 🌍 Language Support

### Primary Language: Turkish
- All UI components support Turkish
- Database content in Turkish
- Error messages and notifications in Turkish

### Customer Tracking: Turkish/English
- Language switcher on public tracking pages
- Bilingual customer-facing content
- Automatic language detection

## 🔧 Additional Configuration

### Firebase Setup (Optional - For Push Notifications)
Add Firebase credentials to `.env.local`:
```env
NEXT_PUBLIC_FIREBASE_API_KEY=your_api_key
NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=your_domain
NEXT_PUBLIC_FIREBASE_PROJECT_ID=your_project_id
# ... other Firebase config
```

### WhatsApp Integration
For customer communication, configure WhatsApp Business API or use WhatsApp URL scheme.

## ✅ Testing Checklist

After setup, test the following:

### Authentication
- [ ] User registration works
- [ ] Email/password login works  
- [ ] Role-based redirection works
- [ ] Profile creation is automatic

### Driver Panel
- [ ] Driver can view assigned tasks
- [ ] Task filtering works (New, Completed, Canceled)
- [ ] File upload functionality works
- [ ] Task status updates work

### Operations Panel  
- [ ] Task creation form works
- [ ] Driver assignment works
- [ ] Task editing and management works
- [ ] File uploads work
- [ ] Live map shows driver locations

### Public Tracking
- [ ] Tracking links are generated
- [ ] Public access works (no authentication)
- [ ] Language switcher works
- [ ] Real-time location updates
- [ ] Rating system works

### File Storage
- [ ] Task documents upload successfully
- [ ] Passport images upload with preview
- [ ] Driver photos are publicly accessible
- [ ] File permissions are correct

## 🆘 Troubleshooting

### Common Issues

**1. RLS Policy Errors**
```sql
-- Reset RLS if needed
ALTER TABLE table_name DISABLE ROW LEVEL SECURITY;
ALTER TABLE table_name ENABLE ROW LEVEL SECURITY;
```

**2. Storage Access Issues**
- Check bucket policies in Storage > Policies
- Verify file paths match expected patterns
- Ensure public buckets are properly configured

**3. Authentication Issues**
- Verify environment variables are correct
- Check Supabase Auth settings
- Ensure user roles are set correctly

**4. Real-time Updates Not Working**
- Verify WebSocket connection
- Check RLS policies for location table
- Ensure location updates are being sent

## 📞 Support

For additional support:
1. Check Supabase documentation: https://supabase.com/docs
2. Review application logs in browser console
3. Check Supabase logs in dashboard
4. Verify database schema matches requirements

## 🎉 Next Steps

After successful setup:
1. Test all functionality thoroughly
2. Configure production environment variables
3. Set up deployment pipeline
4. Configure monitoring and analytics
5. Train users on the system

Your tour agency application is now ready for development and testing! 🚀