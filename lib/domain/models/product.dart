enum ProductStatus { free, taken }

class Product {
  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.status,
    this.takenAt,
    this.takenByName,
    this.takenById,
  });

  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final ProductStatus status;
  final DateTime? takenAt;
  final String? takenByName;
  final String? takenById;

  Product copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,
    ProductStatus? status,
    DateTime? takenAt,
    String? takenByName,
    String? takenById,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      status: status ?? this.status,
      takenAt: takenAt ?? this.takenAt,
      takenByName: takenByName ?? this.takenByName,
      takenById: takenById ?? this.takenById,
    );
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    String? takenAt = map['taken_at'];
    return Product(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      imageUrl: map['image_url'] as String,
      status: map['status'] == 'free'
          ? ProductStatus.free
          : ProductStatus.taken,
      takenAt: takenAt != null ? DateTime.parse(takenAt) : null,
      takenByName: map['taken_by_name'] as String?,
      takenById: map['taken_by_id'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'image_url': imageUrl,
      'status': status == ProductStatus.free ? 'free' : 'taken',
      'taken_at': takenAt?.toIso8601String(),
      'taken_by_id': takenById,
      'taken_by_name': takenByName,
    };
  }
}
