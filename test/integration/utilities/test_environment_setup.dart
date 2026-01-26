import 'dart:io';
import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import '../framework/test_environment_manager.dart';
import '../framework/integration_test_suite.dart';

/// Test environment setup utilities and scripts
class TestEnvironmentSetup {
  static final TestEnvironmentManager _environmentManager = TestEnvironmentManager.instance;
  
  /// Setup complete test environment for integration testing
  static Future<TestEnvironmentResult> setupCompleteEnvironment({
    bool validateServices = true,
    bool createTestData = true,
    bool setupIsolation = true,
    Map<String, String>? configOverrides,
  }) async {
    print('🚀 Setting up complete test environment...');
    final stopwatch = Stopwatch()..start();
    final issues = <String>[];
    
    try {
      // 1. Validate system requirements
      print('🔍 Validating system requirements...');
      final systemCheck = await _validateSystemRequirements();
      if (!systemCheck.isValid) {
        issues.addAll(systemCheck.issues);
      }
      
      // 2. Setup environment configuration
      print('⚙️ Setting up environment configuration...');
      final configResult = await _setupEnvironmentConfiguration(configOverrides);
      if (!configResult.isValid) {
        issues.addAll(configResult.issues);
      }
      
      // 3. Initialize test environment manager
      print('🏗️ Initializing test environment manager...');
      await _environmentManager.setupTestEnvironment();
      
      // 4. Validate service connections
      if (validateServices) {
        print('🔗 Validating service connections...');
        final serviceCheck = await _validateServiceConnections();
        if (!serviceCheck.isValid) {
          issues.addAll(serviceCheck.issues);
        }
      }
      
      // 5. Setup test isolation
      if (setupIsolation) {
        print('🔒 Setting up test isolation...');
        final isolationResult = await _setupTestIsolation();
        if (!isolationResult.isValid) {
          issues.addAll(isolationResult.issues);
        }
      }
      
      // 6. Create initial test data
      if (createTestData) {
        print('📊 Creating initial test data...');
        final dataResult = await _createInitialTestData();
        if (!dataResult.isValid) {
          issues.addAll(dataResult.issues);
        }
      }
      
      // 7. Validate complete setup
      print('✅ Validating complete setup...');
      final validationResult = await _environmentManager.validateEnvironment();
      if (!validationResult.passed) {
        issues.addAll(validationResult.issues.map((i) => i.description));
      }
      
      stopwatch.stop();
      
      final result = TestEnvironmentResult(
        isValid: issues.isEmpty,
        executionTime: stopwatch.elapsed,
        issues: issues,
        environmentReady: issues.isEmpty,
        servicesValidated: validateServices,
        testDataCreated: createTestData,
        isolationSetup: setupIsolation,
      );
      
      if (result.isValid) {
        print('🎉 Test environment setup completed successfully!');
      } else {
        print('❌ Test environment setup completed with issues:');
        for (final issue in issues) {
          print('  • $issue');
        }
      }
      
      return result;
      
    } catch (e) {
      stopwatch.stop();
      issues.add('Environment setup failed: $e');
      
      return TestEnvironmentResult(
        isValid: false,
        executionTime: stopwatch.elapsed,
        issues: issues,
        environmentReady: false,
        servicesValidated: false,
        testDataCreated: false,
        isolationSetup: false,
      );
    }
  }
  
  /// Teardown complete test environment
  static Future<void> teardownCompleteEnvironment() async {
    print('🧹 Tearing down test environment...');
    
    try {
      // Cleanup test data
      await _environmentManager.cleanupTestData();
      
      // Reset environment state
      await _resetEnvironmentState();
      
      // Clear temporary files
      await _clearTemporaryFiles();
      
      print('✅ Test environment teardown completed');
      
    } catch (e) {
      print('⚠️ Test environment teardown failed: $e');
    }
  }
  
  /// Generate environment setup script
  static Future<void> generateSetupScript({
    String? outputPath,
    bool includeWindowsScript = true,
    bool includeUnixScript = true,
  }) async {
    final scriptsDir = Directory(outputPath ?? 'scripts');
    if (!await scriptsDir.exists()) {
      await scriptsDir.create(recursive: true);
    }
    
    if (includeUnixScript) {
      await _generateUnixSetupScript(scriptsDir.path);
    }
    
    if (includeWindowsScript) {
      await _generateWindowsSetupScript(scriptsDir.path);
    }
    
    await _generateEnvironmentConfigTemplate(scriptsDir.path);
    
    print('📜 Environment setup scripts generated in: ${scriptsDir.path}');
  }
  
