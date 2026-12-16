import 'package:material_ui/material_ui.dart';

import '../languages/landing_language.dart';

enum WebsitePolicy {
  cookies('/cookies'),
  privacy('/privacidad');

  const WebsitePolicy(this.route);

  final String route;

  String title(LandingLanguage language) => switch ((this, language)) {
    (cookies, LandingLanguage.es) => 'Política de cookies',
    (cookies, LandingLanguage.ca) => 'Política de galetes',
    (cookies, LandingLanguage.en) => 'Cookie policy',
    (cookies, LandingLanguage.fr) => 'Politique de cookies',
    (cookies, LandingLanguage.de) => 'Cookie-Richtlinie',
    (privacy, LandingLanguage.es) => 'Política de privacidad',
    (privacy, LandingLanguage.ca) => 'Política de privadesa',
    (privacy, LandingLanguage.en) => 'Privacy policy',
    (privacy, LandingLanguage.fr) => 'Politique de confidentialité',
    (privacy, LandingLanguage.de) => 'Datenschutzerklärung',
  };

  List<String> paragraphs(LandingLanguage language) =>
      switch ((this, language)) {
        (cookies, LandingLanguage.es) => [
          'Esta web no utiliza cookies. El gestor guarda tu elección en el almacenamiento local de tu navegador. La preferencia se queda en ese navegador.',
          'Puedes cambiar tu elección en «Preferencias de cookies», en el pie de la página principal, o borrarla desde los ajustes de tu navegador.',
        ],
        (cookies, LandingLanguage.ca) => [
          'Aquest web no utilitza galetes. El gestor desa la teva tria a l’emmagatzematge local del navegador. La preferència es queda en aquest navegador.',
          'Pots canviar la tria a «Preferències de galetes», al peu de la pàgina principal, o esborrar-la des dels ajustos del navegador.',
        ],
        (cookies, LandingLanguage.en) => [
          'This website does not use cookies. The cookie manager saves your choice in your browser’s local storage. The preference stays in that browser.',
          'You can change your choice under “Cookie preferences” in the homepage footer or clear it in your browser settings.',
        ],
        (cookies, LandingLanguage.fr) => [
          'Ce site n’utilise pas de cookies. Le gestionnaire enregistre votre choix dans le stockage local de votre navigateur. La préférence reste dans ce navigateur.',
          'Vous pouvez modifier votre choix dans « Préférences de cookies » en bas de la page d’accueil ou l’effacer dans les paramètres de votre navigateur.',
        ],
        (cookies, LandingLanguage.de) => [
          'Diese Website verwendet keine Cookies. Der Cookie-Manager speichert deine Auswahl im lokalen Speicher deines Browsers. Die Einstellung bleibt in diesem Browser.',
          'Du kannst deine Auswahl unter „Cookie-Einstellungen“ in der Fußzeile der Startseite ändern oder in den Browsereinstellungen löschen.',
        ],
        (privacy, LandingLanguage.es) => [
          'Actualmente, esta web de MateBlue no recopila datos personales de quienes la visitan. La elección del gestor de cookies se guarda localmente en tu navegador.',
          'Esta política se aplica a la web de MateBlue. Los sitios externos que visites desde aquí se rigen por sus propias políticas.',
        ],
        (privacy, LandingLanguage.ca) => [
          'Actualment, aquest web de MateBlue no recull dades personals de les persones que el visiten. La tria del gestor de galetes es desa localment al teu navegador.',
          'Aquesta política s’aplica al web de MateBlue. Els llocs externs que visitis des d’aquí es regeixen per les seves pròpies polítiques.',
        ],
        (privacy, LandingLanguage.en) => [
          'The MateBlue website currently collects no personal data from visitors. Your cookie preference is stored locally in your browser.',
          'This policy applies to the MateBlue website. External sites you visit from here have their own policies.',
        ],
        (privacy, LandingLanguage.fr) => [
          'Le site MateBlue ne collecte actuellement aucune donnée personnelle sur ses visiteurs. Votre préférence de cookies est enregistrée localement dans votre navigateur.',
          'Cette politique s’applique au site MateBlue. Les sites externes que vous visitez depuis ce site ont leurs propres politiques.',
        ],
        (privacy, LandingLanguage.de) => [
          'Die MateBlue-Website erhebt derzeit keine personenbezogenen Daten von Besuchern. Deine Cookie-Einstellung wird lokal in deinem Browser gespeichert.',
          'Diese Richtlinie gilt für die MateBlue-Website. Für externe Websites, die du von hier aus besuchst, gelten deren eigene Richtlinien.',
        ],
      };
}

class WebsitePolicyPage extends StatelessWidget {
  const WebsitePolicyPage({
    super.key,
    required this.policy,
    required this.language,
  });

  final WebsitePolicy policy;
  final LandingLanguage language;

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF1747C7);
    return Scaffold(
      backgroundColor: blue,
      appBar: AppBar(
        backgroundColor: blue,
        foregroundColor: Colors.white,
        title: const Text('MateBlue'),
      ),
      body: SafeArea(
        child: Semantics(
          localeForSubtree: Locale(language.name),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 680),
                  child: Card(
                    color: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Semantics(
                            header: true,
                            child: Text(
                              policy.title(language),
                              style: const TextStyle(
                                color: Color(0xFF12234B),
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          for (final paragraph in policy.paragraphs(language))
                            Padding(
                              padding: const EdgeInsets.only(top: 16),
                              child: Text(
                                paragraph,
                                style: const TextStyle(
                                  color: Color(0xFF586173),
                                  fontSize: 17,
                                  height: 1.55,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
