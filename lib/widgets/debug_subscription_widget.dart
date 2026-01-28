import 'package:flutter/material.dart';
import '../core/services/revenuecat_service.dart';
import '../core/services/ai_limit_service.dart';

class DebugSubscriptionWidget extends StatefulWidget {
  const DebugSubscriptionWidget({super.key});

  @override
  State<DebugSubscriptionWidget> createState() => _DebugSubscriptionWidgetState();
}

class _DebugSubscriptionWidgetState extends State<DebugSubscriptionWidget> {
  bool _isPremium = false;
  int _remainingCredits = 0;
  bool _isLoading = false;
  String _debugInfo = '';

  @override
  void initState() {
    super.initState();
    _checkSubscriptionStatus();
  }

  Future<void> _checkSubscriptionStatus() async {
    setState(() {
      _isLoading = true;
      _debugInfo = 'Checking subscription status...';
    });

    try {
      final revenueCatService = RevenueCatService.instance;
      
      // Force refresh
      final isPremium = await revenueCatService.refreshSubscriptionStatus();
      
      // Get usage stats
      final stats = await AILimitService.instance.getUsageStats();
      
      setState(() {
        _isPremium = isPremium;
        _remainingCredits = stats['remainingGenerations'] ?? 0;
        _debugInfo = 'Premium: $isPremium\nCredits: $_remainingCredits\nStats: $stats';
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _debugInfo = 'Error: $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(
                Icons.bug_report,
                color: Colors.orange[600],
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Debug: Subscription Status',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.orange[600],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          if (_isLoading)
            const Row(
              children: [
                SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                SizedBox(width: 8),
                Text('Loading...'),
              ],
            )
          else ...[
            Row(
              children: [
                Icon(
                  _isPremium ? Icons.star : Icons.star_border,
                  color: _isPremium ? Colors.amber : Colors.grey,
                  size: 16,
                ),
                const SizedBox(width: 4),
                Text(
                  _isPremium ? 'PREMIUM USER' : 'FREE USER',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: _isPremium ? Colors.amber[700] : Colors.grey[600],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            
            Text(
              'Credits: $_remainingCredits',
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 8),
            
            Text(
              'Debug Info:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _debugInfo,
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey[600],
                fontFamily: 'monospace',
              ),
            ),
          ],
          
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _checkSubscriptionStatus,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange[600],
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 8),
              ),
              child: const Text(
                'Refresh Status',
                style: TextStyle(fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}