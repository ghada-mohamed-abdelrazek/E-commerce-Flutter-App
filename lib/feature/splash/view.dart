import 'package:ecommerce_project/core/resourses/app_assets.dart';
import 'package:ecommerce_project/core/resourses/cache_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';

import '../auth/login/view.dart';
import '../home nav/home_nav.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});
  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState(){
    Future.delayed(
      Duration(seconds: 8),()async{
      CacheHelper.getToken().then((value){
        if(value.isNotEmpty){
          Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                  builder: (context) {
                    return HomeNav();
                  }));
          
        }else{
          Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                  builder: (context){
                    return Login();
                  }));
        }
      }); 
    }
    );
  }
  Widget build(BuildContext context) {
    return Scaffold(
  backgroundColor: Colors.white,
      body:Center(
        child: Lottie.asset(AppAssets.splash),
      ),
    );
  }
}
