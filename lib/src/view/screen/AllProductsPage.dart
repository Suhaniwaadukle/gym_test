import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gym_test/src/controller/product_controller.dart';
import 'package:gym_test/src/view/widget/product_grid_view.dart';

class AllProductsPage extends StatelessWidget {
  const AllProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "All Products",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GetBuilder<ProductController>(
          builder: (controller) {
            if (controller.filteredProducts.isEmpty) {
              return const Center(
                child: Text(
                  "No products available",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              );
            }
            return ProductGridView(
              items: controller.filteredProducts,
              likeButtonPressed: (index) =>
                  controller.isFavorite(index), // favorite toggle
              isPriceOff: (product) =>
                  controller.isPriceOff(product), // price off check
            );
          },
        ),
      ),
    );
  }
}