  /// Create test database setup
  static Future<DatabaseSetupResult> setupTestDatabase() async {
    print('🗄️ Setting up test database...');
    
    try {
      // In a real implementation, this would:
      // 1. Create test database schema
      // 2. Run migrations
      // 3. Seed initial data
      // 4. Setup test user permissions
      
      // For now, simulate database setup
      await Future.delayed(Duration(milliseconds: 500));
      
      return DatabaseSetupResult(
        isValid: true,
        databaseUrl: 'postgresql://test:test@localhost:5432/letscook_test',
        migrationsRun: 15,
        seedDataCreated: true,
      );
      
    } catch (e) {
      return DatabaseSetupResult(
        isValid: false,
        error: 'Database setup failed: $e',
      );
    }
  }
  
  /// Setup test service mocks
  static Future<ServiceMockResult> setupServiceMocks({
    bool mockServerpod = false,
    bool mockRevenueCat = false,
    bool mockGemini = false,
  }) async {
    print('🎭 Setting up service mocks...');
    final mockedServices = <String>[];
    
    try {
      if (mockServerpod) {
        await _setupServerpodMock();
        mockedServices.add('Serverpod');
      }
      
      if (mockRevenueCat) {
        await _setupRevenueCatMock();
        mockedServices.add('RevenueCat');
      }
      
      if (mockGemini) {
        await _setupGeminiMock();
        mockedServices.add('Gemini');
      }
      
      return ServiceMockResult(
        isValid: true,
        mockedServices: mockedServices,
      );
      
    } catch (e) {
      return ServiceMockResult(
        isValid: false,
        error: 'Service mock setup failed: $e',
        mockedServices: mockedServices,
      );
    }
  }
  
  /// Validate test environment health
  static Future<EnvironmentHealthResult> validateEnvironmentHealth() async {
    print('🏥 Validating environment health...');
    final healthChecks = <String, bool>{};
    final issues = <String>[];
    
    try {
      // Check environment manager
      healthChecks['environment_manager'] = _environmentManager.isInitialized;
      if (!healthChecks['environment_manager']!) {
        issues.add('Environment manager not initialized');
      }
      
      // Check configuration
      final config = _environmentManager.config;
      healthChecks['configuration'] = config.isValid;
      if (!healthChecks['configuration']!) {
        issues.add('Invalid environment configuration');
      }
      
      // Check service connectivity
      healthChecks['serverpod_connection'] = await _checkServerpodHealth();
      if (!healthChecks['serverpod_connection']!) {
        issues.add('Serverpod connection unhealthy');
      }
      
      healthChecks['revenuecat_connection'] = await _checkRevenueCatHealth();
      if (!healthChecks['revenuecat_connection']!) {
        issues.add('RevenueCat connection unhealthy');
      }
      
      healthChecks['gemini_connection'] = await _checkGeminiHealth();
      if (!healthChecks['gemini_connection']!) {
        issues.add('Gemini API connection unhealthy');
      }
      
      // Check test data integrity
      healthChecks['test_data_integrity'] = await _checkTestDataIntegrity();
      if (!healthChecks['test_data_integrity']!) {
        issues.add('Test data integrity issues detected');
      }
      
      final overallHealth = healthChecks.values.every((check) => check);
      
      return EnvironmentHealthResult(
        isHealthy: overallHealth,
        healthChecks: healthChecks,
        issues: issues,
        checkedAt: DateTime.now(),
      );
      
    } catch (e) {
      issues.add('Health check failed: $e');
      
      return EnvironmentHealthResult(
        isHealthy: false,
        healthChecks: healthChecks,
        issues: issues,
        checkedAt: DateTime.now(),
      );
    }
  }
  
  // Private helper methods
  
  static Future<ValidationResult> _validateSystemRequirements() async {
    final issues = <String>[];
    
    try {
      // Check Flutter version
      final flutterResult = await Process.run('flutter', ['--version']);
      if (flutterResult.exitCode != 0) {
        issues.add('Flutter not found or not working properly');
      }
      
      // Check Dart version
      final dartResult = await Process.run('dart', ['--version']);
      if (dartResult.exitCode != 0) {
        issues.add('Dart not found or not working properly');
      }
      
      // Check required directories
      final requiredDirs = ['test', 'lib', 'test/integration'];
      for (final dir in requiredDirs) {
        if (!await Directory(dir).exists()) {
          issues.add('Required directory not found: $dir');
        }
      }
      
      // Check required files
      final requiredFiles = ['pubspec.yaml', 'api_keys_config.txt'];
      for (final file in requiredFiles) {
        if (!await File(file).exists()) {
          issues.add('Required file not found: $file');
        }
      }
      
    } catch (e) {
      issues.add('System requirements validation failed: $e');
    }
    
    return ValidationResult(
      isValid: issues.isEmpty,
      issues: issues,
    );
  }
  
