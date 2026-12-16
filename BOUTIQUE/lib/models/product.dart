class Product {
  final int? id;
  final String title, description, category, image;
  final double price;

  const Product({this.id, required this.title, required this.price,
      this.description = '', this.category = 'divers', this.image = ''});

  factory Product.fromJson(Map<String, dynamic> j) => Product(
        id: j['id'] as int?,
        title: j['title'] as String? ?? '',
        price: (j['price'] as num).toDouble(),
        description: j['description'] as String? ?? '',
        category: j['category'] as String? ?? '',
        image: j['image'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'title': title, 'price': price, 'description': description,
        'category': category, 'image': image,
      };
}
