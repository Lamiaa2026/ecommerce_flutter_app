class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String image;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'بدون اسم', // لو null حط "بدون اسم"
      price: (json['price'] ?? 0).toDouble(),
      description: json['description'] ?? 'لا يوجد وصف', // لو null حط "لا يوجد وصف"
      image: json['thumbnail'] ?? 'https://via.placeholder.com/150', // لو null حط صورة افتراضية
    );
  }
}