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

import 'package:conta_carbo/core/routes/app_routes.dart';

import '../../controllers/login_controller.dart';
import '../../../shared/ui/widgets/auth_form_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.controller});
  final LoginController controller;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  void dispose() {
    widget.controller.dispose();
    super.dispose();
  }

  Future<void> _onLoginPressed() async {
    FocusScope.of(context).unfocus();
    final success = await widget.controller.login();
    if (!mounted) return;
    if (success) {
      Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.root, (_) => false);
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
        maxContentWidth: 480,
        child: AutofillGroup(
          onDisposeAction: AutofillContextAction.cancel,
          child: AuthFormWidget(
            showBrand: true,
            title: context.loc.auth_welcome,
            subtitle: context.loc.auth_login_subtitle,
            child: Form(
              key: widget.controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextInputWidget(
                    key: const ValueKey('login_email'),
                    label: context.loc.form_email,
                    hintText: context.loc.form_email_hint,
                    controller: widget.controller.emailController,
                    inputTextType: InputTextType.email,
                    icon: Icons.mail_outline,
                    autofillHints: const [AutofillHints.username, AutofillHints.email],
                  ),
                  const SizedBox(height: AppSpacing.space16),
                  TextInputWidget(
                    key: const ValueKey('login_password'),
                    label: context.loc.form_password,
                    hintText: context.loc.form_password_hint,
                    controller: widget.controller.passwordController,
                    inputTextType: InputTextType.password,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _onLoginPressed(),
                    icon: Icons.lock_outline,
                    autofillHints: const [AutofillHints.password],
                  ),
                  const SizedBox(height: AppSpacing.space8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        FocusScope.of(context).unfocus();
                        Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.resetPassword, arguments: widget.controller.emailController.text.trim());
                      },
                      child: Text(context.loc.auth_forgot_password),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space16),
                  AppButtonWidget(text: context.loc.auth_login, onPressed: _onLoginPressed),
                  const SizedBox(height: AppSpacing.space24),
                  Text(
                    context.loc.auth_no_account,
                    textAlign: TextAlign.center,
                    style: context.appTypography.bodyMuted,
                  ),
                  const SizedBox(height: AppSpacing.space8),
                  AppButtonWidget(
                    text: context.loc.auth_create_account,
                    type: AppButtonType.outlined,
                    onPressed: () {
                      FocusScope.of(context).unfocus();
                      Navigator.of(context).pushNamed(AppRoutes.createAccount);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
