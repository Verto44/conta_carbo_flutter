// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get app_name => 'ContaCarbo';

  @override
  String get home_greeting => 'Olá!';

  @override
  String home_greeting_with_name(String name) {
    return 'Olá, $name!';
  }

  @override
  String get home_choose_meal => 'Escolha sua refeição';

  @override
  String get meal_breakfast => 'Café';

  @override
  String get meal_lunch => 'Almoço';

  @override
  String get meal_dinner => 'Jantar';

  @override
  String get meal_snack => 'Lanche';

  @override
  String get meal_start_counting => 'Iniciar contagem';

  @override
  String get meal_configure_calculation => 'Configurar cálculo';

  @override
  String get auth_welcome => 'Bem-vindo ao ContaCarbo';

  @override
  String get auth_login_subtitle => 'Acesse sua conta para continuar.';

  @override
  String get auth_login => 'Entrar';

  @override
  String get auth_create_account => 'Criar conta';

  @override
  String get auth_no_account => 'Ainda não tem uma conta?';

  @override
  String get auth_forgot_password => 'Esqueci minha senha';

  @override
  String get auth_profile_heading => 'Vamos conhecer você';

  @override
  String get auth_register_subtitle =>
      'Preencha seus dados para preparar sua conta.';

  @override
  String get auth_recover_account => 'Recuperar conta';

  @override
  String get auth_recovery_heading => 'Esqueceu sua senha?';

  @override
  String get auth_recovery_subtitle =>
      'Informe o e-mail da sua conta para solicitar a recuperação de acesso.';

  @override
  String get auth_send_recovery => 'Solicitar recuperação';

  @override
  String get auth_back_to_login => 'Voltar para o login';

  @override
  String get form_name => 'Nome completo';

  @override
  String get form_name_hint => 'Como você se chama?';

  @override
  String get form_email => 'E-mail';

  @override
  String get form_email_hint => 'voce@exemplo.com';

  @override
  String get form_password => 'Senha';

  @override
  String get form_repeat_password => 'Repetir senha';

  @override
  String get form_password_hint => 'Digite sua senha';

  @override
  String get form_new_password_hint => 'Pelo menos 6 caracteres';

  @override
  String get form_repeat_password_hint => 'Digite a senha novamente';

  @override
  String get form_birth_date => 'Data de nascimento';

  @override
  String get form_birth_date_hint => 'Selecione sua data de nascimento';

  @override
  String get form_gender => 'Gênero';

  @override
  String get form_gender_hint => 'Selecione uma opção';

  @override
  String get gender_female => 'Feminino';

  @override
  String get gender_male => 'Masculino';

  @override
  String get gender_non_binary => 'Não binário';

  @override
  String get gender_prefer_not_to_say => 'Prefiro não informar';

  @override
  String get form_required => 'Preencha este campo.';

  @override
  String get form_invalid_email => 'Informe um e-mail válido.';

  @override
  String get form_password_too_short => 'Use pelo menos 6 caracteres.';

  @override
  String get form_password_mismatch => 'As senhas não coincidem.';

  @override
  String get form_show_password => 'Mostrar senha';

  @override
  String get form_hide_password => 'Ocultar senha';

  @override
  String get form_select_date => 'Selecionar data';
}
