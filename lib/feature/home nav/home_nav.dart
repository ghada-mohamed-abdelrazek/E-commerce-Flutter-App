import 'package:ecommerce_project/core/resourses/app_images.dart';
import 'package:ecommerce_project/feature/home nav/account/view.dart';
import 'package:ecommerce_project/feature/home nav/cart/view.dart';
import 'package:ecommerce_project/feature/home nav/home/view.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeNav extends StatefulWidget {
  const HomeNav({super.key});

  @override
  State<HomeNav> createState() => _HomeNavState();
}

class _HomeNavState extends State<HomeNav> {
  int _index = 0;

  final List<Widget> _screens = [
    Home(),
    Cart(),
    Account(),
  ];

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[
      const Icon(Icons.home, color: Colors.white, size: 30),
      SvgPicture.asset(AppImages.cart, color: Colors.white, height: 26),
      SvgPicture.asset(AppImages.profile, color: Colors.white, height: 26),
    ];

    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.white,

      body: _screens[_index],

      bottomNavigationBar: CurvedNavigationBar(
        index: _index,
        backgroundColor: Colors.transparent,
        color: const Color(0xff001F3F),
        height: 60,
        animationCurve: Curves.easeInOut,
        animationDuration: const Duration(milliseconds: 300),
        items: items,
        buttonBackgroundColor: const Color(0xffFFA599),

        onTap: (i) {
          setState(() {
            _index = i;
          });
        },
      ),
    );
  }
}
