import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
//import 'package:shoping/home_scren.dart';
import 'package:shoping/login_screen.dart';
import 'bloc/cart_bloc.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CartBloc(),
      child: MaterialApp(
        title: 'Shoping',
        theme: ThemeData(primarySwatch: Colors.blue),
        home:  LoginScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

