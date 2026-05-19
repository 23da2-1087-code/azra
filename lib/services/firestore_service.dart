import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/app_order.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class FirestoreService {
  FirestoreService._();

  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static Stream<List<Product>> watchProducts({String? category}) {
    Query<Map<String, dynamic>> query = _db.collection('products');

    if (category != null) {
      query = query.where('category', isEqualTo: category);
    } else {
      query = query.orderBy('name');
    }

    return query.snapshots().map((snapshot) {
      final products = <Product>[];
      for (final doc in snapshot.docs) {
        final data = doc.data();
        final product = Product.fromMap(data, doc.id);
        if (product.name.isNotEmpty && data['catalog'] == productCatalogName) {
          products.add(product);
        }
      }
      products.sort((a, b) => a.name.compareTo(b.name));
      return products;
    });
  }

  static Future<void> seedProductsIfNeeded() async {
    final collection = _db.collection('products');
    final firstProduct = await collection.limit(1).get();

    if (firstProduct.docs.isNotEmpty) return;

    final batch = _db.batch();
    for (final product in allProducts) {
      batch.set(collection.doc(product.id), product.toMap());
    }
    await batch.commit();
  }

  static Future<void> syncCatalogProducts() async {
    final collection = _db.collection('products');
    final batch = _db.batch();

    for (final product in allProducts) {
      batch.set(collection.doc(product.id), {
        ...product.toMap(),
        'createdFromApp': true,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    }

    await batch.commit();
  }

  static Stream<List<CartItem>> watchCart(String uid) {
    return _db
        .collection('users')
        .doc(uid)
        .collection('cart')
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map((snapshot) {
          final items = <CartItem>[];
          for (final doc in snapshot.docs) {
            final data = doc.data();
            if (data['catalog'] != productCatalogName) continue;
            final item = CartItem.fromMap(data, doc.id);
            if (item.product.name.isNotEmpty) items.add(item);
          }
          return items;
        });
  }

  static Future<List<CartItem>> fetchCart(String uid) async {
    final snapshot = await _db
        .collection('users')
        .doc(uid)
        .collection('cart')
        .orderBy('updatedAt', descending: true)
        .get();

    final items = <CartItem>[];
    for (final doc in snapshot.docs) {
      final data = doc.data();
      if (data['catalog'] != productCatalogName) continue;
      final item = CartItem.fromMap(data, doc.id);
      if (item.product.name.isNotEmpty) items.add(item);
    }
    return items;
  }

  static Future<void> addCartItem({
    required String uid,
    required Product product,
    int quantity = 1,
  }) async {
    final cartDoc = _db
        .collection('users')
        .doc(uid)
        .collection('cart')
        .doc(product.id);

    await _db.runTransaction((transaction) async {
      final snapshot = await transaction.get(cartDoc);
      final currentQuantity =
          (snapshot.data()?['quantity'] as num?)?.toInt() ?? 0;
      final nextQuantity = (currentQuantity + quantity).clamp(1, 99).toInt();

      transaction.set(cartDoc, {
        ...product.toMap(),
        'productId': product.id,
        'quantity': nextQuantity,
        'lineTotal': product.price * nextQuantity,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    });
  }

  static Future<void> updateCartQuantity({
    required String uid,
    required Product product,
    required int quantity,
  }) async {
    final cartDoc = _db
        .collection('users')
        .doc(uid)
        .collection('cart')
        .doc(product.id);

    if (quantity <= 0) {
      await cartDoc.delete();
      return;
    }

    await cartDoc.set({
      ...product.toMap(),
      'productId': product.id,
      'quantity': quantity.clamp(1, 99).toInt(),
      'lineTotal': product.price * quantity.clamp(1, 99).toInt(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  static Future<void> removeCartItem({
    required String uid,
    required String productId,
  }) {
    return _db
        .collection('users')
        .doc(uid)
        .collection('cart')
        .doc(productId)
        .delete();
  }

  static Future<void> clearCart(String uid) async {
    final snapshot = await _db
        .collection('users')
        .doc(uid)
        .collection('cart')
        .limit(100)
        .get();

    final batch = _db.batch();
    for (final doc in snapshot.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }

  static Future<void> saveUserProfile({
    required String uid,
    required String name,
    required String email,
  }) {
    return _db.collection('users').doc(uid).set({
      'uid': uid,
      'name': name,
      'email': email,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  static Future<void> updateLastLogin({
    required String uid,
    required String email,
  }) {
    return _db.collection('users').doc(uid).set({
      'uid': uid,
      'email': email,
      'lastLoginAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  static Stream<DocumentSnapshot<Map<String, dynamic>>> watchUserProfile(
    String uid,
  ) {
    return _db.collection('users').doc(uid).snapshots();
  }

  static Future<void> saveOrder({
    required String uid,
    required String name,
    required String address,
    required String city,
    required String phone,
    required List<CartItem> items,
  }) {
    final subtotal = items.fold<double>(
      0,
      (total, item) => total + item.lineTotal,
    );
    const shipping = 50.0;

    return _db.collection('orders').add({
      'uid': uid,
      'customer': {
        'name': name,
        'address': address,
        'city': city,
        'phone': phone,
      },
      'items': items.map((item) => item.toMap()).toList(),
      'itemCount': items.fold<int>(0, (total, item) => total + item.quantity),
      'subtotal': subtotal,
      'shipping': shipping,
      'total': subtotal + shipping,
      'status': 'placed',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  static Future<void> saveOrderRecord({
    required String uid,
    required AppOrder order,
  }) {
    return _db.collection('orders').doc(order.id).set({
      ...order.toMap(),
      'uid': uid,
      'createdAt': Timestamp.fromDate(order.createdAt),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  static Future<List<AppOrder>> fetchOrders(String uid) async {
    final snapshot = await _db
        .collection('orders')
        .where('uid', isEqualTo: uid)
        .get();

    final orders = snapshot.docs
        .map((doc) => AppOrder.fromMap(doc.data(), doc.id, synced: true))
        .where((order) => order.items.isNotEmpty)
        .toList();
    orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return orders;
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> watchOrders(String uid) {
    return _db.collection('orders').where('uid', isEqualTo: uid).snapshots();
  }
}
