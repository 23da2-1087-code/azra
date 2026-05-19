import 'cart_item.dart';

class AppOrder {
  final String id;
  final String customerName;
  final String address;
  final String city;
  final String phone;
  final List<CartItem> items;
  final double subtotal;
  final double shipping;
  final double total;
  final String status;
  final DateTime createdAt;
  final bool synced;

  const AppOrder({
    required this.id,
    required this.customerName,
    required this.address,
    required this.city,
    required this.phone,
    required this.items,
    required this.subtotal,
    required this.shipping,
    required this.total,
    required this.status,
    required this.createdAt,
    required this.synced,
  });

  factory AppOrder.fromMap(
    Map<String, dynamic> map,
    String fallbackId, {
    bool synced = true,
  }) {
    final customer = (map['customer'] as Map?)?.cast<String, dynamic>() ?? {};
    final rawItems = map['items'] as List? ?? const [];
    final createdAt = _readDate(map['createdAt']) ?? _readDate(map['placedAt']);

    return AppOrder(
      id: (map['id'] ?? fallbackId).toString(),
      customerName: (customer['name'] ?? map['customerName'] ?? '').toString(),
      address: (customer['address'] ?? map['address'] ?? '').toString(),
      city: (customer['city'] ?? map['city'] ?? '').toString(),
      phone: (customer['phone'] ?? map['phone'] ?? '').toString(),
      items: rawItems
          .whereType<Map>()
          .map((item) => CartItem.fromMap(item.cast<String, dynamic>(), ''))
          .where((item) => item.product.name.isNotEmpty)
          .toList(),
      subtotal: (map['subtotal'] as num?)?.toDouble() ?? 0,
      shipping: (map['shipping'] as num?)?.toDouble() ?? 0,
      total: (map['total'] as num?)?.toDouble() ?? 0,
      status: (map['status'] ?? 'placed').toString(),
      createdAt: createdAt ?? DateTime.now(),
      synced: synced,
    );
  }

  int get itemCount {
    return items.fold<int>(0, (total, item) => total + item.quantity);
  }

  String get displayId {
    final compact = id.replaceAll(RegExp(r'[^0-9A-Za-z]'), '');
    if (compact.length <= 6) return compact.toUpperCase();
    return compact.substring(compact.length - 6).toUpperCase();
  }

  AppOrder copyWith({String? id, bool? synced}) {
    return AppOrder(
      id: id ?? this.id,
      customerName: customerName,
      address: address,
      city: city,
      phone: phone,
      items: items,
      subtotal: subtotal,
      shipping: shipping,
      total: total,
      status: status,
      createdAt: createdAt,
      synced: synced ?? this.synced,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customer': {
        'name': customerName,
        'address': address,
        'city': city,
        'phone': phone,
      },
      'items': items.map((item) => item.toMap()).toList(),
      'itemCount': itemCount,
      'subtotal': subtotal,
      'shipping': shipping,
      'total': total,
      'status': status,
      'placedAt': createdAt.toIso8601String(),
    };
  }

  static DateTime? _readDate(dynamic value) {
    if (value is DateTime) return value;
    if (value is String) return DateTime.tryParse(value);
    try {
      final converted = (value as dynamic).toDate();
      if (converted is DateTime) return converted;
    } catch (_) {
      return null;
    }
    return null;
  }
}
