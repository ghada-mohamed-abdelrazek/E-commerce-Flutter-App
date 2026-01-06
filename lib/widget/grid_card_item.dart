import 'package:flutter/material.dart';

class GridCardItem extends StatelessWidget {
  const GridCardItem({super.key, required this.cartImg, required this.cartTitle, required this.cartPrice});
final String cartImg;
final String cartTitle;
final String cartPrice;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Container(
          width: 161,
          height: 225,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10)
          ),
        child:Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 161,
              height:174 ,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.network(cartImg,
                width: 161,
                height: 90,
                // fit:BoxFit.cover ,
              ),
            ),
            Text(cartTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style:TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black
                )
            ),
            Text(cartPrice.toString(),
                style:TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff808080)
                )
            ),
          ],

        ),
      ),
    );
  }
}
