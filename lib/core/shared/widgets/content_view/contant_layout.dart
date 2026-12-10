import 'package:flutter/material.dart';
import 'package:islami/core/shared/widgets/content_view/carousel_page_view.dart';
import 'package:islami/core/shared/widgets/content_view/layout_card.dart';
import 'package:islami/core/utils/app_sizes.dart';
import 'package:islami/core/utils/functions/arabic_ordinal_function.dart';

class ContantLayout<T> extends StatelessWidget {
  final List<T> items;
  final String Function(T) getContent;
  final void Function(T) onItemTap;
  final String prefixText;

  const ContantLayout({
    super.key,
    required this.items,
    required this.getContent,
    required this.onItemTap,
    required this.prefixText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: AppSizes.size10H),
        Expanded(
          child: CarouselPageView(
            itemCount: items.length,
            enableScaleAnimation: true,
            itemBuilder: (context, index) {
              final item = items[index];
              final titleText =
                  '$prefixText ${ArabicOrdinalFunction.getOrdinal(index + 1)}';

              return LayoutCard(
                title: titleText,
                content: getContent(item),
                onTap: () => onItemTap(item),
              );
            },
          ),
        ),
        SizedBox(height: AppSizes.size20H),
      ],
    );
  }
}
