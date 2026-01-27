import 'dart:io';

void main() async {
  print('🔍 Testing Database Connection');
  print('=' * 40);
  
  // Test 1: Check if port 8090 is accessible
  print('\n📡 Test 1: Checking port 8090 accessibility...');
  try {
    final socket = await Socket.connect('localhost', 8090, timeout: Duration(seconds: 5));
    print('✅ Port 8090 is accessible');
    socket.destroy();
  } catch (e) {
    print('❌ Port 8090 is not accessible: $e');
    return;
  }
  
  // Test 2: Check Docker containers
  print('\n🐳 Test 2: Checking Docker containers...');
  final dockerResult = await Process.run('docker', ['ps', '--filter', 'name=postgres']);
  if (dockerResult.exitCode == 0) {
    print('✅ Docker containers running:');
    print(dockerResult.stdout);
  } else {
    print('❌ Docker command failed: ${dockerResult.stderr}');
  }
  
  // Test 3: Test PostgreSQL connection with psql (if available)
  print('\n🗄️ Test 3: Testing PostgreSQL connection...');
  final psqlResult = await Process.run('docker', [
    'exec', 
    'letscook_server_server-postgres-1', 
    'psql', 
    '-U', 'postgres', 
    '-d', 'letscook_server', 
    '-c', 'SELECT version();'
  ]);
  
  if (psqlResult.exitCode == 0) {
    print('✅ PostgreSQL connection successful:');
    print(psqlResult.stdout);
  } else {
    print('❌ PostgreSQL connection failed: ${psqlResult.stderr}');
  }
  
  print('\n🎯 Connection test completed!');
}