import 'package:conta_carbo/core/widgets/loading/app_loading_overlay_widget.dart';
import 'package:conta_carbo/core/utils/call_bottom_sheet_utils.dart';
import 'package:conta_carbo/core/widgets/bottom_sheet/info_bottom_sheet.dart';

import '../../../shared/auth_error_message.dart';

import 'package:conta_carbo/core/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:conta_carbo/core/extensions/context_extensions.dart';
import 'package:conta_carbo/core/theme/app_spacing.dart';
import 'package:conta_carbo/core/widgets/base_page_widget.dart';
import 'package:conta_carbo/core/widgets/buttons/app_button_widget.dart';
import 'package:conta_carbo/core/widgets/text_input_widget/text_input_widget.dart';
import 'package:conta_carbo/core/widgets/text_input_widget/input_text_type.dart';

import '../../controllers/create_account_controller.dart';
import '../../models/gender.dart';
import '../../extensions/gender_extensions.dart';
import '../../../shared/ui/widgets/auth_form_widget.dart';

class CreateAccountPage extends StatefulWidget {
  const CreateAccountPage({super.key, required this.controller});
  final CreateAccountController controller;

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  @override
  void dispose() {
    widget.controller.dispose();
    super.dispose();
  }

  Future<void> _onCreateAccountPressed() async {
    FocusScope.of(context).unfocus();
    final success = await widget.controller.createAccount();
    if (!mounted) return;
    if (success) {
      Navigator.of(context)
          .pushNamedAndRemoveUntil(AppRoutes.root, (_) => false);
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
        title: context.loc.auth_create_account,
        maxContentWidth: 480,
        child: AuthFormWidget(
          title: context.loc.auth_profile_heading,
          subtitle: context.loc.auth_register_subtitle,
          child: AutofillGroup(
            onDisposeAction: AutofillContextAction.cancel,
            child: Form(
              key: widget.controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextInputWidget(
                    key: const ValueKey('register_name'),
                    label: context.loc.form_name,
                    hintText: context.loc.form_name_hint,
                    controller: widget.controller.nameController,
                    inputTextType: InputTextType.name,
                    icon: Icons.person_outline,
                    autofillHints: const [AutofillHints.name],
                  ),
                  const SizedBox(height: AppSpacing.space16),
                  TextInputWidget(
                    key: const ValueKey('register_email'),
                    label: context.loc.form_email,
                    hintText: context.loc.form_email_hint,
                    controller: widget.controller.emailController,
                    inputTextType: InputTextType.email,
                    icon: Icons.mail_outline,
                    autofillHints: const [
                      AutofillHints.newUsername,
                      AutofillHints.email,
                    ],
                  ),
                  const SizedBox(height: AppSpacing.space16),
                  TextInputWidget(
                    key: const ValueKey('register_birth_date'),
                    label: context.loc.form_birth_date,
                    hintText: context.loc.form_birth_date_hint,
                    controller: widget.controller.birthDateController,
                    inputTextType: InputTextType.date,
                    dateValue: widget.controller.birthDate,
                    onDateChanged: widget.controller.setBirthDate,
                    lastDate: DateTime.now(),
                  ),
                  const SizedBox(height: AppSpacing.space16),
                  Text(
                    context.loc.form_gender,
                    style: context.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppSpacing.space8),
                  DropdownButtonFormField<Gender>(
                    key: const ValueKey('register_gender'),
                    initialValue: widget.controller.gender,
                    isExpanded: true,
                    style: context.textTheme.bodyMedium,
                    hint: Text(
                      context.loc.form_gender_hint,
                      style: context.theme.inputDecorationTheme.hintStyle,
                    ),
                    decoration: const InputDecoration(errorMaxLines: 3),
                    items: [
                      for (final gender in Gender.values)
                        DropdownMenuItem(
                          value: gender,
                          child: Text(gender.label(context)),
                        ),
                    ],
                    onChanged: widget.controller.setGender,
                    validator: (value) =>
                        value == null ? context.loc.form_required : null,
                  ),
                  const SizedBox(height: AppSpacing.space16),
                  TextInputWidget(
                    key: const ValueKey('register_password'),
                    label: context.loc.form_password,
                    hintText: context.loc.form_new_password_hint,
                    controller: widget.controller.passwordController,
                    inputTextType: InputTextType.password,
                    minPasswordLength: 6,
                    icon: Icons.lock_outline,
                    autofillHints: const [AutofillHints.newPassword],
                  ),
                  const SizedBox(height: AppSpacing.space16),
                  TextInputWidget(
                    key: const ValueKey('register_repeat_password'),
                    label: context.loc.form_repeat_password,
                    hintText: context.loc.form_repeat_password_hint,
                    controller: widget.controller.repeatPasswordController,
                    inputTextType: InputTextType.password,
                    textInputAction: TextInputAction.done,
                    icon: Icons.lock_outline,
                    autofillHints: const [AutofillHints.newPassword],
                    validator: (value) =>
                        value != widget.controller.passwordController.text
                        ? context.loc.form_password_mismatch
                        : null,
                    onFieldSubmitted: (_) => _onCreateAccountPressed(),
                  ),
                  const SizedBox(height: AppSpacing.space24),
                  AppButtonWidget(
                    text: context.loc.auth_create_account,
                    onPressed: _onCreateAccountPressed,
                  ),
                  const SizedBox(height: AppSpacing.space8),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(context.loc.auth_back_to_login),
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
