enum ProductStatus { free, occupied }

class Product {
  final int id;
  final String name;
  final String description;
  final String imageUrl;
  final ProductStatus status;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.status,
  });

  factory Product.fromMap(Map<String, dynamic> map) => Product(
    id: map['id'],
    name: map['name'],
    description: map['description'],
    imageUrl: map['imageUrl'],
    status: map['status'] == 'free'
        ? ProductStatus.free
        : ProductStatus.occupied,
  );

  Map<String, dynamic> toMap() {
    return {
      // 'id': id, - Autoincrement
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'status': status == ProductStatus.free ? 'free' : 'occupied',
    };
  }
}
