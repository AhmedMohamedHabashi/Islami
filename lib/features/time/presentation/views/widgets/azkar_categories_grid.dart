import 'package:flutter/material.dart';
import 'package:islami/core/utils/app_sizes.dart';

class AzkarCategoriesGrid extends StatelessWidget {
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  const AzkarCategoriesGrid({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: itemCount,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppSizes.size20W,
        mainAxisSpacing: AppSizes.size20H,
        childAspectRatio: 185 / 240,
      ),
      itemBuilder: itemBuilder,
    );
  }
}
