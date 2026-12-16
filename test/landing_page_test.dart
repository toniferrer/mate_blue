import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mateblue/pages/mateblue_landing_page.dart';

void main() {
  testWidgets('Store buttons and footer fit on a narrow landing page', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 420));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(1.4)),
          child: child!,
        ),
        home: const MateBlueLandingPage(),
      ),
    );

    await tester.scrollUntilVisible(
      find.text('Muy pronto disponible para'),
      250,
    );
    await tester.scrollUntilVisible(find.text('Google Play Store'), 100);
    await tester.scrollUntilVisible(find.text('Gestor de mascotas'), 100);
    await tester.scrollUntilVisible(
      find.textContaining('2027 © MateBlue'),
      100,
    );

    expect(tester.takeException(), isNull);
  });
}
