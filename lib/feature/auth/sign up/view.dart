import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:ecommerce_project/core/resourses/app_loading.dart';
import 'package:ecommerce_project/feature/auth/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import '../../../core/resourses/app_field.dart';
import '../../../core/resourses/snack_bar.dart';
import '../../../widget/custom_password_field.dart';
import '../../home nav/home_nav.dart';
import '../login/view.dart';


class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if(state is SignUpFailure){
              showMySnackBar(msg:"SignUp Faild", type: AnimatedSnackBarType.error, context: context);
            }
            if(state is SignUpSuccess){
              showMySnackBar(msg: "Sign Up Success", type: AnimatedSnackBarType.success, context: context);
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
                        Text("Create an account",
                          style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff1A1A1A)
                          ),
                        ),
                        SizedBox(height: 4),
                        Text("Let’s create your account.",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff808080)
                          ),
                        ),
                        SizedBox(height: 30),
                        Text("Full Name",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff1A1A1A)),
                        ),
                        SizedBox(height: 4),
                        AppField(
                          controller: cubit.userNameController,
                            hintText: "Enter your full name",
                            endIcon: SizedBox()),
                        SizedBox(height: 20),
                        Text("Email",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff1A1A1A)),
                        ),
                        SizedBox(height: 4),
                        AppField(hintText: "Enter your email address",
                            controller: cubit.emailController,
                            endIcon: SizedBox()),
                        SizedBox(height: 20),
                        Text("Password",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff1A1A1A)),
                        ),
                        SizedBox(height:4 ),
                        CustomPasswordField(hint: "Enter your password",controller: cubit.passwordController,),
                        SizedBox(height: 20),

                        Text("Confirm Password",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff1A1A1A)),
                        ),
                        SizedBox(height: 4),
                        CustomPasswordField(hint: "Enter your password",controller: cubit.confrimpasswordController,),
                        SizedBox(height: 80),
                        ElevatedButton(
                          onPressed: () {
                            cubit.signup();
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF3669C9),
                              fixedSize: Size(350, 50),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)
                              )

                          ),
                          child: Text("Create Account",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        SizedBox(height: 120,),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40),
                          child: Row(
                            children: [
                              Text("Already have an account? ",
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
                                            return Login();
                                          }));
                                },
                                child: Text("Log In",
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
