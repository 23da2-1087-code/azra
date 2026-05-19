import 'dart:async';

import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import 'firebase_availability.dart';
import 'firestore_service.dart';

class CartService extends ChangeNotifier {
  CartService._();

  static final CartService instance = CartService._();

  final Map<String, CartItem> _guestItems = {};

  List<CartItem> get items => List.unmodifiable(_guestItems.values);

  List<CartItem> get guestItems => _guestItems.values.toList();

  double totalOf(List<CartItem> items) {
    return items.fold<double>(0, (total, item) => total + item.lineTotal);
  }

  Stream<List<CartItem>> watchCurrentCart() {
    return Stream.value(guestItems);
  }

  Future<void> addProduct(Product product) async {
    _addGuestProduct(product);

    final uid = FirebaseAvailability.currentUid;
    if (uid != null) {
      unawaited(
        FirestoreService.addCartItem(
          uid: uid,
          product: product,
        ).catchError((_) {}),
      );
    }
  }

  Future<void> loadSavedCart() async {
    final uid = FirebaseAvailability.currentUid;
    if (uid == null) return;

    try {
      final savedItems = await FirestoreService.fetchCart(uid);
      if (savedItems.isEmpty) return;

      for (final item in savedItems) {
        _guestItems.putIfAbsent(item.product.id, () => item);
      }
      notifyListeners();
    } catch (_) {
      // Cart still works locally if Firestore is unavailable.
    }
  }

  Future<void> updateQuantity(Product product, int quantity) async {
    _updateGuestProduct(product, quantity);

    final uid = FirebaseAvailability.currentUid;
    if (uid != null) {
      unawaited(
        FirestoreService.updateCartQuantity(
          uid: uid,
          product: product,
          quantity: quantity,
        ).catchError((_) {}),
      );
    }
  }

  Future<void> removeProduct(Product product) async {
    _guestItems.remove(product.id);
    notifyListeners();

    final uid = FirebaseAvailability.currentUid;
    if (uid != null) {
      unawaited(
        FirestoreService.removeCartItem(
          uid: uid,
          productId: product.id,
        ).catchError((_) {}),
      );
    }
  }

  Future<void> clear() async {
    _guestItems.clear();
    notifyListeners();

    final uid = FirebaseAvailability.currentUid;
    if (uid != null) {
      unawaited(FirestoreService.clearCart(uid).catchError((_) {}));
    }
  }

  void _addGuestProduct(Product product) {
    final current = _guestItems[product.id];
    final quantity = ((current?.quantity ?? 0) + 1).clamp(1, 99).toInt();
    _guestItems[product.id] = CartItem(product: product, quantity: quantity);
    notifyListeners();
  }

  void _updateGuestProduct(Product product, int quantity) {
    if (quantity <= 0) {
      _guestItems.remove(product.id);
    } else {
      _guestItems[product.id] = CartItem(
        product: product,
        quantity: quantity.clamp(1, 99).toInt(),
      );
    }
    notifyListeners();
  }
}
