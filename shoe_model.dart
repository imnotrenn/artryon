class Shoe {
  final String id;
  final String name;
  final bool inStock;
  final double price;
  final String imageUrl;
  final String description;
  final List<String> sizes;

  Shoe({
    required this.id,
    required this.name,
    required this.inStock,
    required this.price,
    required this.imageUrl,
    required this.description,
    required this.sizes,
  });

  // Create a Shoe from Firestore data
  factory Shoe.fromFirestore(Map<String, dynamic> data, String documentId) {
    return Shoe(
      id: documentId,
      name: data['name'] ?? '',
      inStock: data['inStock'] ?? false,
      price: (data['price'] ?? 0).toDouble(),
      imageUrl: data['imageUrl'] ?? '',
      description: data['description'] ?? '',
      sizes: List<String>.from(data['sizes'] ?? []),
    );
  }

  // Convert a Shoe to a map for Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'inStock': inStock,
      'price': price,
      'imageUrl': imageUrl,
      'description': description,
      'sizes': sizes,
    };
  }
}