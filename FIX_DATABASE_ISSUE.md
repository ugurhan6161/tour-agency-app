# Database Issue Fix

## Problem
The application is encountering a database error when creating tasks:
```
"there is no unique or exclusion constraint matching the ON CONFLICT specification"
```

This error occurs because the trigger function that creates tracking links is using `ON CONFLICT (task_id)` but PostgreSQL cannot find the proper unique constraint on the [task_id](file:///C:/Users/User/Downloads/tour-agency-app/scripts/011_add_tracking_and_ratings.sql#L18-L18) column in the [tracking_links](file:///C:/Users/User/Downloads/tour-agency-app/components/public/public-tracking.tsx#L83-L83) table.

## Solution

### Step 1: Apply the Database Fix
1. Go to your Supabase dashboard
2. Navigate to the SQL Editor
3. Run the following SQL command:

```sql
-- Add explicit unique constraint on task_id if it doesn't exist
ALTER TABLE public.tracking_links 
ADD CONSTRAINT tracking_links_task_id_unique UNIQUE (task_id);
```

### Step 2: Alternative Fix (if the above doesn't work)
If the constraint already exists with a different name, you might need to drop and recreate it:

```sql
-- Drop the constraint if it exists
ALTER TABLE public.tracking_links 
DROP CONSTRAINT IF EXISTS tracking_links_task_id_unique;

-- Add the constraint back
ALTER TABLE public.tracking_links 
ADD CONSTRAINT tracking_links_task_id_unique UNIQUE (task_id);
```

### Step 3: Restart the Application
After applying the database fix, restart your application:

1. Stop the current development server (Ctrl+C)
2. Clear the Next.js cache:
   ```bash
   rm -rf .next
   ```
3. Start the development server again:
   ```bash
   npm run dev
   ```

## Why This Happens
The issue occurs because:
1. The [tracking_links](file:///C:/Users/User/Downloads/tour-agency-app/components/public/public-tracking.tsx#L83-L83) table has a UNIQUE constraint on [task_id](file:///C:/Users/User/Downloads/tour-agency-app/scripts/011_add_tracking_and_ratings.sql#L18-L18) in its table definition
2. However, PostgreSQL's ON CONFLICT clause requires an explicitly named constraint
3. The trigger function tries to use ON CONFLICT but can't find the properly named constraint

## Verification
After applying the fix, you should be able to create tasks without encountering the error.