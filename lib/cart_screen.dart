import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shoping/bloc/cart_bloc.dart';
import 'package:shoping/bloc/cart_state.dart';

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('سلة المشتريات')),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state.products.isEmpty) {
            return Center(child: Text('السلة فاضية'));
          }
          return ListView.builder(
            itemCount: state.products.length,
            itemBuilder: (context, index) {
              final product = state.products[index];
              return ListTile(
                leading: Image.network(product.image, width: 50),
                title: Text(product.title),
                trailing: Text('\$${product.price}'),
              );
            },
          );
        },
      ),
    );
  }
}