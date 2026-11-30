import 'package:flutter/material.dart';

class ExpandableList<T> extends StatefulWidget {
  final List<T> items;
  final Widget Function(BuildContext context, T item) itemBuilder;

  final Widget? header;
  final Widget? emptyState;
  final int initialItemCount;
  final int pageSize;

  final bool isSearching;

  final Widget Function(BuildContext context, VoidCallback onPressed)?
  showMoreBuilder;

  final Widget Function(BuildContext context, VoidCallback onPressed)?
  showLessBuilder;

  const ExpandableList({
    super.key,
    required this.items,
    required this.itemBuilder,
    this.header,
    this.emptyState,
    this.initialItemCount = 10,
    this.pageSize = 10,
    this.isSearching = false,
    this.showMoreBuilder,
    this.showLessBuilder,
  }) : assert(initialItemCount > 0),
       assert(pageSize > 0);

  @override
  State<ExpandableList<T>> createState() => _ExpandableListState<T>();
}

class _ExpandableListState<T> extends State<ExpandableList<T>> {
  late int _visibleCount;

  @override
  void initState() {
    super.initState();
    _visibleCount = widget.initialItemCount;
  }

  @override
  void didUpdateWidget(covariant ExpandableList<T> oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.isSearching != widget.isSearching ||
        oldWidget.items.length != widget.items.length ||
        oldWidget.initialItemCount != widget.initialItemCount) {
      _visibleCount = widget.initialItemCount;
    }
  }

  void _showMore() {
    setState(() {
      _visibleCount = (_visibleCount + widget.pageSize).clamp(
        0,
        widget.items.length,
      );
    });
  }

  void _showLess() {
    setState(() {
      _visibleCount = widget.initialItemCount;
    });
  }

  @override
  Widget build(BuildContext context) {
    final visibleItems = widget.isSearching
        ? widget.items
        : widget.items.take(_visibleCount).toList();

    final hasMore = !widget.isSearching && widget.items.length > _visibleCount;

    final canShowLess =
        !widget.isSearching && _visibleCount > widget.initialItemCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.header != null) widget.header!,

        if (widget.items.isEmpty)
          widget.emptyState ?? const SizedBox.shrink()
        else
          ...visibleItems.map((item) => widget.itemBuilder(context, item)),

        if (hasMore && widget.showMoreBuilder != null)
          widget.showMoreBuilder!(context, _showMore),

        if (canShowLess && widget.showLessBuilder != null)
          widget.showLessBuilder!(context, _showLess),
      ],
    );
  }
}
