class MenuItem {
  final int id;
  final String name;
  final String category;
  final double price;
  final String image;
  final String? description;
  final bool inStock;
  final String? preparationTime;
  final int? calories;
  final int stockCount;

  MenuItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    this.description,
    this.inStock = true,
    this.preparationTime,
    this.calories,
    this.stockCount = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'image': image,
      'description': description,
      'inStock': inStock,
      'preparationTime': preparationTime,
      'calories': calories,
      'stockCount': stockCount,
    };
  }

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      id: json['id'] as int,
      name: json['name'] as String,
      category: json['category'] as String,
      price: (json['price'] as num).toDouble(),
      image: json['image'] as String,
      description: json['description'] as String?,
      inStock: json['inStock'] as bool? ?? true,
      preparationTime: json['preparationTime'] as String?,
      calories: json['calories'] as int?,
      stockCount: json['stockCount'] as int? ?? 0,
    );
  }
}
