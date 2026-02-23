/// The entrypoint for the **server** environment.
///
/// The [main] method will only be executed on the server during pre-rendering.
/// To run code on the client, check the `main.client.dart` file.
library;

import 'package:jaspr/dom.dart';
// Server-specific Jaspr import.
import 'package:jaspr/server.dart';

// Imports the [App] component.
import 'app.dart';
// This file is generated automatically by Jaspr, do not remove or edit.
import 'main.server.options.dart';

void main() {
  // Initializes the server environment with the generated default options.
  Jaspr.initializeApp(options: defaultServerOptions);

  // Starts the app.
  //
  // [Document] renders the root document structure (<html>, <head> and <body>)
  // with the provided parameters and components.
  runApp(
    Document(
      lang: 'cs',
      title: 'Státní rozpočet z peněženky',
      meta: {'viewport': 'width=device-width, initial-scale=1.0'},
      styles: [
        // Special import rule to include to another css file.
        css.import('https://fonts.googleapis.com/css?family=Roboto'),
        // Each style rule takes a valid css selector and a set of styles.
        // Styles are defined using type-safe css bindings and can be freely chained and nested.
        css('html, body').styles(
          width: 100.percent,
          minHeight: 100.vh,
          padding: .zero,
          margin: .zero,
          fontFamily: const .list([
            FontFamily('Roboto'),
            FontFamilies.sansSerif,
          ]),
        ),
        css('h1').styles(margin: .unset, fontSize: 4.rem),
      ],
      head: [
        meta(
          attributes: {'http-equiv': 'X-UA-Compatible', 'content': 'ie=edge'},
        ),

        meta(name: 'fediverse:creator', content: '@filiph@mastodon.social'),

        meta(
          attributes: {
            'property': 'og:title',
            'content': 'Státní rozpočet z peněženky',
          },
        ),
        meta(
          attributes: {
            'property': 'og:url',
            'content': 'https://fajfka.cz/rozpocet/',
          },
        ),
        meta(
          attributes: {
            'property': 'og:description',
            'content':
                'Málokdo z nás nosí po kapsách miliardy, a tak je skoro nemožné si představit, co znamenají jednotlivé položky státního rozpočtu.',
          },
        ),
        meta(
          attributes: {
            'property': 'og:image',
            'content': 'https://fajfka.cz/rozpocet/social-image.jpg',
          },
        ),
        meta(attributes: {'property': 'og:type', 'content': 'article'}),
        meta(attributes: {'property': 'og:site_name', 'content': 'fajfka.cz'}),

        meta(name: 'twitter:card', content: 'summary_large_image'),
        meta(name: 'twitter:title', content: 'Státní rozpočet z peněženky'),
        meta(
          name: 'twitter:description',
          content:
              'Málokdo z nás nosí po kapsách miliardy, a tak je skoro nemožné si představit, co znamenají jednotlivé položky státního rozpočtu.',
        ),
        meta(
          name: 'twitter:image',
          content: 'https://fajfka.cz/rozpocet/social-image.jpg',
        ),
        meta(name: 'twitter:site', content: '@filiphracek'),
      ],
      body: App(),
    ),
  );
}
