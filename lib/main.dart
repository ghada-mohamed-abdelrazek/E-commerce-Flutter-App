import 'package:ecommerce_project/core/network/dio_helper.dart';
import 'package:ecommerce_project/feature/auth/login/view.dart';
import 'package:ecommerce_project/feature/splash/view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'feature/home nav/cart/cart_cubit.dart';
import 'feature/home nav/home/view.dart';
import 'feature/home nav/home_nav.dart';
import 'feature/product details/product_details.dart';



void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DioHelper.initDio();
  runApp(
      MultiBlocProvider(
          providers: [
            BlocProvider<CartCubit>(create: (_) => CartCubit()),
          ],
      child: const MyApp()
      )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      // home:Home(),
      home: Splash(),

    );
  }
}
