import 'package:material_ui/material_ui.dart';

import 'app_loading_widget.dart';

class AppLoadingOverlayWidget extends StatelessWidget {
  const AppLoadingOverlayWidget({super.key, required this.isLoading, required this.child, this.message});

  final bool isLoading;
  final Widget child;
  final String? message;

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !isLoading,
    child: Stack(
      children: [
        AbsorbPointer(absorbing: isLoading, child: child),
        if (isLoading) ...[
          const ModalBarrier(dismissible: false, color: Color(0x55000000)),
          Center(child: AppLoadingWidget(message: message)),
        ],
      ],
    ),
  );
}
