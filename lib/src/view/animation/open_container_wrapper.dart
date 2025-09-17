import 'package:flutter/material.dart';
import 'package:animations/animations.dart';
import 'package:gym_test/src/model/product.dart';
import 'package:gym_test/src/view/screen/product_detail_screen.dart';
class OpenContainerWrapper extends StatelessWidget {
  const OpenContainerWrapper({
    super.key,
    required this.child,
    required this.product,
  });
  final Widget child;
  final Product product;
  @override
  Widget build(BuildContext context) {
    return OpenContainer(
      closedShape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(35)),
      ),
      closedColor: const Color(0xFFE5E6E8),
      transitionType: ContainerTransitionType.fade,
      transitionDuration: const Duration(milliseconds: 850),
      closedBuilder: (_, VoidCallback openContainer) {
        return InkWell(
          onTap: openContainer,
          child: SizedBox(
            child: child,
          ),
        );
      },
      openBuilder: (_, __) => ProductDetailScreen(product),
    );
  }
}
