//import 'dart:js_interop';
import 'package:flutter/material.dart';
import 'package:shopping_app/global_variables.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, this.index});
  final index;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.0),
        color:index%2!=0? Color.fromRGBO(245, 247, 249, 1): const Color.fromARGB(255, 227, 241, 243),
      ),
      height: 250,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
            products[index]['title'].toString() ,
            style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Text(
              products[index]['price'].toString(),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            SizedBox(height: 12),
            Center(
              child: Image(
                height:130 ,
                image: AssetImage(products[index]['imageUrl'].toString())),
            )
          ],
        ),
      ),
    );
  }
}