import 'package:flutter/material.dart';
import 'package:gym_test/src/model/product_category.dart';
import '../../model/product.dart';
class ListItemSelector extends StatefulWidget {
  const ListItemSelector({
    super.key,
    required this.categories,
    required this.onItemPressed,
  });
  final List<ProductCategory> categories;
  final Function(int) onItemPressed;
  @override
  State<ListItemSelector> createState() => _ListItemSelectorState();
}
class _ListItemSelectorState extends State<ListItemSelector> {
  Widget item(ProductCategory item, int index) {
    bool isSelected = item.isSelected;
    return GestureDetector(
      onTap: () {
        widget.onItemPressed(index);
        for (var element in widget.categories) {
          element.isSelected = false;
        }
        item.isSelected = true;
        setState(() {});
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 110,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: item.type == ProductType.all
              ? LinearGradient(colors: [Colors.grey[200]!, Colors.grey[400]!])
              : null,
          image: item.type != ProductType.all
              ? DecorationImage(
            image: AssetImage(item.imagePath!),
            fit: BoxFit.cover,
            colorFilter: isSelected
                ? null
                : const ColorFilter.mode(Color(0xFFA6A3A0), BlendMode.modulate),
          )
              : null,
          boxShadow: isSelected
              ? [
            BoxShadow(
              color: Colors.white,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ]
              : [],
          border: isSelected
              ? Border.all(color: Colors.black, width: 2)
              : null,
        ),
        child: Align(
          alignment: Alignment.center,
          child: item.type == ProductType.all
              ? const Text(
            "ALL",
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white),
          )
              : Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(15),
                  bottomRight: Radius.circular(15),
                ),
              ),
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
              child: Text(
                item.type.name.toUpperCase(),
                style: const TextStyle(color: Colors.white, fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: widget.categories.length,
        itemBuilder: (_, index) => item(widget.categories[index], index),
      ),
    );
  }
}


