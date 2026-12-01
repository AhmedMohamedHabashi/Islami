import 'package:flutter/material.dart';
import 'package:islami/core/shared/widgets/content_view/carousel_page_view.dart';
import 'package:islami/core/shared/widgets/content_view/layout_card.dart';
import 'package:islami/core/utils/app_sizes.dart';
import 'package:islami/core/utils/functions/arabic_ordinal_function.dart';

class ContantLayout<T> extends StatefulWidget {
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
  State<ContantLayout<T>> createState() => _ContantLayoutState<T>();
}

class _ContantLayoutState<T> extends State<ContantLayout<T>> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: AppSizes.size10H),
        Expanded(
          child: CarouselPageView(
            itemCount: widget.items.length,
            enableScaleAnimation: true,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              final item = widget.items[index];
              final titleText =
                  '${widget.prefixText} ${ArabicOrdinalFunction.getOrdinal(index + 1)}';

              return LayoutCard(
                title: titleText,
                content: widget.getContent(item),
                onTap: () {
                  widget.onItemTap(item);
                },
              );
            },
          ),
        ),
        SizedBox(height: AppSizes.size20H),
      ],
    );
  }
}
