import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../blocs/subscription/subscription_bloc.dart';
import '../blocs/subscription/subscription_event.dart';
import 'revenuecat_service.dart';

class DonationService {
  static const String donationProductPrefix = 'donation_';
  
  // Donation product IDs
  static const String donation1 = '${donationProductPrefix}1';
  static const String donation3 = '${donationProductPrefix}3';
  static const String donation5 = '${donationProductPrefix}5';
  static const String donation10 = '${donationProductPrefix}10';
  static const String donation20 = '${donationProductPrefix}20';
  
  static Future<bool> processDonation(
    BuildContext context, 
    double amount, 
    String recipientName,
  ) async {
    try {
      // Get offerings from RevenueCat
      final offerings = await RevenueCatService.instance.getOfferings();
      
      if (offerings?.current != null) {
        // Find the appropriate donation package
        final productId = _getProductIdForAmount(amount);
        final package = offerings!.current!.availablePackages.firstWhere(
          (p) => p.storeProduct.identifier == productId,
          orElse: () => offerings.current!.availablePackages.first,
        );
        
        // Show donation confirmation dialog
        final confirmed = await _showDonationConfirmation(context, amount, recipientName);
        if (!confirmed) return false;
        
        // Process the donation through RevenueCat
        final result = await RevenueCatService.instance.purchasePackage(package);
        
        if (result.success) {
          // Show success message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.white),
                  const SizedBox(width: 8),
                  Text('Sent \$${amount.toStringAsFixed(2)} tip to $recipientName! 💝'),
                ],
              ),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          );
          return true;
        } else {
          // Show error message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(result.errorMessage ?? 'Donation failed'),
              backgroundColor: Colors.red,
            ),
          );
          return false;
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Donation service unavailable'),
            backgroundColor: Colors.orange,
          ),
        );
        return false;
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error processing donation: $e'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }
  }
  
  static String _getProductIdForAmount(double amount) {
    if (amount <= 1.0) return donation1;
    if (amount <= 3.0) return donation3;
    if (amount <= 5.0) return donation5;
    if (amount <= 10.0) return donation10;
    if (amount <= 20.0) return donation20;
    return donation20; // Default to highest tier for custom amounts
  }
  
  static Future<bool> _showDonationConfirmation(
    BuildContext context, 
    double amount, 
    String recipientName,
  ) async {
    return await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Row(
          children: [
            Icon(Icons.volunteer_activism, color: Colors.green),
            SizedBox(width: 8),
            Text('Confirm Donation'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'You are about to send a \$${amount.toStringAsFixed(2)} tip to $recipientName.',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green.withOpacity(0.3)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.green, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'This tip shows appreciation for their recipe and supports the community.',
                      style: TextStyle(fontSize: 14, color: Colors.green),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
            child: Text('Send \$${amount.toStringAsFixed(2)}'),
          ),
        ],
      ),
    ) ?? false;
  }
}