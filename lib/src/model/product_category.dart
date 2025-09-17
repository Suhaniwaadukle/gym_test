import 'package:gym_test/src/model/product.dart';
class ProductCategory {
  ProductType type;
  bool isSelected;
  String? imagePath;
  ProductCategory({
    required this.type,
    this.isSelected = false,
    this.imagePath,
  });
}
