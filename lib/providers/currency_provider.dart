import 'package:flutter_riverpod/flutter_riverpod.dart';

// A provider that delivers the global currency symbol.
final currencySymbolProvider = Provider<String>((ref) => '₹');
