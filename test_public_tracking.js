// Test script for public tracking page
// This script will help verify that the public tracking page is working correctly

const { createClient } = require('@supabase/supabase-js');

// Replace with your Supabase credentials
const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL;
const supabaseKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

if (!supabaseUrl || !supabaseKey) {
  console.error('Missing Supabase credentials. Please set NEXT_PUBLIC_SUPABASE_URL and NEXT_PUBLIC_SUPABASE_ANON_KEY environment variables.');
  process.exit(1);
}

const supabase = createClient(supabaseUrl, supabaseKey);

async function testPublicTracking() {
  console.log('Testing public tracking functionality...');
  
  try {
    // Test 1: Check if tracking_links table exists and has proper constraints
    console.log('\n1. Checking tracking_links table structure...');
    
    // Check if tracking_links table exists
    const { data: tables, error: tablesError } = await supabase
      .from('information_schema.tables')
      .select('table_name')
      .eq('table_name', 'tracking_links')
      .eq('table_schema', 'public');
    
    if (tablesError) {
      console.error('Error checking tables:', tablesError);
      return false;
    }
    
    if (!tables || tables.length === 0) {
      console.error('❌ tracking_links table does not exist');
      return false;
    }
    
    console.log('✅ tracking_links table exists');
    
    // Check for unique constraint on task_id
    const { data: constraints, error: constraintsError } = await supabase
      .from('information_schema.table_constraints')
      .select('constraint_name, constraint_type')
      .eq('table_name', 'tracking_links')
      .eq('constraint_type', 'UNIQUE');
    
    if (constraintsError) {
      console.error('Error checking constraints:', constraintsError);
      return false;
    }
    
    const hasTaskIdConstraint = constraints.some(c => 
      c.constraint_name.includes('task_id') || c.constraint_name.includes('taskid')
    );
    
    if (hasTaskIdConstraint) {
      console.log('✅ tracking_links has task_id unique constraint');
    } else {
      console.log('⚠️  tracking_links may be missing task_id unique constraint');
    }
    
    // Test 2: Check if driver_locations table exists
    console.log('\n2. Checking driver_locations table...');
    
    const { data: locationTables, error: locationTablesError } = await supabase
      .from('information_schema.tables')
      .select('table_name')
      .eq('table_name', 'driver_locations')
      .eq('table_schema', 'public');
    
    if (locationTablesError) {
      console.error('Error checking driver_locations table:', locationTablesError);
      return false;
    }
    
    if (!locationTables || locationTables.length === 0) {
      console.error('❌ driver_locations table does not exist');
      return false;
    }
    
    console.log('✅ driver_locations table exists');
    
    // Test 3: Check if customer_ratings table exists
    console.log('\n3. Checking customer_ratings table...');
    
    const { data: ratingsTables, error: ratingsTablesError } = await supabase
      .from('information_schema.tables')
      .select('table_name')
      .eq('table_name', 'customer_ratings')
      .eq('table_schema', 'public');
    
    if (ratingsTablesError) {
      console.error('Error checking customer_ratings table:', ratingsTablesError);
      return false;
    }
    
    if (!ratingsTables || ratingsTables.length === 0) {
      console.error('❌ customer_ratings table does not exist');
      return false;
    }
    
    console.log('✅ customer_ratings table exists');
    
    // Test 4: Check RLS policies
    console.log('\n4. Checking RLS policies...');
    
    const { data: rlsPolicies, error: rlsError } = await supabase
      .from('pg_policy')
      .select('polname')
      .ilike('polname', '%tracking%');
    
    if (rlsError) {
      console.error('Error checking RLS policies:', rlsError);
      return false;
    }
    
    if (rlsPolicies && rlsPolicies.length > 0) {
      console.log('✅ Tracking RLS policies exist');
    } else {
      console.log('⚠️  No tracking RLS policies found');
    }
    
    console.log('\n✅ All tests completed successfully!');
    return true;
    
  } catch (error) {
    console.error('Test failed with error:', error);
    return false;
  }
}

// Run the test
testPublicTracking()
  .then(success => {
    if (success) {
      console.log('\n🎉 Public tracking tests passed!');
    } else {
      console.log('\n❌ Public tracking tests failed.');
    }
    process.exit(success ? 0 : 1);
  })
  .catch(error => {
    console.error('Test failed with error:', error);
    process.exit(1);
  });