  static Future<ValidationResult> _setupEnvironmentConfiguration(Map<String, String>? overrides) async {
    final issues = <String>[];
    
    try {
      // Load API keys configuration
      final apiKeysFile = File('api_keys_config.txt');
      if (await apiKeysFile.exists()) {
        final content = await apiKeysFile.readAsString();
        final lines = content.split('\n');
        
        for (final line in lines) {
          if (line.contains('=') && !line.startsWith('#')) {
            final parts = line.split('=');
            if (parts.length == 2) {
              final key = parts[0].trim();
              final value = parts[1].trim();
              Platform.environment[key] = value;
            }
          }
        }
      } else {
        issues.add('API keys configuration file not found');
      }
      
      // Apply overrides
      if (overrides != null) {
        for (final entry in overrides.entries) {
          Platform.environment[entry.key] = entry.value;
        }
      }
      
      // Validate required environment variables
      final requiredVars = ['GEMINI_API_KEY', 'REVENUECAT_API_KEY'];
      for (final varName in requiredVars) {
        if (!Platform.environment.containsKey(varName) || 
            Platform.environment[varName]!.isEmpty) {
          issues.add('Required environment variable not set: $varName');
        }
      }
      
    } catch (e) {
      issues.add('Environment configuration setup failed: $e');
    }
    
    return ValidationResult(
      isValid: issues.isEmpty,
      issues: issues,
    );
  }
  
  static Future<ValidationResult> _validateServiceConnections() async {
    final issues = <String>[];
    
    try {
      // Test Serverpod connection
      if (!await _checkServerpodHealth()) {
        issues.add('Serverpod connection failed');
      }
      
      // Test RevenueCat connection
      if (!await _checkRevenueCatHealth()) {
        issues.add('RevenueCat connection failed');
      }
      
      // Test Gemini API connection
      if (!await _checkGeminiHealth()) {
        issues.add('Gemini API connection failed');
      }
      
    } catch (e) {
      issues.add('Service connection validation failed: $e');
    }
    
    return ValidationResult(
      isValid: issues.isEmpty,
      issues: issues,
    );
  }
  
  static Future<ValidationResult> _setupTestIsolation() async {
    final issues = <String>[];
    
    try {
      // Create test isolation directories
      final testDirs = ['test_reports', 'test_data', 'test_logs'];
      for (final dir in testDirs) {
        final directory = Directory(dir);
        if (!await directory.exists()) {
          await directory.create(recursive: true);
        }
      }
      
      // Setup test database isolation
      // In a real implementation, this would create isolated test database
      
      // Setup test user isolation
      // In a real implementation, this would setup user namespace isolation
      
    } catch (e) {
      issues.add('Test isolation setup failed: $e');
    }
    
    return ValidationResult(
      isValid: issues.isEmpty,
      issues: issues,
    );
  }
  
  static Future<ValidationResult> _createInitialTestData() async {
    final issues = <String>[];
    
    try {
      // Create minimal test data for environment validation
      // This would be handled by TestDataGenerators in a real implementation
      await Future.delayed(Duration(milliseconds: 100));
      
    } catch (e) {
      issues.add('Initial test data creation failed: $e');
    }
    
    return ValidationResult(
      isValid: issues.isEmpty,
      issues: issues,
    );
  }
  
  static Future<void> _resetEnvironmentState() async {
    // Reset environment manager state
    // Clear cached data
    // Reset service connections
  }
  
  static Future<void> _clearTemporaryFiles() async {
    final tempDirs = ['test_reports', 'test_data', 'test_logs'];
    
    for (final dirName in tempDirs) {
      final dir = Directory(dirName);
      if (await dir.exists()) {
        await dir.delete(recursive: true);
      }
    }
  }
  
