/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;

enum SubscriptionStatus implements _i1.SerializableModel {
  free,
  premium,
  lifetime;

  static SubscriptionStatus fromJson(int index) {
    switch (index) {
      case 0:
        return SubscriptionStatus.free;
      case 1:
        return SubscriptionStatus.premium;
      case 2:
        return SubscriptionStatus.lifetime;
      default:
        throw ArgumentError(
            'Value "$index" cannot be converted to "SubscriptionStatus"');
    }
  }

  @override
  int toJson() => index;

  @override
  String toString() => name;
}
