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

O estado das refeições fica em memória na apresentação. A autenticação tem camadas domain/data e persiste o perfil no Firestore; ainda não há drawer. A HomePage recebe apenas o controller. As quatro refeições são fixas em um grid responsivo 2×2, com cliques vazios nesta etapa.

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

## Autenticação com Firebase

A entrada `/` é a RootPage, que exibe um loading com “Preparando o app”, inicializa o Firebase e aguarda a restauração da sessão pelo Firebase Auth. Com uma sessão válida, segue para `/home`; sem sessão, abre `/login`. Falhas de inicialização exibem uma opção de tentar novamente. O SDK gerencia a persistência da sessão, sem guardar senhas no app.

Login, cadastro e recuperação ficam em `features/auth/presentation`, com repositório injetado nos controllers e serviço Firebase em `features/auth/data`. A `AsyncController`, em `lib/core/controllers`, compartilha loading, bloqueio de requisições simultâneas, tratamento de erros e proteção após dispose. Login, cadastro, recuperação e root mantêm seus métodos funcionais nos respectivos controllers. Os formulários validam os dados, bloqueiam envios simultâneos e exibem mensagens de erro localizadas em `InfoBottomSheet`, seguindo o padrão do Meta Treino. Confirmações e falhas de inicialização usam o mesmo componente. Após login ou cadastro, a pilha de navegação é limpa e o fluxo passa pela root.

O cadastro atualiza o nome no Firebase Auth e grava `users/{uid}` no Firestore com `uid`, `name`, `email`, `birthDate`, `gender`, `createdAt` e `updatedAt`. A data de nascimento representa a data civil em meia-noite UTC. Se o salvamento falhar, o serviço tenta excluir a conta recém-criada e encerra a sessão. Se essa compensação falhar, a mensagem informa que a conta existe com perfil incompleto. A home utiliza o nome do usuário autenticado.

A recuperação recebe o e-mail digitado no login e chama o envio de redefinição do Firebase Auth. A confirmação é neutra para não revelar se o endereço possui cadastro.

No console Firebase, habilite Authentication > Email/Password. As regras locais em `firestore.rules` limitam acesso ao perfil do próprio usuário e validam os campos. Para publicá-las no projeto configurado, execute:

```sh
firebase deploy --only firestore:rules --project conta-carbo-15095
```

Ativar o Firestore não publica automaticamente essas regras. A publicação substitui as regras existentes do projeto; revise-as se houver outras coleções em uso.

Para validar os controllers e o fluxo de restauração de sessão:

```sh
flutter analyze
flutter test
```

Os testes usam repositórios falsos e não criam contas nem enviam e-mails no projeto Firebase. A validação de ponta a ponta depende de executar o app com o provedor de e-mail/senha habilitado e as regras publicadas.

## Injeção de dependências

A estrutura segue o Meta Treino: `IDiContainer`, `GetItContainer` e `DiLocator` em `lib/core/di`; `AppPage` e `PageDependency` para compor as rotas. O `main` registra os serviços e repositórios compartilhados com `setupAppDependencies`, usando singletons criados sob demanda. O Firebase continua sendo inicializado pela root antes de acessar os serviços de autenticação.

Cada DI de página implementa `init()` e `getPage()`. O escopo da rota cria a DI e executa `init()` uma vez, registrando a controller com um `instanceName` exclusivo. `getPage()` recupera essa mesma instância durante reconstruções e hot reload. Os argumentos da rota ficam disponíveis em `PageDependency.routeArguments`; a recuperação de senha usa o e-mail recebido apenas na inicialização.

As páginas descartam seus controllers ao sair. A `BaseController<T>` remove o registro correspondente do container e impede notificações após o descarte. A `AsyncController<T>` mantém a execução assíncrona compartilhada. Abrir uma nova rota cria outra instância, sem compartilhar o estado dos formulários entre telas distintas.

## Nomes de métodos

Prefira nomes que indiquem a ação e seu contexto, como `validateLoginForm`, `validateCreateAccountForm`, `validatePasswordRecoveryForm` e `onLoginPressed`. Evite nomes genéricos como `submit` ou `validate` em métodos próprios.
