# ContaCarbo Flutter

Home do ContaCarbo migrada do Android nativo. Estrutura e padrão de controller inspirados no Meta Treino, com identidade própria.

## Organização

- `lib/core/theme`: AppColors, AppTypography e AppTheme do ContaCarbo. Use a escala de Theme.of(context).textTheme e os estilos de AppTypography.of(context) (bodyStrong, bodyMuted e action), que acompanham as cores do tema.
- `lib/features/home/presentation/controllers`: controller com ChangeNotifier.
- `lib/features/home/presentation/models`: estado da home e tipos de refeição.
- `lib/features/home/presentation/di`: composição da página e controller.
- `lib/features/home/presentation/ui/pages`: página com AnimatedBuilder e descarte do controller no dispose.
- `lib/features/home/presentation/ui/widgets`: componentes, incluindo MealCardWidget.
- `lib/gen`: acesso tipado aos assets gerado pelo FlutterGen.
- `assets`: imagens e fonte Inter do nativo.

Nesta etapa, o estado fica em memória na apresentação. Ainda não há persistência, camadas domain/data ou drawer. A HomePage recebe apenas o controller. As quatro refeições são fixas em um grid responsivo 2×2, com cliques vazios nesta etapa.

## Executar

```sh
flutter pub get
dart run build_runner build
flutter run
```

Após alterar assets no pubspec, execute novamente o build_runner. Não edite os arquivos em lib/gen manualmente.

## Temas

O app acompanha automaticamente o tema claro ou escuro do dispositivo (`ThemeMode.system`). As paletas ficam em AppColors e os temas em AppTheme. Cores de cards e textos vêm do tema; os estilos semânticos são acessados por `AppTypography.of(context)`.

A home usa status de configuração separados por refeição em `HomeUiState.mealConfigurations`. O controller expõe `updateMealConfiguration` para receber o resultado das futuras configurações de cálculo; nenhum parâmetro médico é definido pela home. Todos os cards iniciam pendentes e continuam com cliques vazios.

## Internacionalização e estrutura de página

Textos em `lib/l10n/app_pt.arb` e `app_en.arb`, com saída em `lib/l10n/generated`, seguindo a organização do Meta Treino. Use `context.loc` a partir de `core/extensions/context_extensions.dart`. Após alterar traduções, execute `flutter gen-l10n`. O idioma acompanha o dispositivo; inglês é o fallback.

`BasePageWidget` em `lib/core/widgets` centraliza scaffold, app bar opcional, degradê por tema, área segura, rolagem, largura máxima e padding. Cada página fornece seu conteúdo.

## Helpers de UI

`context_extensions.dart` oferece `context.loc`, `theme`, `textTheme`, `appColors`, `appTypography`, `textScaler`, `isLargeText` e `isDarkMode`. `TextMeasurementHelper.maxHeight` concentra a medição dos textos com a direção e a escala atuais. O `MealGridWidget` usa a largura disponível do `LayoutBuilder` e esse helper para dimensionar os cards.

Os espaçamentos ficam em `lib/core/theme/app_spacing.dart`. Use `AppSpacing.space16`, por exemplo, em `SizedBox`, `Padding` e espaçamento de grids.

Use `AppIconSize.size28` para tamanhos de ícones e `AppRadius.radius20` para arredondamentos. Os tokens ficam em `lib/core/theme`, junto de `AppSpacing`.

## Acesso ao tema e às traduções

Os widgets usam o `build` padrão e acessam `context.appColors`, `context.appTypography` e `context.loc` diretamente. O `BasePageWidget` continua concentrando a estrutura visual comum das páginas.

## Autenticação — UI

A entrada do app agora é o login. Login, cadastro e recuperação ficam em `features/auth/presentation`, separados em `login`, `create_account` e `password_recovery`, cada um com controllers, DI e UI, seguindo a organização do Meta Treino. A referência de fluxo é o AdegaDex. O TextInputWidget foi adaptado do Meta Treino ao tema ContaCarbo, com label externo, preenchimento, validação, visibilidade de senha e seletor de data. O cadastro contém nome, e-mail, nascimento, gênero, senha e confirmação.

Os botões de envio validam os formulários, sem simular login ou sucesso. Não há Firebase, chamadas de rede, persistência de credenciais, criação de conta ou envio de recuperação nesta etapa. A navegação entre essas telas já funciona e a recuperação recebe o e-mail digitado no login. A home continua registrada em `/home`. Login automático e restauração de sessão deverão ser conectados ao Firebase posteriormente.

Os widgets comuns da autenticação ficam em `features/auth/presentation/shared/ui/widgets`; modelos e extensões de gênero pertencem a `create_account`.

## Nomes de métodos

Prefira nomes que indiquem a ação e seu contexto, como `validateLoginForm`, `validateCreateAccountForm`, `validatePasswordRecoveryForm` e `onLoginPressed`. Evite nomes genéricos como `submit` ou `validate` em métodos próprios.
