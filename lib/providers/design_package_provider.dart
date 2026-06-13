import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/services/supabase_service.dart';
import '../data/models/design_package_model.dart';

// Featured Design Packages Provider
final featuredPackagesProvider = FutureProvider<List<DesignPackage>>((ref) async {
  try {
    final response = await SupabaseService.getDesignPackages(isFeatured: true);
    return response.map((json) => DesignPackage.fromJson(json)).toList();
  } catch (e) {
    return [];
  }
});

// All Design Packages Provider
final allPackagesProvider = FutureProvider<List<DesignPackage>>((ref) async {
  try {
    final response = await SupabaseService.getDesignPackages();
    return response.map((json) => DesignPackage.fromJson(json)).toList();
  } catch (e) {
    return [];
  }
});

// Package by ID Provider
final packageByIdProvider = FutureProvider.family<DesignPackage?, String>((ref, packageId) async {
  try {
    final response = await SupabaseService.getPackageById(packageId);
    return DesignPackage.fromJson(response);
  } catch (e) {
    return null;
  }
});


Future<List<Map<String, dynamic>>> getMyDesigns(String userId) async {
  return await SupabaseService.getCart(userId)
      .then((items) => items.where((i) => i['is_package'] == true).toList());
}

Future<void> removeItem(String cartId) async {
  await SupabaseService.removeFromCart(cartId);
}

// Packages by Room Type Provider
final packagesByRoomTypeProvider = FutureProvider.family<List<DesignPackage>, String>((ref, roomType) async {
  try {
    final response = await SupabaseService.getDesignPackages(roomType: roomType);
    return response.map((json) => DesignPackage.fromJson(json)).toList();
  } catch (e) {
    return [];
  }
});