import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mateblue/languages/landing_language.dart';
import 'package:mateblue/widgets/cookie_preferences.dart';

void main() {
  testWidgets('Cookie card leaves controls outside it usable', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 420));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    CookieChoice? choice;
    var pageButtonPressed = false;
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(1.4)),
          child: child!,
        ),
        home: Scaffold(
          body: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                child: TextButton(
                  onPressed: () => pageButtonPressed = true,
                  child: const Text('Idioma'),
                ),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 16,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 294),
                  child: CookiePreferences(
                    language: LandingLanguage.es,
                    current: null,
                    onSelected: (value) => choice = value,
                    onClose: () {},
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    await tester.tap(find.text('Idioma'));
    expect(pageButtonPressed, isTrue);
    await tester.ensureVisible(find.text('Aceptar todas'));
    expect(find.text('Aceptar todas').hitTestable(), findsOneWidget);
    await tester.tap(find.text('Aceptar todas'));
    expect(choice, CookieChoice.accepted);
    expect(tester.takeException(), isNull);
  });
}