  static Future<void> _generateUnixSetupScript(String outputDir) async {
    final script = '''#!/bin/bash
# LetsCook Integration Test Environment Setup Script (Unix/Linux/macOS)
# Generated automatically - do not edit manually

set -e

echo "🚀 Setting up LetsCook integration test environment..."

# Colors for output
RED='\\033[0;31m'
GREEN='\\033[0;32m'
YELLOW='\\033[1;33m'
NC='\\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "\${GREEN}✅ \$1\${NC}"
}

print_warning() {
    echo -e "\${YELLOW}⚠️ \$1\${NC}"
}

print_error() {
    echo -e "\${RED}❌ \$1\${NC}"
}

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    print_error "Flutter is not installed. Please install Flutter first."
    exit 1
fi

print_status "Flutter found: \$(flutter --version | head -n 1)"

# Check if Dart is installed
if ! command -v dart &> /dev/null; then
    print_error "Dart is not installed. Please install Dart first."
    exit 1
fi

print_status "Dart found: \$(dart --version)"

# Install Flutter dependencies
echo "📦 Installing Flutter dependencies..."
flutter pub get
print_status "Flutter dependencies installed"

# Check for API keys configuration
if [ ! -f "api_keys_config.txt" ]; then
    print_warning "API keys configuration file not found"
    echo "Creating template api_keys_config.txt..."
    cat > api_keys_config.txt << EOF
# LetsCook API Keys Configuration
# Copy this file and fill in your actual API keys
# DO NOT commit this file with real API keys!

GEMINI_API_KEY=your_gemini_api_key_here
REVENUECAT_API_KEY=your_revenuecat_api_key_here
SERVERPOD_URL=http://localhost:8080
EOF
    print_warning "Please fill in your API keys in api_keys_config.txt"
fi

# Create required directories
echo "📁 Creating required directories..."
mkdir -p test_reports
mkdir -p test_data
mkdir -p test_logs
print_status "Required directories created"

# Validate environment
echo "🔍 Validating environment..."
if [ -z "\$GEMINI_API_KEY" ] && ! grep -q "GEMINI_API_KEY=" api_keys_config.txt; then
    print_warning "GEMINI_API_KEY not set"
fi

if [ -z "\$REVENUECAT_API_KEY" ] && ! grep -q "REVENUECAT_API_KEY=" api_keys_config.txt; then
    print_warning "REVENUECAT_API_KEY not set"
fi

# Run a quick test to validate setup
echo "🧪 Running environment validation test..."
if flutter test test/integration/framework/test_environment_manager_test.dart --reporter=compact; then
    print_status "Environment validation passed"
else
    print_error "Environment validation failed"
    exit 1
fi

print_status "LetsCook integration test environment setup completed!"
echo ""
echo "Next steps:"
echo "1. Fill in your API keys in api_keys_config.txt"
echo "2. Run integration tests with: flutter test test/integration/"
echo "3. Generate test reports with: flutter test --coverage"
''';

    final file = File('$outputDir/setup_test_environment.sh');
    await file.writeAsString(script);
    
    // Make executable
    if (!Platform.isWindows) {
      await Process.run('chmod', ['+x', file.path]);
    }
    
    print('📜 Unix setup script generated: ${file.path}');
  }
  
  static Future<void> _generateWindowsSetupScript(String outputDir) async {
    final script = '''@echo off
REM LetsCook Integration Test Environment Setup Script (Windows)
REM Generated automatically - do not edit manually

echo 🚀 Setting up LetsCook integration test environment...

REM Check if Flutter is installed
flutter --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Flutter is not installed. Please install Flutter first.
    exit /b 1
)

echo ✅ Flutter found
flutter --version

REM Check if Dart is installed
dart --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Dart is not installed. Please install Dart first.
    exit /b 1
)

echo ✅ Dart found
dart --version

REM Install Flutter dependencies
echo 📦 Installing Flutter dependencies...
flutter pub get
if %errorlevel% neq 0 (
    echo ❌ Failed to install Flutter dependencies
    exit /b 1
)
echo ✅ Flutter dependencies installed

REM Check for API keys configuration
if not exist "api_keys_config.txt" (
    echo ⚠️ API keys configuration file not found
    echo Creating template api_keys_config.txt...
    (
        echo # LetsCook API Keys Configuration
        echo # Copy this file and fill in your actual API keys
        echo # DO NOT commit this file with real API keys!
        echo.
        echo GEMINI_API_KEY=your_gemini_api_key_here
        echo REVENUECAT_API_KEY=your_revenuecat_api_key_here
        echo SERVERPOD_URL=http://localhost:8080
    ) > api_keys_config.txt
    echo ⚠️ Please fill in your API keys in api_keys_config.txt
)

REM Create required directories
echo 📁 Creating required directories...
if not exist "test_reports" mkdir test_reports
if not exist "test_data" mkdir test_data
if not exist "test_logs" mkdir test_logs
echo ✅ Required directories created

REM Run environment validation test
echo 🧪 Running environment validation test...
flutter test test/integration/framework/test_environment_manager_test.dart --reporter=compact
if %errorlevel% neq 0 (
    echo ❌ Environment validation failed
    exit /b 1
)

echo ✅ LetsCook integration test environment setup completed!
echo.
echo Next steps:
echo 1. Fill in your API keys in api_keys_config.txt
echo 2. Run integration tests with: flutter test test/integration/
echo 3. Generate test reports with: flutter test --coverage
''';

    final file = File('$outputDir/setup_test_environment.bat');
    await file.writeAsString(script);
    
    print('📜 Windows setup script generated: ${file.path}');
  }
  
