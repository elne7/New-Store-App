import 'package:flutter/material.dart';
import 'package:store_app/features/home/data/model/product_model.dart';

class ProductItem extends StatelessWidget {
  ProductItem({super.key});

  final ProductModel product = ProductModel(
    title: 'Product Name',
    description: 'Product Description',
    price: '19.99',
    image: 'assets/images/Restaurant img.jfif',
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(product.image, height: 120, fit: BoxFit.cover),
            const SizedBox(height: 8),
            Text(
              product.title,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              product.description,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Text(
              '\$${product.price}',
              style: TextStyle(fontSize: 14, color: Colors.green),
            ),
          ],
        ),
      ),
    );
  }
}
