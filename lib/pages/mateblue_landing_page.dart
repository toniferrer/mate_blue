import 'dart:ui' show ImageFilter;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/link.dart';

import '../languages/landing_language.dart';
import '../widgets/cookie_preferences.dart';
import '../widgets/feature_doodle.dart';
import 'website_policy_page.dart';

class MateBlueLandingPage extends StatefulWidget {
  const MateBlueLandingPage({super.key});

  @override
  State<MateBlueLandingPage> createState() => _MateBlueLandingPageState();
}

class _MateBlueLandingPageState extends State<MateBlueLandingPage> {
  static const _blue = Color(0xFF1747C7);
  static const double _featureSectionGap = 198;
  static const _ink = Color(0xFF12234B);

  var _language = LandingLanguage.es;
  CookieChoice? _cookieChoice;
  bool _showCookiePreferences = false;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      _cookieChoice = readCookieChoice();
      _showCookiePreferences = _cookieChoice == null;
    }
  }

  void _selectCookieChoice(CookieChoice choice) {
    saveCookieChoice(choice);
    setState(() {
      _cookieChoice = choice;
      _showCookiePreferences = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Semantics(
          localeForSubtree: Locale(_language.name),
          child: Stack(
            children: [
              CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: ColoredBox(
                      color: _blue,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(
                            24,
                            196,
                            24,
                            _featureSectionGap,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Semantics(
                                header: true,
                                child: Text(
                                  'MateBlue',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize:
                                        (MediaQuery.sizeOf(context).width *
                                                0.13)
                                            .clamp(36.0, 112.0),
                                    fontWeight: FontWeight.w800,
                                    height: 1.1,
                                  ),
                                ),
                              ),
                              ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: 680,
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    for (final section in _language.sections)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 28),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Semantics(
                                              header: true,
                                              child: Text(
                                                section.heading,
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 22,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              section.body,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 17,
                                                height: 1.55,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 40),
                              Text(
                                _language.comingSoon,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Wrap(
                                alignment: WrapAlignment.center,
                                spacing: 12,
                                runSpacing: 12,
                                children: [
                                  FilledButton.icon(
                                    onPressed: null,
                                    style: const ButtonStyle(
                                      minimumSize: WidgetStatePropertyAll(
                                        Size(0, 48),
                                      ),
                                      backgroundColor: WidgetStatePropertyAll(
                                        Colors.white,
                                      ),
                                      foregroundColor: WidgetStatePropertyAll(
                                        Color(0xFF586173),
                                      ),
                                    ),
                                    icon: const Icon(Icons.language, size: 20),
                                    label: const Text('Web'),
                                  ),
                                  const _StoreButton(
                                    label: 'App Store',
                                    url: 'https://www.apple.com/app-store/',
                                    logoAsset: 'assets/stores/app-store.png',
                                  ),
                                  const _StoreButton(
                                    label: 'Google Play Store',
                                    url: 'https://play.google.com/store/apps',
                                    logoAsset: 'assets/stores/google-play.png',
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: ColoredBox(
                      color: _blue,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          16,
                          0,
                          16,
                          _featureSectionGap,
                        ),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 1040),
                            child: _LandingFeatures(language: _language),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: ColoredBox(
                      color: _blue,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: FractionallySizedBox(
                            widthFactor: 0.9,
                            child: DecoratedBox(
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(24),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 28,
                                ),
                                child: _buildFooterContent(),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Positioned(top: 12, left: 16, right: 16, child: _buildHeader()),
              if (_showCookiePreferences)
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: 420,
                        maxHeight: MediaQuery.sizeOf(context).height * 0.7,
                      ),
                      child: CookiePreferences(
                        language: _language,
                        current: _cookieChoice,
                        onSelected: _selectCookieChoice,
                        onClose: () =>
                            setState(() => _showCookiePreferences = false),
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

  Widget _buildFooterContent() {
    final privacyTitle = switch (_language) {
      LandingLanguage.es => 'Privacidad',
      LandingLanguage.ca => 'Privadesa',
      LandingLanguage.en => 'Privacy',
      LandingLanguage.fr => 'Confidentialité',
      LandingLanguage.de => 'Datenschutz',
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (kIsWeb) ...[
          Semantics(
            header: true,
            child: Text(
              privacyTitle,
              style: const TextStyle(
                color: _ink,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 4),
          TextButtonTheme(
            data: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: _blue,
                minimumSize: const Size(0, 44),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              ),
            ),
            child: Wrap(
              spacing: 8,
              children: [
                for (final policy in WebsitePolicy.values)
                  TextButton(
                    onPressed: () => Navigator.pushNamed(
                      context,
                      policy.route,
                      arguments: _language,
                    ),
                    child: Text(policy.title(_language)),
                  ),
                TextButton(
                  onPressed: () =>
                      setState(() => _showCookiePreferences = true),
                  child: Text(cookiePreferencesTitle(_language)),
                ),
              ],
            ),
          ),
          const Divider(height: 24, color: Color(0xFFE7E9ED)),
        ],
        const Row(
          children: [
            Expanded(
              child: Text(
                '2027 © MateBlue. Todos los derechos reservados.',
                style: TextStyle(
                  color: Color(0xFF586173),
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
            ),
            SizedBox(width: 8),
            _FooterPaws(),
          ],
        ),
      ],
    );
  }

  Widget _buildHeader() {
    final radius = BorderRadius.circular(20);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 960),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: radius,
            boxShadow: const [
              BoxShadow(
                color: Color(0x2412234B),
                blurRadius: 20,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: radius,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: const Color(0xE0FFFFFF),
                  borderRadius: radius,
                  border: Border.all(color: const Color(0xB3FFFFFF)),
                ),
                child: Material(
                  type: MaterialType.transparency,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Flexible(
                          child: Text(
                            'MateBlue',
                            style: TextStyle(
                              color: _blue,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: PopupMenuButton<LandingLanguage>(
                            initialValue: _language,
                            tooltip: _language.menuLabel,
                            borderRadius: BorderRadius.circular(24),
                            position: PopupMenuPosition.under,
                            offset: const Offset(0, 8),
                            color: Colors.white,
                            surfaceTintColor: Colors.transparent,
                            shadowColor: const Color(0x2912234B),
                            elevation: 8,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                              side: const BorderSide(color: Color(0xFFE7E9ED)),
                            ),
                            onSelected: (language) {
                              setState(() => _language = language);
                            },
                            itemBuilder: (context) => [
                              for (final language in LandingLanguage.values)
                                CheckedPopupMenuItem(
                                  value: language,
                                  checked: language == _language,
                                  child: Semantics(
                                    localeForSubtree: Locale(language.name),
                                    child: Text(language.label),
                                  ),
                                ),
                            ],
                            child: Ink(
                              decoration: BoxDecoration(
                                color: const Color(0x99FFFFFF),
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  minHeight: 44,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.language,
                                        size: 17,
                                        color: _ink,
                                      ),
                                      const SizedBox(width: 6),
                                      Flexible(
                                        child: Text(
                                          _language.label,
                                          style: const TextStyle(
                                            color: _ink,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      const Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        size: 16,
                                        color: _ink,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LandingFeatures extends StatelessWidget {
  const _LandingFeatures({required this.language});

  final LandingLanguage language;

  @override
  Widget build(BuildContext context) {
    final features = language.features;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      child: Column(
        children: [
          Semantics(
            header: true,
            child: Text(
              features.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w700,
                height: 1.15,
              ),
            ),
          ),
          const SizedBox(height: 32),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 16,
            runSpacing: 24,
            children: [
              for (final doodle in FeatureDoodle.values)
                SizedBox(
                  width: 116,
                  child: Column(
                    children: [
                      CustomPaint(
                        size: const Size.square(40),
                        painter: FeatureDoodlePainter(doodle),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        features.labels[doodle.index],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FooterPaws extends StatelessWidget {
  const _FooterPaws();

  @override
  Widget build(BuildContext context) {
    const blue = _MateBlueLandingPageState._blue;

    return ExcludeSemantics(
      child: SizedBox(
        width: 82,
        height: 46,
        child: Stack(
          children: [
            Positioned(
              left: 3,
              bottom: 1,
              child: Transform.rotate(
                angle: -0.38,
                child: Icon(
                  Icons.pets,
                  color: blue.withValues(alpha: 0.32),
                  size: 20,
                ),
              ),
            ),
            Positioned(
              right: 4,
              top: 1,
              child: Transform.rotate(
                angle: 0.24,
                child: Icon(
                  Icons.pets,
                  color: blue.withValues(alpha: 0.42),
                  size: 23,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StoreButton extends StatelessWidget {
  const _StoreButton({
    required this.label,
    required this.url,
    required this.logoAsset,
  });

  final String label;
  final String url;
  final String logoAsset;

  @override
  Widget build(BuildContext context) {
    return Link(
      uri: Uri.parse(url),
      target: LinkTarget.blank,
      builder: (context, followLink) => FilledButton.icon(
        onPressed: followLink,
        style: FilledButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: _MateBlueLandingPageState._ink,
          minimumSize: const Size(0, 48),
        ),
        icon: Image.asset(
          logoAsset,
          width: 20,
          height: 20,
          excludeFromSemantics: true,
        ),
        label: Text(label),
      ),
    );
  }
}
