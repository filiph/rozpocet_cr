// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:rozpocet_cr/components/ministry_card.dart' as _ministry_card;
import 'package:rozpocet_cr/components/ministry_comparison_table.dart'
    as _ministry_comparison_table;
import 'package:rozpocet_cr/components/money_display.dart' as _money_display;
import 'package:rozpocet_cr/app.dart' as _app;

/// Default [ServerOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.server.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultServerOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ServerOptions get defaultServerOptions => ServerOptions(
  clientId: 'main.client.dart.js',
  clients: {_app.App: ClientTarget<_app.App>('app')},
  styles: () => [
    ..._ministry_card.MinistryCard.styles,
    ..._ministry_comparison_table.MinistryComparisonTable.styles,
    ..._money_display.MoneyDisplay.styles,
    ..._app.AppState.styles,
  ],
);
