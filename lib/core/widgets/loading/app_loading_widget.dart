import 'package:material_ui/material_ui.dart';

import '../../theme/app_spacing.dart';

class AppLoadingWidget extends StatelessWidget {
  const AppLoadingWidget({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      CircularProgressIndicator(semanticsLabel: message),
      if (message != null) ...[const SizedBox(height: AppSpacing.space24), Text(message!, textAlign: TextAlign.center)],
    ],
  );
}
