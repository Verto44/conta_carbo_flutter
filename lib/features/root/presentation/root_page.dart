import 'package:material_ui/material_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/widgets/loading/app_loading_widget.dart';
import '../../../core/utils/call_bottom_sheet_utils.dart';
import '../../../core/widgets/base_page_widget.dart';
import '../../../core/widgets/bottom_sheet/info_bottom_sheet.dart';
import '../../auth/presentation/shared/auth_error_message.dart';
import 'root_controller.dart';

class RootPage extends StatefulWidget {
  const RootPage({super.key, required this.controller});

  final RootController controller;

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(handleSessionInitializationResult);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.controller.initializeAppSession();
    });
  }

  Future<void> handleSessionInitializationResult() async {
    if (!mounted || widget.controller.isLoading) return;
    final destinationRoute = widget.controller.destinationRoute;
    if (destinationRoute != null) {
      Navigator.of(context).pushNamedAndRemoveUntil(destinationRoute, (_) => false);
    } else if (widget.controller.hasInitializationFailed) {
      final retry = await callBottomSheet<bool>(
        context,
        InfoBottomSheet(
          title: context.loc.auth_failure_title,
          subtitle: authErrorMessage(context.loc, widget.controller.errorCode),
          primaryButtonText: context.loc.auth_retry,
          onPrimaryPressed: () => Navigator.of(context).pop(true),
        ),
      );
      if (mounted && retry == true) {
        widget.controller.initializeAppSession();
      }
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(handleSessionInitializationResult);
    widget.controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.controller,
    builder: (context, _) => BasePageWidget(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!widget.controller.hasInitializationFailed)
            AppLoadingWidget(message: context.loc.root_preparing)
          else
            Text(context.loc.root_preparing, textAlign: TextAlign.center),
          if (widget.controller.hasInitializationFailed)
            TextButton(onPressed: widget.controller.initializeAppSession, child: Text(context.loc.auth_retry)),
        ],
      ),
    ),
  );
}
