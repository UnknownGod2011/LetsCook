import 'package:postgres/postgres.dart';

void main() async {
  print('Testing PostgreSQL connection...');
  
  try {
    final connection = await Connection.open(
      Endpoint(
        host: 'localhost',
        port: 8090,
        database: 'letscook_server',
        username: 'postgres',
        // No password since we're using trust authentication
      ),
      settings: const ConnectionSettings(
        sslMode: SslMode.disable,
      ),
    );
    
    print('✅ Connection successful!');
    
    final result = await connection.execute('SELECT version()');
    print('PostgreSQL version: ${result.first.first}');
    
    await connection.close();
    print('✅ Connection closed successfully');
    
  } catch (e) {
    print('❌ Connection failed: $e');
  }
}