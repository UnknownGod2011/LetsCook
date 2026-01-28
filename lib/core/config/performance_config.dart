import 'package:flutter/foundation.dart';

class PerformanceConfig {
  // Animation settings for better performance
  static const Duration reducedAnimationDuration = Duration(milliseconds: 200);
  static const Duration standardAnimationDuration = Duration(milliseconds: 300);
  static const Duration slowAnimationDuration = Duration(milliseconds: 500);
  
  // Batch processing settings
  static const int smallBatchSize = 3;
  static const int mediumBatchSize = 5;
  static const int largeBatchSize = 8;
  
  // Delay settings for batch processing
  static const Duration shortDelay = Duration(milliseconds: 50);
  static const Duration mediumDelay = Duration(milliseconds: 100);
  static const Duration longDelay = Duration(milliseconds: 150);
  
  // Animation intensity settings
  static const double lowIntensity = 0.5;
  static const double mediumIntensity = 1.0;
  static const double highIntensity = 1.5;
  
  // Performance mode detection
  static bool get isLowPerformanceMode {
    // In debug mode, assume lower performance for emulator
    return kDebugMode;
  }
  
  // Get appropriate batch size based on performance mode
  static int get adaptiveBatchSize {
    return isLowPerformanceMode ? smallBatchSize : mediumBatchSize;
  }
  
  // Get appropriate delay based on performance mode
  static Duration get adaptiveDelay {
    return isLowPerformanceMode ? longDelay : mediumDelay;
  }
  
  // Get appropriate animation duration based on performance mode
  static Duration get adaptiveAnimationDuration {
    return isLowPerformanceMode ? reducedAnimationDuration : standardAnimationDuration;
  }
  
  // Get appropriate animation intensity based on performance mode
  static double get adaptiveIntensity {
    return isLowPerformanceMode ? lowIntensity : mediumIntensity;
  }
}