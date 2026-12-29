import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';

import '../theme/app_colors.dart';
import '../extensions/context_extensions.dart';

class BasePageWidget extends StatelessWidget {
  const BasePageWidget({
    super.key,
    required this.child,
    this.title,
    this.actions,
    this.automaticallyImplyLeading = true,
    this.padding = const EdgeInsets.all(AppSpacing.space16),
    this.maxContentWidth = 600,
  });

  final Widget child;
  final String? title;
  final List<Widget>? actions;
  final bool automaticallyImplyLeading;
  final EdgeInsetsGeometry padding;
  final double maxContentWidth;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: title == null
          ? null
          : AppBar(
              title: Text(title!),
              automaticallyImplyLeading: automaticallyImplyLeading,
              actions: actions,
            ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(
            key: const ValueKey('base_page_background'),
            decoration: BoxDecoration(
              gradient: context.isDarkMode
                  ? AppColors.darkBackgroundGradient
                  : AppColors.lightBackgroundGradient,
            ),
          ),
          SafeArea(
            top: title == null,
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Center(
                    child: Container(
                      constraints: BoxConstraints(maxWidth: maxContentWidth),
                      padding: padding,
                      child: child,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
