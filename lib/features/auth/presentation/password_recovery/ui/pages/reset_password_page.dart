import 'package:conta_carbo/core/widgets/loading/app_loading_overlay_widget.dart';
import 'package:conta_carbo/core/utils/call_bottom_sheet_utils.dart';
import 'package:conta_carbo/core/widgets/bottom_sheet/info_bottom_sheet.dart';

import '../../../shared/auth_error_message.dart';

import 'package:material_ui/material_ui.dart';
import 'package:conta_carbo/core/extensions/context_extensions.dart';
import 'package:conta_carbo/core/theme/app_spacing.dart';
import 'package:conta_carbo/core/widgets/base_page_widget.dart';
import 'package:conta_carbo/core/widgets/buttons/app_button_widget.dart';
import 'package:conta_carbo/core/widgets/text_input_widget/text_input_widget.dart';
import 'package:conta_carbo/core/widgets/text_input_widget/input_text_type.dart';

import '../../controllers/reset_password_controller.dart';
import '../../../shared/ui/widgets/auth_form_widget.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key, required this.controller});
  final ResetPasswordController controller;

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  @override
  void dispose() {
    widget.controller.dispose();
    super.dispose();
  }

  Future<void> _onPasswordRecoveryPressed() async {
    FocusScope.of(context).unfocus();
    final success = await widget.controller.resetPassword();
    if (!mounted) return;
    if (success) {
      await callBottomSheet<void>(
        context,
        InfoBottomSheet(title: context.loc.auth_recovery_sent_title, subtitle: context.loc.auth_recovery_sent),
      );
      if (!mounted) return;
      Navigator.of(context).pop();
    } else if (widget.controller.errorCode != null) {
      await callBottomSheet<void>(
        context,
        InfoBottomSheet(
          title: context.loc.auth_failure_title,
          subtitle: authErrorMessage(context.loc, widget.controller.errorCode),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.controller,
    builder: (context, _) => AppLoadingOverlayWidget(
      isLoading: widget.controller.isLoading,
      child: BasePageWidget(
        title: context.loc.auth_recover_account,
        maxContentWidth: 480,
        child: AuthFormWidget(
          title: context.loc.auth_recovery_heading,
          subtitle: context.loc.auth_recovery_subtitle,
          child: Form(
            key: widget.controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextInputWidget(
                  key: const ValueKey('recovery_email'),
                  label: context.loc.form_email,
                  hintText: context.loc.form_email_hint,
                  controller: widget.controller.emailController,
                  inputTextType: InputTextType.email,
                  icon: Icons.mail_outline,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _onPasswordRecoveryPressed(),
                  autofillHints: const [AutofillHints.email],
                ),
                const SizedBox(height: AppSpacing.space24),
                AppButtonWidget(text: context.loc.auth_send_recovery, onPressed: _onPasswordRecoveryPressed),
                const SizedBox(height: AppSpacing.space8),
                TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.loc.auth_back_to_login)),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
