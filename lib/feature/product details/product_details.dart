import 'package:ecommerce_project/feature/home%20nav/cart/cart_cubit.dart';
import 'package:ecommerce_project/feature/home%20nav/home_nav.dart';
import 'package:ecommerce_project/feature/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key, required this.productmodel});
final ProductModel productmodel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: (){
              Navigator.of(context).push(
                  MaterialPageRoute(builder: (context){
                    return HomeNav();
                  }
                  ));
          },
            child: Icon(Icons.arrow_back),
        ) ,
        title: Text("Details",
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
            color: Color(0xff1A1A1A)
        ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 10),
          child: Column(
            spacing: 12,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 340,
                  height: 380,
                  child: Image.network(productmodel.image??"",
                  ),
                ),
              ),
              Text(productmodel.title??"",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Color(0xff1A1A1A),
              ),
              ),
              Row(
                children: [
                  Icon(Icons.star, color:Color(0xffFFA928)),
                  Text(" ${productmodel.rating?.rate.toString()}/5 ",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff1A1A1A),
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  Text("(${productmodel.rating?.count} reviews) ",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff808080),
                    ),
                  ),
                ],
              ),
              Text(productmodel.description??"",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff808080),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal:12 ),
        height: 100,
        child: Column(
          spacing: 8,
          children: [
            Divider(),
            Row(
              spacing: 18,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Price",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff808080),
                      ),
                    ),
                    Text(productmodel.price.toString(),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff1A1A1A),
                      ),
                    ),
                  ],
                ),
                Expanded(

                  child: ElevatedButton(
                      onPressed: () {
                        context.read<CartCubit>().addToCart(productmodel);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Added to cart!'),
                            duration: Duration(seconds: 2),
                            backgroundColor: Colors.green,
                          ),);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF3669C9),
                        fixedSize: Size(240, 54),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12))),
                      child:Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.shopping_bag_outlined, color: Colors.white),
                          SizedBox(width: 8),
                          Text("Add to Cart",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Colors.white
                          ),
                          )
                        ],
                      )
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ) ;
  }
}


