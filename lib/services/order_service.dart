import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/app_order.dart';
import '../models/cart_item.dart';
import 'cart_service.dart';
import 'firebase_availability.dart';
import 'firestore_service.dart';

class OrderService extends ChangeNotifier {
  OrderService._();

  static final OrderService instance = OrderService._();

  final List<AppOrder> _orders = [];
  bool _remoteLoaded = false;

  List<AppOrder> get orders {
    final sorted = List<AppOrder>.from(_orders);
    sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return List.unmodifiable(sorted);
  }

  Future<void> loadOrders() async {
    final uid = FirebaseAvailability.currentUid;
    if (uid == null || _remoteLoaded) return;

    _remoteLoaded = true;
    try {
      final remoteOrders = await FirestoreService.fetchOrders(uid);
      for (final order in remoteOrders) {
        _upsert(order.copyWith(synced: true), notify: false);
      }
      notifyListeners();
    } catch (_) {
      // Local orders remain available if Firestore cannot be reached.
    }
  }

  Future<AppOrder> placeOrder({
    required String customerName,
    required String address,
    required String city,
    required String phone,
    required List<CartItem> items,
  }) async {
    const shipping = 50.0;
    final orderItems = List<CartItem>.from(items);
    final subtotal = CartService.instance.totalOf(orderItems);
    final now = DateTime.now();
    final order = AppOrder(
      id: 'order-${now.millisecondsSinceEpoch}',
      customerName: customerName,
      address: address,
      city: city,
      phone: phone,
      items: orderItems,
      subtotal: subtotal,
      shipping: shipping,
      total: subtotal + shipping,
      status: 'placed',
      createdAt: now,
      synced: false,
    );

    _upsert(order);

    final uid = FirebaseAvailability.currentUid;
    if (uid != null) {
      unawaited(_syncOrder(uid: uid, order: order));
    }

    return order;
  }

  Future<void> _syncOrder({
    required String uid,
    required AppOrder order,
  }) async {
    try {
      await FirestoreService.saveOrderRecord(uid: uid, order: order);
      _upsert(order.copyWith(synced: true));
    } catch (_) {
      // The order is already visible locally. Firestore can be fixed/deployed later.
    }
  }

  void _upsert(AppOrder order, {bool notify = true}) {
    final index = _orders.indexWhere((item) => item.id == order.id);
    if (index == -1) {
      _orders.add(order);
    } else {
      _orders[index] = order;
    }

    if (notify) notifyListeners();
  }
}
