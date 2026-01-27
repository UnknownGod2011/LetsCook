import 'dart:io';

void main() async {
  print('🔧 Testing Serverpod Database Connection');
  print('=' * 50);
  
  // Test the exact connection that Serverpod would use
  print('\n📋 Connection Parameters:');
  print('Host: localhost');
  print('Port: 8090');
  print('Database: letscook_server');
  print('User: postgres');
  print('Password: 9F35gZZrupj96TiprYRy5qSyAO4dJbQb');
  
  // Test with psql using exact parameters
  print('\n🔍 Testing connection with exact Serverpod parameters...');
  
  final result = await Process.run('docker', [
    'exec',
    'letscook_server_server-postgres-1',
    'psql',
    '-h', 'localhost',
    '-p', '5432',  // Inside container, it's 5432
    '-U', 'postgres',
    '-d', 'letscook_server',
    '-c', 'SELECT current_database(), current_user, version();'
  ]);
  
  if (result.exitCode == 0) {
    print('✅ Connection successful!');
    print('Output:');
    print(result.stdout);
  } else {
    print('❌ Connection failed!');
    print('Error: ${result.stderr}');
  }
  
  // Test if we can create the migrations table
  print('\n🗄️ Testing migrations table creation...');
  final migrationTest = await Process.run('docker', [
    'exec',
    'letscook_server_server-postgres-1',
    'psql',
    '-U', 'postgres',
    '-d', 'letscook_server',
    '-c', '''
    CREATE TABLE IF NOT EXISTS serverpod_migrations (
      id SERIAL PRIMARY KEY,
      module VARCHAR(255) NOT NULL,
      version VARCHAR(255) NOT NULL,
      timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    );
    SELECT * FROM serverpod_migrations;
    '''
  ]);
  
  if (migrationTest.exitCode == 0) {
    print('✅ Migrations table test successful!');
    print('Output:');
    print(migrationTest.stdout);
  } else {
    print('❌ Migrations table test failed!');
    print('Error: ${migrationTest.stderr}');
  }
  
  print('\n🎯 Connection test completed!');
}