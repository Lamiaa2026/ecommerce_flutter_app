    import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:shoping/bloc/cart_bloc.dart'; // غيرت هنا
import 'package:shoping/bloc/cart_event.dart'; // وغيرت هنا
import 'package:shoping/bloc/cart_state.dart'; // وغيرت هنا
import 'package:shoping/models/product.dart'; // وغيرت هنا

class ProductDetailsScreen extends StatelessWidget {
  final Product product; // هنستقبل المنتج اللي دوستي عليه
  
  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.network(product.image, height: 250, fit: BoxFit.cover),
            const SizedBox(height: 20),
            Text(product.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text('${product.price} جنيه', style: const TextStyle(fontSize: 22, color: Colors.green)),
            const SizedBox(height: 20),
            const Text('وصف المنتج: خامة عالية الجودة ومريحة جدا للاستخدام اليومي'),
            const Spacer(),
            // زرار الاضافة للسلة
            ElevatedButton(
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(16)),
              onPressed: () {
                context.read<CartBloc>().add(AddToCartEvent(product));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${product.title} اتضاف للسلة')),
                );
              },
              child: const Text('اضافة للسلة', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}