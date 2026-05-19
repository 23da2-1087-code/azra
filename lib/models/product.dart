class Product {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final String category;
  final String description;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.description,
  });

  factory Product.fromMap(Map<String, dynamic> map, String fallbackId) {
    final imageUrl = (map['imageUrl'] ?? map['photoLink'] ?? '').toString();

    return Product(
      id: (map['id'] ?? fallbackId).toString(),
      name: (map['name'] ?? '').toString(),
      price: (map['price'] as num?)?.toDouble() ?? 0,
      imageUrl: imageUrl,
      category: (map['category'] ?? '').toString(),
      description: (map['description'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'imageUrl': imageUrl,
      'photoLink': imageUrl,
      'imageSource': 'local-asset',
      'isStoreProduct': true,
      'catalog': productCatalogName,
      'category': category,
      'description': description,
      'updatedAt': DateTime.now().toIso8601String(),
    };
  }
}

const String productCatalogName = 'asset-fashion-store';

final List<Product> allProducts = [
  Product(
    id: 'product-001',
    name: 'Classic White Cotton T-Shirt',
    price: 950.00,
    imageUrl: 'assets/images/classic_white_cotton_tshirt.jpg',
    category: 'Men',
    description:
        'A breathable cotton crew neck t-shirt with a clean regular fit, soft hand feel, and easy everyday styling.',
  ),
  Product(
    id: 'product-002',
    name: 'Blue Slim Fit Denim Jeans',
    price: 1850.00,
    imageUrl: 'assets/images/blue_slim_fit_denim_jeans.jpg',
    category: 'Men',
    description:
        'Mid-blue stretch denim jeans with a slim leg, classic five-pocket styling, and a polished casual finish.',
  ),
  Product(
    id: 'product-003',
    name: 'Floral Summer Dress',
    price: 2650.00,
    imageUrl: 'assets/images/floral_summer_dress.jpg',
    category: 'Dresses',
    description:
        'A lightweight floral dress with a flattering waist, soft movement, and a breezy shape for daytime outings.',
  ),
  Product(
    id: 'product-004',
    name: 'Black Leather Jacket',
    price: 5400.00,
    imageUrl: 'assets/images/black_leather_jacket.jpg',
    category: 'Men',
    description:
        'A structured black biker jacket with zip details, a sharp collar, and a confident streetwear look.',
  ),
  Product(
    id: 'product-005',
    name: 'White Street Sneakers',
    price: 3200.00,
    imageUrl: 'assets/images/white_street_sneakers.jpg',
    category: 'Shoes',
    description:
        'Clean white sneakers with cushioned comfort, durable soles, and versatile styling for daily outfits.',
  ),
  Product(
    id: 'product-006',
    name: 'Kids Cotton Hoodie',
    price: 1450.00,
    imageUrl: 'assets/images/kids_cotton_hoodie.jpg',
    category: 'Kids',
    description:
        'A soft cotton-blend kids hoodie with a cozy hood, relaxed sleeves, and easy layering comfort.',
  ),
  Product(
    id: 'product-007',
    name: 'Tan Leather Handbag',
    price: 4550.00,
    imageUrl: 'assets/images/tan_leather_handbag.jpg',
    category: 'Accessories',
    description:
        'A tan leather handbag with structured handles, roomy storage, and a polished finish for work or weekends.',
  ),
  Product(
    id: 'product-008',
    name: 'Aviator Sunglasses',
    price: 1100.00,
    imageUrl: 'assets/images/aviator_sunglasses.jpg',
    category: 'Accessories',
    description:
        'Lightweight aviator sunglasses with slim metal frames, tinted lenses, and a timeless accessory shape.',
  ),
  Product(
    id: 'product-009',
    name: 'Nude Block Heels',
    price: 2950.00,
    imageUrl: 'assets/images/nude_block_heels.jpg',
    category: 'Shoes',
    description:
        'Elegant nude block heels with a stable lift, soft neutral tone, and a refined party-ready profile.',
  ),
  Product(
    id: 'product-010',
    name: 'Women Denim Jacket',
    price: 3650.00,
    imageUrl: 'assets/images/women_denim_jacket.jpg',
    category: 'Casual',
    description:
        'A casual blue denim jacket with a relaxed fit, button front, and easy layering style for dresses or basics.',
  ),
  Product(
    id: 'product-011',
    name: 'White Lace Evening Dress',
    price: 4850.00,
    imageUrl: 'assets/images/white_lace_evening_dress.png',
    category: 'Dresses',
    description:
        'An elegant white lace dress with soft sleeve detailing, a fitted shape, and a graceful evening-ready finish.',
  ),
  Product(
    id: 'product-012',
    name: 'Pink Silk Saree Set',
    price: 6900.00,
    imageUrl: 'assets/images/pink_silk_saree_set.png',
    category: 'Ethnic',
    description:
        'A rich pink silk saree set with statement jewelry styling, warm tones, and a festive traditional look.',
  ),
  Product(
    id: 'product-013',
    name: 'Ruby Red Evening Gown',
    price: 8200.00,
    imageUrl: 'assets/images/ruby_red_evening_gown.png',
    category: 'Gowns',
    description:
        'A ruby red fitted evening gown with lace detailing, a flowing hem, and a polished formal silhouette.',
  ),
  Product(
    id: 'product-014',
    name: 'Teal Party Gown',
    price: 7600.00,
    imageUrl: 'assets/images/teal_party_gown.png',
    category: 'Gowns',
    description:
        'A teal sleeveless party gown with a soft layered skirt, fitted bodice, and graceful movement.',
  ),
  Product(
    id: 'product-015',
    name: 'Charcoal Lace Gown',
    price: 7350.00,
    imageUrl: 'assets/images/charcoal_lace_gown.png',
    category: 'Gowns',
    description:
        'A charcoal lace gown with delicate overlay, soft tulle movement, and an elegant occasion-wear profile.',
  ),
  Product(
    id: 'product-016',
    name: 'Denim Blue Casual Dress',
    price: 3150.00,
    imageUrl: 'assets/images/denim_blue_casual_dress.png',
    category: 'Casual',
    description:
        'A denim-blue casual dress with long sleeves, a gathered waist, and an easy daytime style.',
  ),
  Product(
    id: 'product-017',
    name: 'Crimson Wrap Maxi Dress',
    price: 5750.00,
    imageUrl: 'assets/images/crimson_wrap_maxi_dress.png',
    category: 'Dresses',
    description:
        'A crimson wrap-style maxi dress with a flowing skirt, deep tone, and confident occasion styling.',
  ),
  Product(
    id: 'product-018',
    name: 'Silver Embellished Gown',
    price: 8450.00,
    imageUrl: 'assets/images/silver_embellished_gown.png',
    category: 'Gowns',
    description:
        'A silver embellished gown with a V neckline, subtle shimmer, and a refined formal-event finish.',
  ),
  Product(
    id: 'product-019',
    name: 'Red Satin Party Dress',
    price: 5650.00,
    imageUrl: 'assets/images/red_satin_party_dress.png',
    category: 'Dresses',
    description:
        'A red satin party dress with a wrap bodice, smooth shine, and a bold evening-wear feel.',
  ),
  Product(
    id: 'product-020',
    name: 'Blush Pink Embroidered Gown',
    price: 7850.00,
    imageUrl: 'assets/images/blush_pink_embroidered_gown.png',
    category: 'Gowns',
    description:
        'A blush pink gown with embroidered bodice detail, soft drape, and a romantic formal look.',
  ),
  Product(
    id: 'product-021',
    name: 'Black Top Leather Skirt Set',
    price: 4200.00,
    imageUrl: 'assets/images/black_top_leather_skirt_set.png',
    category: 'Casual',
    description:
        'A casual black top and leather-look skirt set with a clean profile and modern street styling.',
  ),
  Product(
    id: 'product-022',
    name: 'Navy Blue Chiffon Gown',
    price: 7450.00,
    imageUrl: 'assets/images/navy_blue_chiffon_gown.png',
    category: 'Gowns',
    description:
        'A navy chiffon gown with embellished bodice detail, soft skirt volume, and evening-ready elegance.',
  ),
  Product(
    id: 'product-023',
    name: 'Festive Saree Duo',
    price: 9800.00,
    imageUrl: 'assets/images/festive_saree_duo.png',
    category: 'Ethnic',
    description:
        'A festive saree-inspired set with layered drapes, ornate jewelry styling, and rich celebration colors.',
  ),
  Product(
    id: 'product-024',
    name: 'Bridesmaid Gown Collection',
    price: 12800.00,
    imageUrl: 'assets/images/bridesmaid_gown_collection.png',
    category: 'Gowns',
    description:
        'A coordinated bridesmaid gown collection in pastel tones, made for weddings, parties, and group styling.',
  ),
  Product(
    id: 'product-025',
    name: 'Mustard Black Kurti Set',
    price: 3950.00,
    imageUrl: 'assets/images/mustard_black_kurti_set.png',
    category: 'Ethnic',
    description:
        'A mustard and black kurti set with patterned detail, warm color contrast, and everyday ethnic styling.',
  ),
];

final List<Product> featuredProducts = allProducts.take(6).toList();
