import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class MarkdownHeader extends StatelessComponent {
  const MarkdownHeader({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'markdown-header', [
      h1([Component.text('Státní rozpočet z peněženky')]),
      p([
        span(classes: 'highlight', [
          Component.text('Nikdo z nás nenosí po kapsách miliardy,'),
        ]),
        Component.text(
          ' a tak je těžké si představit, co znamenají jednotlivé položky státního rozpočtu. '
          'Je 13½ miliard Kč na hasiče hodně, nebo málo? '
          'Naštěstí na to existuje jednoduchý trik:',
        ),
      ]),
      ol([
        li([
          Component.text(
            'Zjistit, kolik průměrný Čech platí do státní pokladny každý týden ("daňový příjem na osobu/rok").',
          ),
        ]),
        li([
          Component.text(
            'Tuhle částku rozdělit přesně tak, jak ji dělí státní rozpočet.',
          ),
        ]),
      ]),
      p([
        Component.text(
          'Tím se člověk dostane na obnosy, se kterými se aspoň jednou za čas setká. '
          'Místo miliard jsme na desetikorunách až tisícikorunách. '
          'Zaplatit 20 Kč týdně za to, že někdo přijede vysekat moji rodinu, kdyby u nás v bytě nedejbože hořelo: to už si dokážu srovnat.',
        ),
      ]),
      p([
        Component.text(
          'Jestli chcete, aby obnosy víc odpovídaly tomu, co zaplatíte konkrétně vy na daních, stačí změnit políčko níže. Tady jsou příklady:',
        ),
      ]),
    ]);
  }
}

class MarkdownFooter extends StatelessComponent {
  const MarkdownFooter({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'markdown-footer', [
      p([
        Component.text(
          'Díky, že jste dočetli až sem. '
          'Pokud se vám projekt líbí, prosím sdílejte ho dál.',
        ),
      ]),
      p(classes: 'signature', [Component.text('— Filip Hráček, únor 2026')]),
      h3([Component.text('Zdroje:')]),
      ul([
        li([
          Component.text('výdaje'),
          ul([
            li([
              Component.text('oficiální vládní '),
              a(
                href:
                    'https://mf.gov.cz/cs/ministerstvo/media/tiskove-zpravy/2025/vlada-schvalila-navrh-statniho-rozpoctu-na-rok-202-61433',
                [Component.text('rozpočet na rok 2026')],
              ),
            ]),
            li([
              Component.text(
                'neuvádím zdaleka všechny položky, je jich asi 150 a často jsou dost nicneříkající',
              ),
            ]),
          ]),
        ]),
        li([
          Component.text(
            'průměrný příjem do státního rozpočtu na jednoho Čecha',
          ),
          ul([
            li([
              Component.text('celkové daňové příjmy státu z '),
              a(
                href:
                    'https://mf.gov.cz/cs/ministerstvo/media/tiskove-zpravy/2025/vlada-schvalila-navrh-statniho-rozpoctu-na-rok-202-61433',
                [Component.text('rozpočtu na rok 2026')],
              ),
              Component.text(' (1.909.164.963.778,- Kč)'),
            ]),
            li([
              Component.text('počet obyvatel '),
              a(
                href:
                    'https://csu.gov.cz/pocet-struktura-a-projekce-obyvatel?pocet=10&start=0&podskupiny=132&razeni=-datumVydani',
                [Component.text('podle ČSÚ 2025')],
              ),
              Component.text(' (10.909.500)'),
            ]),
            li([
              Component.text(
                'klasický vzoreček: daňový příjem na osobu/rok = celkový daňový příjem (včetně odvodů daňového charakteru) děleno počtem obyvatel',
              ),
            ]),
          ]),
        ]),
        li([
          Component.text(
            'průměrný příjem na jednoho ekonomicky aktivního Čecha',
          ),
          ul([
            li([
              Component.text('podíl ekonomicky aktivních obyvatel ze '),
              a(
                href:
                    'https://scitani.gov.cz/ekonomicka-aktivita#skupina-1700475',
                [Component.text('Sčítání 2021')],
              ),
              Component.text(' (53,5 %)'),
            ]),
          ]),
        ]),
      ]),
      h3([Component.text('Poděkování:')]),
      ul([
        li([
          a(href: 'https://www.mahdalova-skop.cz/', [
            Component.text('Michalu Škopovi'),
          ]),
          Component.text(
            ' za původní nápad ukazovat rozpočet na bankovkách a mincích z peněženky',
          ),
        ]),
        li([
          Component.text('Petrovi "Pixymu" Staníčkovi za podobný projekt, '),
          a(href: 'https://pixy.cz/rozpocet/', [
            Component.text('Státní rozpočet jako tisícikoruna'),
          ]),
        ]),
      ]),
    ]);
  }
}