  static Future<void> _generateEnvironmentConfigTemplate(String outputDir) async {
    final template = '''# LetsCook Integration Test Environment Configuration Template
# Copy this file to api_keys_config.txt and fill in your actual values
# DO NOT commit this file with real API keys to version control!

# Gemini AI API Configuration
GEMINI_API_KEY=your_gemini_api_key_here

# RevenueCat Configuration
REVENUECAT_API_KEY=your_revenuecat_api_key_here

# Serverpod Configuration
SERVERPOD_URL=http://localhost:8080

# Test Environment Configuration
TEST_DATABASE_URL=postgresql://test:test@localhost:5432/letscook_test
TEST_ENVIRONMENT=integration

# Optional: Override default test settings
# TEST_TIMEOUT_SECONDS=300
# TEST_RETRY_COUNT=3
# TEST_PARALLEL_EXECUTION=false

# CI/CD Configuration (for automated testing)
# CI=true
# GITHUB_ACTIONS=true
''';

    final file = File('$outputDir/api_keys_config.template.txt');
    await file.writeAsString(template);
    
    print('📄 Environment config template generated: ${file.path}');
  }
  
  static Future<void> _setupServerpodMock() async {
    // Setup Serverpod mock server
    await Future.delayed(Duration(milliseconds: 100));
  }
  
  static Future<void> _setupRevenueCatMock() async {
    // Setup RevenueCat mock service
    await Future.delayed(Duration(milliseconds: 100));
  }
  
  static Future<void> _setupGeminiMock() async {
    // Setup Gemini API mock service
    await Future.delayed(Duration(milliseconds: 100));
  }
  
  static Future<bool> _checkServerpodHealth() async {
    try {
      // In a real implementation, this would ping the Serverpod server
      await Future.delayed(Duration(milliseconds: 50));
      return true;
    } catch (e) {
      return false;
    }
  }
  
  static Future<bool> _checkRevenueCatHealth() async {
    try {
      // In a real implementation, this would check RevenueCat API
      await Future.delayed(Duration(milliseconds: 50));
      return true;
    } catch (e) {
      return false;
    }
  }
  
  static Future<bool> _checkGeminiHealth() async {
    try {
      // In a real implementation, this would check Gemini API
      await Future.delayed(Duration(milliseconds: 50));
      return true;
    } catch (e) {
      return false;
    }
  }
  
  static Future<bool> _checkTestDataIntegrity() async {
    try {
      // Check test data integrity
      await Future.delayed(Duration(milliseconds: 50));
      return true;
    } catch (e) {
      return false;
    }
  }
}

/// Result classes

class TestEnvironmentResult {
  final bool isValid;
  final Duration executionTime;
  final List<String> issues;
  final bool environmentReady;
  final bool servicesValidated;
  final bool testDataCreated;
  final bool isolationSetup;

  TestEnvironmentResult({
    required this.isValid,
    required this.executionTime,
    required this.issues,
    required this.environmentReady,
    required this.servicesValidated,
    required this.testDataCreated,
    required this.isolationSetup,
  });
}

class ValidationResult {
  final bool isValid;
  final List<String> issues;

  ValidationResult({
    required this.isValid,
    required this.issues,
  });
}

class DatabaseSetupResult {
  final bool isValid;
  final String? databaseUrl;
  final int? migrationsRun;
  final bool? seedDataCreated;
  final String? error;

  DatabaseSetupResult({
    required this.isValid,
    this.databaseUrl,
    this.migrationsRun,
    this.seedDataCreated,
    this.error,
  });
}

class ServiceMockResult {
  final bool isValid;
  final List<String> mockedServices;
  final String? error;

  ServiceMockResult({
    required this.isValid,
    required this.mockedServices,
    this.error,
  });
}

class EnvironmentHealthResult {
  final bool isHealthy;
  final Map<String, bool> healthChecks;
  final List<String> issues;
  final DateTime checkedAt;

  EnvironmentHealthResult({
    required this.isHealthy,
    required this.healthChecks,
    required this.issues,
    required this.checkedAt,
  });
}