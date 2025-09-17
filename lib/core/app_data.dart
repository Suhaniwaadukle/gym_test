import 'package:flutter/material.dart';
import 'package:gym_test/src/model/product.dart';
import 'package:gym_test/src/model/numerical.dart';
import 'package:gym_test/src/model/categorical.dart';
import 'package:gym_test/src/model/product_category.dart';
import 'package:gym_test/src/model/product_size_type.dart';
import 'package:gym_test/src/model/recommended_product.dart';
import 'package:gym_test/src/model/bottom_nav_bar_item.dart';
class AppData {
  const AppData._();
  static const String dummyText = 'Gear up with the latest fitness apparel for your workouts.'
  'Explore top-quality gym equipment designed to push your limits,'
  'along with essential accessories to make every session count. From protein'
  'supplements to innovative fitness gadgets, we’ve got everything you need to stay on track and achieve your goals.';
  static List<Product> products = [
    Product(
      name: 'Pull Reducer Training Bands-4Tubes',
      price: 499,
      isAvailable: true,
      off: 299, quantity: 0,
      images: [
        'assets/images/fitness/fitness2/1.jpg',
        'assets/images/fitness/fitness2/2.jpg',
        'assets/images/fitness/fitness2/3.jpg',
      ],
      isFavorite: true, rating: 1,
      type: ProductType.workout,
    ),
    Product(
      name: 'Nutrition',
      price: 1229,
      isAvailable: true,
      off: 999,
      quantity: 0,
      images: [
        'assets/images/protein/protein3/protein3_1.jpg',
        'assets/images/protein/protein3/protein3_2.jpg',
        'assets/images/protein/protein3/protein3_3.jpg',
        'assets/images/protein/protein3/protein3_4.jpg',
        'assets/images/protein/protein3/protein3_5.jpg'
      ],
      isFavorite: false,
      rating: 5,
      type: ProductType.protein,
    ),
    Product(
      name: 'Mens Polyester Regular Fit Quick-Dry Sports',
      price: 599,
      isAvailable: false,
      off: 399,
      quantity: 0,
      images: [
        'assets/images/apperal/apperal5/1.jpg',
        'assets/images/apperal/apperal5/2.jpg',
        'assets/images/apperal/apperal5/3.jpg'

      ],
      isFavorite: false,
      rating: 4,
      type: ProductType.apperal,
    ),
    Product(
      name: 'Slovic Dumbbell Set 15 KG',
      price: 3599,
      isAvailable: true,
      off: 2290,
      quantity: 0,
      images: [
        'assets/images/fitness/fitness1/1.jpg',
        'assets/images/fitness/fitness1/2.jpg',
        'assets/images/fitness/fitness1/3.jpg',
        'assets/images/fitness/fitness1/3.jpg',
      ],
      isFavorite: false,
      rating: 2,
      type: ProductType.fitness,
    ),
    Product(
      name: 'Workout',
      price: 650,
      isAvailable: true,
      off: null,
      quantity: 0,
      images: [
        'assets/images/tab_s8_1.png',
        'assets/images/tab_s8_2.png',
        'assets/images/tab_s8_3.png',
      ],
      isFavorite: false,
      rating: 3,
      type: ProductType.workout,
    ),
    Product(
      name: 'Boldfit Track Pant for Men ',
      price: 999,
      isAvailable: true,
      off: 799,
      quantity: 0,
      images: [
        'assets/images/apperal/apperal4/1.jpg',
        'assets/images/apperal/apperal4/2.jpg',
        'assets/images/apperal/apperal4/3.jpg',
        'assets/images/apperal/apperal4/4.jpg',
      ],
      isFavorite: false,
      rating: 3,
      sizes: ProductSizeType(
        categorical: [
          Categorical(CategoricalType.small, true),
          Categorical(CategoricalType.medium, false),
          Categorical(CategoricalType.large, false),
        ],
      ),
      type: ProductType.apperal,
    ),
    Product(
      name: 'Sleeve Regular Fit Active Wear Gym Tshirt  ',
      price: 599,
      isAvailable: true,
      off: 399,
      quantity: 0,
      images: [
        'assets/images/apperal/apperal3/1.jpg',
        'assets/images/apperal/apperal3/2.jpg',
        'assets/images/apperal/apperal3/3.jpg',
        'assets/images/apperal/apperal3/4.jpg',
      ],
      isFavorite: false,
      rating: 3,
      sizes: ProductSizeType(
        categorical: [
          Categorical(CategoricalType.small, true),
          Categorical(CategoricalType.medium, false),
          Categorical(CategoricalType.large, false),
        ],
      ),
      type: ProductType.apperal,
    ), //protein_1
    Product(
      name: 'WHHY PROTEIN',
      price: 229,
      isAvailable: true,
      off: 200,
      quantity: 0,
      images: [
        'assets/images/protein/protein1/protein1_1.jpg',
        'assets/images/protein/protein1/protein1_2.jpg',
        'assets/images/protein/protein1/protein1_3.jpg',
      ],
      isFavorite: false,
      rating: 5,
      sizes: ProductSizeType(
        categorical: [
          Categorical(CategoricalType.small, true),
          Categorical(CategoricalType.medium, false),
          Categorical(CategoricalType.large, false),
        ],
      ),
      type: ProductType.protein,
    ),//protein_3
    Product(
      name: 'Optimum Nutrition (ON) Gold Standard 100%',
      price: 330,
      isAvailable: true,
      off: null,
      quantity: 0,
      images: [
        'assets/images/protein/protein2/protein2_1.jpg',
        'assets/images/protein/protein2/protein2_2.jpg',
        'assets/images/protein/protein2/protein2_3.jpg',
      ],
      isFavorite: false,
      rating: 4,
      sizes: ProductSizeType(
        numerical: [
          Numerical('41', true),
          Numerical('45', false),
        ],
      ),
      type: ProductType.protein,
    ),//protein_3
    Product(
      name: 'Nutrition',
      price: 1229,
      isAvailable: true,
      off: 999,
      quantity: 0,
      images: [
        'assets/images/protein/protein4/protein4_1.jpg',
        'assets/images/protein/protein4/protein4_2.jpg',
        'assets/images/protein/protein4/protein4_3.jpg',
      ],
      isFavorite: false,
      rating: 5,
      type: ProductType.protein,
    ),//protein_4
    Product(
      name: 'Nutrition',
      price: 1229,
      isAvailable: true,
      off: 999,
      quantity: 0,
      images: [
        'assets/images/protein/protein5/protein5_1.jpg',
        'assets/images/protein/protein5/protein5_2.jpg',
        'assets/images/protein/protein5/protein5_3.jpg',
      ],
      isFavorite: false,
      rating: 5,
      type: ProductType.protein,
    ),
    Product(
      name: 'Nutrition',
      price: 1229,
      isAvailable: true,
      off: 999,
      quantity: 0,
      images: [
        'assets/images/protein/protein6/protein6_1.jpg',
        'assets/images/protein/protein6/protein6_2.jpg',
        'assets/images/protein/protein6/protein6_3.jpg',
      ],
      isFavorite: false,
      rating: 5,
      type: ProductType.protein,
    ),
    Product(
      name: 'Nutrition',
      price: 1229,
      isAvailable: true,
      off: 999,
      quantity: 0,
      images: [
        'assets/images/protein/protein7/protein7_1.jpg',
        'assets/images/protein/protein7/protein7_2.jpg',
        'assets/images/protein/protein7/protein7_3.jpg',
      ],
      isFavorite: false,
      rating: 5,
      type: ProductType.protein,
    ),
    Product(
      name: 'Gym Tshirt for Men ',
      price: 429,
      isAvailable: true,
      off: 225,
      quantity: 0,
      images: [
        'assets/images/apperal/apperal1/1.jpg',
        'assets/images/apperal/apperal1/2.jpg',
        'assets/images/apperal/apperal1/3.jpg',
        'assets/images/apperal/apperal1/4.jpg',
      ],
      isFavorite: false,
      rating: 3,
      sizes: ProductSizeType(
        categorical: [
          Categorical(CategoricalType.small, true),
          Categorical(CategoricalType.medium, false),
          Categorical(CategoricalType.large, false),
        ],
      ),
      type: ProductType.apperal,
    ),
    Product(
      name: 'Men Polyester Solid Quick Dry Sports Gym T-Shirt  ',
      price: 899,
      isAvailable: true,
      off: 418,
      quantity: 0,
      images: [
        'assets/images/apperal/apperal2/1.jpg',
        'assets/images/apperal/apperal2/2.jpg',
        'assets/images/apperal/apperal2/3.jpg',
        'assets/images/apperal/apperal2/4.jpg',
      ],
      isFavorite: false,
      rating: 3,
      sizes: ProductSizeType(
        categorical: [
          Categorical(CategoricalType.small, true),
          Categorical(CategoricalType.medium, false),
          Categorical(CategoricalType.large, false),
        ],
      ),
      type: ProductType.apperal,
    ),
    Product(
      name: 'Workout Equipment',
      price: 498,
      isAvailable: true,
      off: null,
      quantity: 0,
      images: [
        'assets/images/samsung_q_60_a_1.png',
        'assets/images/samsung_q_60_a_2.png',
      ],
      isFavorite: false,
      sizes: ProductSizeType(
        numerical: [
          Numerical('50', true),
          Numerical('65', false),
          Numerical('85', false),
        ],
      ),
      rating: 2,
      type: ProductType.workout,
    ),
  ];
  static List<ProductCategory> categories = [
    ProductCategory(
      type: ProductType.all,
      imagePath: 'assets/icons/all.png',
    ),
    ProductCategory(
      type: ProductType.fitness,
      imagePath: 'assets/images/fitness.jpg',
    ),
    ProductCategory(
      type: ProductType.protein,
      imagePath: 'assets/images/protein.jpg',
    ),
    ProductCategory(
      type: ProductType.workout,
      imagePath: 'assets/images/workout.jpg',
    ),
    ProductCategory(
      type: ProductType.apperal,
      imagePath: 'assets/images/apperal.jpg',
    ),
  ];
  static List<Color> randomColors = [
    const Color(0xFFFCE4EC),
    const Color(0xFFF3E5F5),
    const Color(0xFFEDE7F6),
    const Color(0xFFE3F2FD),
    const Color(0xFFE0F2F1),
    const Color(0xFFF1F8E9),
    const Color(0xFFFFF8E1),
    const Color(0xFFECEFF1),
  ];
  static const Color lightOrangeColor = Colors.blueGrey;
  static List<BottomNavBarItem> bottomNavBarItems = [
    const BottomNavBarItem(
      "Favorite",
      Icon(Icons.favorite),
    ),
    const BottomNavBarItem(
      "Cart",
      Icon(Icons.shopping_cart),
    ),
  ];
  static List<RecommendedProduct> recommendedProducts = [
    RecommendedProduct(
      cardBackgroundColor: const Color(0xFFEC6813),
    ),
    RecommendedProduct(
      cardBackgroundColor: const Color(0xFF3081E1),
      buttonBackgroundColor: const Color(0xFF9C46FF),
      buttonTextColor: Colors.white,
    ),
  ];
}
