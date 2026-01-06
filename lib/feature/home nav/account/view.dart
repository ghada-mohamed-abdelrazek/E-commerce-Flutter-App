import 'package:ecommerce_project/core/resourses/app_images.dart';
import 'package:ecommerce_project/core/resourses/log_out_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Account extends StatelessWidget {
  const Account({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
            onTap: () {},
            child: Icon(Icons.arrow_back)
        ),
        title: Text("Account",
          style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Color(0xff1A1A1A)
          ),
        ),
        centerTitle: true,
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 12),
        height: 200,
        child: Column(
          children: [
            GestureDetector(
              onTap: (){
                LogOutSheet.show( context);
              },
              child: Row(
                children: [
                  SvgPicture.asset(AppImages.logout),
                  SizedBox(width:12 ),
                  Text("Logout",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xffED1010),
                    ),)
                ],
              ),
            ),

          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 15),
        child: Column(
          spacing: 20,
            children: [
              Divider(),
              Row(
                children: [
                  SvgPicture.asset(AppImages.order),
                  SizedBox(width:12 ),
                  Text("My Orders",
                    style:TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff1A1A1A),
                    ),
                  ),
                  Spacer(),
                  Icon(
                    Icons.arrow_forward_ios,
                    color:Color(0xffB3B3B3)
                  )
                ],
              ),
              Divider(
                thickness: 8,
                color: Color(0xFFAAAAAA),
              ),
              Row(
                children: [
                  SvgPicture.asset(AppImages.details),
                  SizedBox(width:12 ),
                  Text("My Details",
                    style:TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff1A1A1A),
                    ),
                  ),
                  Spacer(),
                  Icon(
                      Icons.arrow_forward_ios,
                      color:Color(0xffB3B3B3)
                  )
                ],
              ),
              Divider(),
              Row(
                children: [
                  SvgPicture.asset(AppImages.address),
                  SizedBox(width:12 ),
                  Text("Address Book",
                    style:TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff1A1A1A),
                    ),
                  ),
                  Spacer(),
                  Icon(
                      Icons.arrow_forward_ios,
                      color:Color(0xffB3B3B3)
                  )
                ],
              ),
              Divider(),
              Row(
                children: [
                  SvgPicture.asset(AppImages.faqs),
                  SizedBox(width:12 ),
                  Text("FAQs",
                    style:TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff1A1A1A),
                    ),
                  ),
                  Spacer(),
                  Icon(
                      Icons.arrow_forward_ios,
                      color:Color(0xffB3B3B3)
                  )
                ],
              ),
              Divider(),
              Row(
                children: [
                  SvgPicture.asset(AppImages.help),
                  SizedBox(width:12 ),
                  Text("Help Center",
                    style:TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff1A1A1A),
                    ),
                  ),
                  Spacer(),
                  Icon(
                      Icons.arrow_forward_ios,
                      color:Color(0xffB3B3B3)
                  )
                ],
              ),
              Divider(
                thickness: 8,
                color: Color(0xFFE6E6E6),
              ),
            ],
        ),
      ),
    );
  }
}
