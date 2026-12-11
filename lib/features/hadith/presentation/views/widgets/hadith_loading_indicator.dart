import 'package:flutter/material.dart';
import 'package:islami/core/shared/widgets/states/app_loading_view.dart';

class HadithLoadingIndicator extends StatelessWidget {
  const HadithLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppLoadingView(
      icon: Icons.auto_stories_rounded,
      mode: AppLoadingMode.content,
    );
  }
}
