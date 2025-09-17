import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:gym_test/src/controller/product_controller.dart';
import 'package:gym_test/src/view/widget/product_grid_view.dart';
import 'package:gym_test/src/view/widget/list_item_selector.dart';
enum AppbarActionType { leading, trailing }
final ProductController controller = Get.put(ProductController());
class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});
  Widget _topCategoriesHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Top categories",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          TextButton(
            onPressed: () {
              controller.filterItemsByCategory(0);
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.black,
              textStyle: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
            child: const Text("See all"),
          ),
        ],
      ),
    );
  }
  Widget _topCategoriesListView() {
    final categoriesWithoutAll = controller.categories.skip(1).toList();
    return ListItemSelector(
      categories: categoriesWithoutAll,
      onItemPressed: (index) {
        controller.filterItemsByCategory(index + 1);
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    controller.getAllItems();
    return Scaffold(
      extendBodyBehindAppBar: true,
        body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _topCategoriesHeader(context),
                _topCategoriesListView(),
                GetBuilder(
                  builder: (ProductController controller) {
                    return ProductGridView(
                      items: controller.filteredProducts,
                      likeButtonPressed: (index) => controller.isFavorite(index),
                      isPriceOff: (product) => controller.isPriceOff(product),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
