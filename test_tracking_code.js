// Test script to verify tracking code functionality
// Run this script to test if tracking codes are working properly

const { createClient } = require('@supabase/supabase-js');

// Replace with your Supabase credentials
const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL;
const supabaseKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

if (!supabaseUrl || !supabaseKey) {
  console.error('Missing Supabase credentials. Please set NEXT_PUBLIC_SUPABASE_URL and NEXT_PUBLIC_SUPABASE_ANON_KEY environment variables.');
  process.exit(1);
}

const supabase = createClient(supabaseUrl, supabaseKey);

async function testTrackingCode(trackingCode) {
  console.log(`Testing tracking code: ${trackingCode}`);
  
  try {
    // Test 1: Check if tracking link exists and is valid
    console.log('\n1. Checking tracking link...');
    
    const { data: trackingLink, error: trackingError } = await supabase
      .from('tracking_links')
      .select(`
        *,
        tasks!inner (*)
      `)
      .eq('tracking_code', trackingCode)
      .eq('is_active', true)
      .gte('expires_at', new Date().toISOString())
      .single();

    if (trackingError) {
      console.error('❌ Tracking link error:', trackingError.message);
      return false;
    }

    if (!trackingLink) {
      console.error('❌ Tracking link not found or expired');
      return false;
    }

    console.log('✅ Tracking link is valid');
    console.log(`   Task: ${trackingLink.tasks.title}`);
    console.log(`   Status: ${trackingLink.tasks.status}`);
    console.log(`   Expires: ${trackingLink.expires_at}`);

    // Test 2: Check if driver is assigned
    console.log('\n2. Checking driver information...');
    
    if (trackingLink.tasks.assigned_driver_id) {
      const { data: driverData, error: driverError } = await supabase
        .from('profiles')
        .select(`
          *,
          drivers!inner (*)
        `)
        .eq('id', trackingLink.tasks.assigned_driver_id)
        .single();

      if (driverError) {
        console.error('⚠️  Driver information error:', driverError.message);
      } else if (driverData) {
        console.log('✅ Driver assigned');
        console.log(`   Name: ${driverData.full_name}`);
        console.log(`   Phone: ${driverData.drivers?.phone || 'N/A'}`);
        console.log(`   Vehicle: ${driverData.drivers?.vehicle_plate || 'N/A'}`);
      }
    } else {
      console.log('⚠️  No driver assigned to this task');
    }

    // Test 3: Check for driver locations
    console.log('\n3. Checking driver location...');
    
    if (trackingLink.tasks.assigned_driver_id) {
      const oneHourAgo = new Date(Date.now() - 60 * 60 * 1000).toISOString();
      
      const { data: locationData, error: locationError } = await supabase
        .from('driver_locations')
        .select('*')
        .eq('driver_id', trackingLink.tasks.assigned_driver_id)
        .gte('timestamp', oneHourAgo)
        .order('timestamp', { ascending: false })
        .limit(1)
        .single();

      if (locationError) {
        console.log('⚠️  No recent location data found');
      } else if (locationData) {
        console.log('✅ Recent location data found');
        console.log(`   Latitude: ${locationData.latitude}`);
        console.log(`   Longitude: ${locationData.longitude}`);
        console.log(`   Timestamp: ${locationData.timestamp}`);
        console.log(`   Speed: ${locationData.speed || 'N/A'} km/h`);
      }
    } else {
      console.log('⚠️  No driver assigned, skipping location check');
    }

    // Test 4: Check for driver photos
    console.log('\n4. Checking driver photos...');
    
    if (trackingLink.tasks.assigned_driver_id) {
      const { data: photoData, error: photoError } = await supabase
        .from('driver_photos')
        .select('photo_url')
        .eq('driver_id', trackingLink.tasks.assigned_driver_id)
        .eq('is_active', true)
        .single();

      if (photoError) {
        console.log('⚠️  No driver photo found');
      } else if (photoData) {
        console.log('✅ Driver photo found');
        console.log(`   Photo URL: ${photoData.photo_url}`);
      }
    } else {
      console.log('⚠️  No driver assigned, skipping photo check');
    }

    console.log('\n✅ All tests completed successfully!');
    return true;

  } catch (error) {
    console.error('Test failed with error:', error);
    return false;
  }
}

// Get tracking code from command line arguments
const trackingCode = process.argv[2];

if (!trackingCode) {
  console.log('Usage: node test_tracking_code.js <tracking_code>');
  console.log('Example: node test_tracking_code.js ABCD1234');
  process.exit(1);
}

// Run the test
testTrackingCode(trackingCode)
  .then(success => {
    if (success) {
      console.log('\n🎉 Tracking code test passed!');
    } else {
      console.log('\n❌ Tracking code test failed.');
    }
    process.exit(success ? 0 : 1);
  })
  .catch(error => {
    console.error('Test failed with error:', error);
    process.exit(1);
  });