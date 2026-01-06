import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:ecommerce_project/core/resourses/app_loading.dart';
import 'package:ecommerce_project/feature/home%20nav/home/product_cubit.dart';
import 'package:ecommerce_project/feature/product%20details/product_details.dart';
import 'package:ecommerce_project/widget/grid_card_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import 'package:lottie/lottie.dart';
import '../../../core/resourses/snack_bar.dart';
import 'categories/categories_cubit.dart';

class Home extends StatefulWidget {
   Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedIndex = 0;


  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
  providers: [
    BlocProvider(
  create: (context) =>ProductCubit()..getAllProduct(),
),
    BlocProvider(
      create: (context) => CategoriesCubit()..getCategories(),
    ),
  ],
  child: Scaffold(
      backgroundColor: Colors.white,
      appBar:AppBar(
        backgroundColor: Colors.white,
        leading: SizedBox.shrink(),
        title:Text("Discover",
          style:TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w600,
            color: Color(0xff1A1A1A),
          ),
        ) ,
      ) ,
     body: Padding(
       padding: const EdgeInsets.symmetric(horizontal: 20),
       child: Column(
         children: [
           Row(
             children: [
               Expanded(
                 flex: 3,
                 child: TextField(
                   decoration: InputDecoration(
                     border: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(10),
                     ),
                      fillColor:Colors.white ,
                     filled: true,
                     prefixIcon: Icon(Icons.search,color: Colors.grey.shade600,),

                     focusedBorder: OutlineInputBorder(
                         borderSide: BorderSide(color: Colors.grey.shade400)
                     ),
                     enabledBorder: OutlineInputBorder(
                         borderSide: BorderSide(color:Colors.transparent)
                     ),
                     errorBorder: OutlineInputBorder(
                         borderSide: BorderSide(color:Colors.red.shade900)
                     ),

                     hintText: "Search for clothes...",
                     hintStyle: TextStyle(
                         color: Colors.grey.shade400),
                   ),

                 ),
               ),
               SizedBox(width: 10,),
               Container(
                 width:52 ,
                 height: 52,
                 decoration: BoxDecoration(
                   color: Color(0xff3669C9),
                   borderRadius: BorderRadius.circular(10)
                 ),
                 child: Icon(Icons.tune, color:Colors.white,)

               ),
             ],
           ) ,
           SizedBox(height: 12,),
           SizedBox(
             height: 50,
             child: BlocBuilder<CategoriesCubit, CategoriesState>(
             builder: (context, state) {
               if(state is CategoriesScusses){
                return ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: state.categorymodel.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap:() {
                    setState(() {
                      selectedIndex = index;
                    });
                    if(state.categorymodel[index] =='All'){
                      BlocProvider.of<ProductCubit>(context).getAllProduct();
                    }else{
                      BlocProvider.of<ProductCubit>(context).getCategoryProduct(state.categorymodel[index]);
                    }
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 6),
                    padding: EdgeInsets.symmetric(horizontal: 10),

                    height: 36,
                    decoration:BoxDecoration(
                      color:selectedIndex==index?Color(0xff3669C9):Colors.white,
                      border:Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(state.categorymodel[index],
                          style:TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: selectedIndex==index?Colors.white:Colors.black
                          )
                      ),
                    ),
                  ),
                );
              },
                          );
               }else{
                 return Container();
               }

  },
),
           ),
           SizedBox(height: 12,),
           BlocBuilder<ProductCubit, ProductState>(
  builder: (context, state) {
    if(state is ProductLoading){
      return Center(child:Lottie.asset(AppLoading.load));
    }
    if(state is ProductFailure) {
      showMySnackBar(msg: "No Data Found",
          type: AnimatedSnackBarType.error,
          context: context);
    }
    if (state is ProductSuccess) {
      return Expanded(
      child: GridView.builder(

          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.75

          ),
          itemCount: state.productmodel.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: (){
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context)=>ProductDetails(productmodel: state.productmodel[index])
                  ),
                );
              },
              child: GridCardItem(
                cartImg: state.productmodel[index].image ?? "",
                cartTitle: state.productmodel[index].title ?? "",
                cartPrice: state.productmodel[index].price.toString() ?? "",
              ),
            );
          }),
              );

    }
    return SizedBox();
  },
),

         ],
       ),
     ),
    ),
);
  }
}
