// Simple script to test the database fix
// Run this after applying the database constraint fix

const { createClient } = require('@supabase/supabase-js');

// Replace with your Supabase credentials
const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL;
const supabaseKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

if (!supabaseUrl || !supabaseKey) {
  console.error('Missing Supabase credentials. Please set NEXT_PUBLIC_SUPABASE_URL and NEXT_PUBLIC_SUPABASE_ANON_KEY environment variables.');
  process.exit(1);
}

const supabase = createClient(supabaseUrl, supabaseKey);

async function testDatabaseFix() {
  console.log('Testing database constraint fix...');
  
  try {
    // Test creating a simple task
    const testTask = {
      title: 'Test Task',
      pickup_location: 'Test Pickup',
      dropoff_location: 'Test Dropoff',
      pickup_date: new Date().toISOString().split('T')[0],
      customer_name: 'Test Customer',
      customer_phone: '+905551234567',
      created_by: '00000000-0000-0000-0000-000000000000' // Placeholder UUID
    };
    
    console.log('Attempting to insert test task...');
    const { data, error } = await supabase
      .from('tasks')
      .insert(testTask)
      .select();
    
    if (error) {
      console.error('Error inserting test task:', error);
      return false;
    }
    
    console.log('Test task inserted successfully:', data);
    
    // Clean up - delete the test task
    if (data && data[0]) {
      await supabase
        .from('tasks')
        .delete()
        .eq('id', data[0].id);
      
      console.log('Test task cleaned up.');
    }
    
    return true;
  } catch (error) {
    console.error('Unexpected error:', error);
    return false;
  }
}

// Run the test
testDatabaseFix()
  .then(success => {
    if (success) {
      console.log('Database fix test completed successfully!');
    } else {
      console.log('Database fix test failed.');
    }
    process.exit(success ? 0 : 1);
  })
  .catch(error => {
    console.error('Test failed with error:', error);
    process.exit(1);
  });