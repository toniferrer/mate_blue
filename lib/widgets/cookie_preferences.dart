import 'package:material_ui/material_ui.dart';

import '../languages/landing_language.dart';
import 'cookie_storage_stub.dart'
    if (dart.library.js_interop) 'cookie_storage_web.dart';

enum CookieChoice { essential, accepted }

CookieChoice? readCookieChoice() => switch (readCookiePreference()) {
  'essential' => CookieChoice.essential,
  'accepted' => CookieChoice.accepted,
  _ => null,
};

String cookiePreferencesTitle(LandingLanguage language) => switch (language) {
  LandingLanguage.es => 'Preferencias de cookies',
  LandingLanguage.ca => 'Preferències de galetes',
  LandingLanguage.en => 'Cookie preferences',
  LandingLanguage.fr => 'Préférences de cookies',
  LandingLanguage.de => 'Cookie-Einstellungen',
};

void saveCookieChoice(CookieChoice choice) =>
    writeCookiePreference(choice.name);

class CookiePreferences extends StatelessWidget {
  const CookiePreferences({
    super.key,
    required this.language,
    required this.current,
    required this.onSelected,
    required this.onClose,
  });

  final LandingLanguage language;
  final CookieChoice? current;
  final ValueChanged<CookieChoice> onSelected;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final (description, reject, accept, close) = switch (language) {
      LandingLanguage.es => (
        'MateBlue guarda tu elección en este navegador. Actualmente la web no usa cookies opcionales. Puedes cambiar tu elección en el pie de página.',
        'Solo necesarias',
        'Aceptar todas',
        'Cerrar',
      ),
      LandingLanguage.ca => (
        'MateBlue desa la teva tria en aquest navegador. Actualment el web no utilitza galetes opcionals. Pots canviar la tria al peu de pàgina.',
        'Només necessàries',
        'Accepta-les totes',
        'Tanca',
      ),
      LandingLanguage.en => (
        'MateBlue saves your choice in this browser. The site currently uses no optional cookies. You can change your choice in the footer.',
        'Essential only',
        'Accept all',
        'Close',
      ),
      LandingLanguage.fr => (
        'MateBlue enregistre votre choix dans ce navigateur. Le site n’utilise actuellement aucun cookie facultatif. Vous pouvez modifier votre choix en bas de page.',
        'Cookies essentiels',
        'Tout accepter',
        'Fermer',
      ),
      LandingLanguage.de => (
        'MateBlue speichert deine Auswahl in diesem Browser. Die Website verwendet derzeit keine optionalen Cookies. Du kannst deine Auswahl in der Fußzeile ändern.',
        'Nur notwendige',
        'Alle akzeptieren',
        'Schließen',
      ),
    };

    const blue = Color(0xFF1747C7);
    const ink = Color(0xFF12234B);
    final buttonStyle = OutlinedButton.styleFrom(
      foregroundColor: blue,
      minimumSize: const Size(0, 48),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      side: const BorderSide(color: blue),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
    );

    return Semantics(
      container: true,
      localeForSubtree: Locale(language.name),
      child: Material(
        color: Colors.white,
        elevation: 10,
        shadowColor: const Color(0x6612234B),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Color(0xFFE7E9ED)),
        ),
        clipBehavior: Clip.antiAlias,
        child: SingleChildScrollView(
          primary: false,
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.cookie_outlined, color: blue),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: Text(
                        cookiePreferencesTitle(language),
                        style: const TextStyle(
                          color: ink,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ),
                  if (current != null)
                    IconButton(
                      tooltip: close,
                      onPressed: onClose,
                      icon: const Icon(Icons.close, color: ink),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: const TextStyle(
                  color: Color(0xFF586173),
                  fontSize: 15,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (option, label) in [
                    (CookieChoice.essential, reject),
                    (CookieChoice.accepted, accept),
                  ])
                    OutlinedButton(
                      style: current == option
                          ? buttonStyle.copyWith(
                              backgroundColor: const WidgetStatePropertyAll(
                                Color(0xFFEAF0FF),
                              ),
                            )
                          : buttonStyle,
                      onPressed: () => onSelected(option),
                      child: Semantics(
                        selected: current == option,
                        child: Text(label),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
