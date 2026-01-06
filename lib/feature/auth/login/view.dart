import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:ecommerce_project/core/resourses/app_loading.dart';
import 'package:ecommerce_project/core/resourses/snack_bar.dart';
import 'package:ecommerce_project/feature/auth/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import '../../../core/network/end_points.dart';

import '../../../core/resourses/app_field.dart';
import '../../../widget/custom_password_field.dart';
import '../../home nav/home_nav.dart';
import '../sign up/view.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if(state is LoginFailure){


            showMySnackBar(msg:"Username or password is incorrect", type: AnimatedSnackBarType.error, context: context);
            }
            if(state is LoginSuccess){
              showMySnackBar(msg: "Login Success", type: AnimatedSnackBarType.success, context: context);
              Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                      builder: (context) {
                        return HomeNav();
                      }));
            }
          },
          builder: (context, state) {
            final cubit =context.read<AuthCubit>();
            if(state is LoginLoading){
              return Center(child: LottieBuilder.asset(AppLoading.load));
            }
            
            return SingleChildScrollView(
              child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Text("Login to your account",
                            style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff1A1A1A)
                            ),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text("It’s great to see you again.",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff808080)
                          ),
                        ),
                        SizedBox(height: 30),
                        Text("User Name",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff1A1A1A)),
                        ),
                        AppField(hintText: "Enter your email address",
                            controller: cubit.userNameController,
                            endIcon: SizedBox()),
                        SizedBox(height: 40),
                        Text("Password",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff1A1A1A)),
                        ),
                        CustomPasswordField(hint: "Enter your password",
                        controller: cubit.passwordController,
                        ),
                        SizedBox(height: 60),
                        ElevatedButton(
                          onPressed: () {
                            cubit.login();
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF3669C9),
                              fixedSize: Size(350, 50),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)
                              )
              
                          ),
                          child: Text("Sign In",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        SizedBox(height: 300),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Don’t have an account?  ",
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff808080)
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context).pushReplacement(
                                    MaterialPageRoute(
                                        builder: (context) {
                                          return SignUp();
                                        }));
                              },
              
                              child: Text("Join",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff1A1A1A),
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
              ),
            );
          },
        ),
      ),
    );
  }
}
