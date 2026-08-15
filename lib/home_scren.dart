import 'package:flutter/material.dart';
import 'package:shoping/cart_screen.dart';
import '../models/product.dart';
import '../services/api_service.dart'; // ضيفي ده
import 'product_details_screen.dart';

class HomeScreen extends StatefulWidget { // حولناها من Stateless لـ Stateful
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<Product>> _productsFuture;

  @override
  void initState() {
    super.initState();
    _productsFuture = _apiService.fetchProducts(); // نجيب المنتجات اول ما الصفحة تفتح
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: Text('shopping'),
  actions: [
    IconButton(
      icon: Icon(Icons.shopping_cart),
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => CartScreen()));
      },
    ),
  ],
),
      body: FutureBuilder<List<Product>>( // ده بيستنى الداتا تيجي
        future: _productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator()); // دايرة تحميل
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No products found'));
          }

          final products = snapshot.data!;
          return GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailsScreen(product: product),
                    ),
                  );
                },
                child: Card(
                  child: Column(
                    children: [
                      Expanded(child: Image.network(
  product.image,
  errorBuilder: (context, error, stackTrace) => Icon(Icons.image), // لو الصورة باظت ظهر ايكون
)

), // Image.network بدل Asset
                      Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text('\$${product.price}'),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}