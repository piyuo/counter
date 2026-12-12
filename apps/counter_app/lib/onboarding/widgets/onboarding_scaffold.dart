import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/onboarding/widgets/onboarding_util.dart';
import 'package:feature_pip/feature_pip.dart' as feature_pip;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_appkit/flutter_appkit.dart' as appkit;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_l10n/shared_l10n.dart' show L10nExtension;

enum NextButtonAction { next, start, none }

final _primaryColor = Colors.blue.shade700;

// add typedef function builder that will take a BuildContext return list of Widget
typedef ContentBuilder = List<Widget> Function(BuildContext context);

class OnboardingScaffold extends ConsumerWidget {
  const OnboardingScaffold({
    required this.builder,
    this.footBuilder,
    this.showSkipIntro = false,
    this.onNextButtonPressed,
    this.isLoading = false,
    this.nextButtonAction = NextButtonAction.next,
    this.automaticallyImplyLeading = true,
    this.title,
    this.popEnabled = true,
    super.key,
  });

  final bool isLoading;

  final ContentBuilder builder;

  final ContentBuilder? footBuilder;

  final bool showSkipIntro;

  final VoidCallback? onNextButtonPressed;

  final NextButtonAction nextButtonAction;

  final String? title;

  final bool popEnabled;

  /// Whether to show a back button automatically when the navigator can pop.
  ///
  /// Defaults to true.
  final bool automaticallyImplyLeading;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final introTheme = ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(brightness: Brightness.light, seedColor: _primaryColor),
      textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: _primaryColor)),
      textTheme: const TextTheme(
        titleLarge: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        bodyMedium: TextStyle(fontSize: 16.0, color: Colors.blueGrey),
        bodySmall: TextStyle(fontSize: 14.0, color: Colors.blueGrey),
        labelLarge: TextStyle(fontSize: 18.0, color: Colors.blue),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(backgroundColor: _primaryColor, foregroundColor: Colors.white),
      ),
    );

    Widget? effectiveLeading;
    if (automaticallyImplyLeading) {
      final router = GoRouter.of(context);
      final canPop = router.canPop();
      if (canPop) {
        effectiveLeading = Padding(
          padding: const EdgeInsets.only(left: 8),
          child: _OnboardingBackButton(popEnabled: popEnabled),
        );
      }
    }

    return Theme(
      data: introTheme,
      child: feature_pip.PipScaffold(
        appBarBackgroundColor: introTheme.appBarTheme.backgroundColor ?? introTheme.colorScheme.surface,
        automaticallyImplyLeading: automaticallyImplyLeading,
        leading: effectiveLeading,
        action: showSkipIntro
            ? Padding(
                padding: EdgeInsetsGeometry.only(right: 8),
                child: TextButton(
                  onPressed: () {
                    ref.read(core_domain.usageServiceProvider).logEvent(core_domain.SkipIntroEvent());
                    goToCameraTestOrAction(ref);
                  },
                  child: Text(context.l.onboarding_skip_action, style: TextStyle(fontSize: 18, color: Colors.blue)),
                ),
              )
            : null,
        builder: (scrollController) {
          return Builder(
            builder: (innerContext) {
              return Container(
                width: double.infinity,
                height: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                decoration: BoxDecoration(
                  color: Theme.of(innerContext).colorScheme.surface,
                  borderRadius: BorderRadius.circular(10.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 10.0,
                      spreadRadius: 0,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(0, feature_pip.kScrollContentAppbarPadding, 0, 0),
                  controller: scrollController,
                  child: Column(
                    children: [
                      if (title != null)
                        Text(
                          title!,
                          style: Theme.of(innerContext).textTheme.titleLarge!.copyWith(
                            color: nextButtonAction == NextButtonAction.start ? Colors.green : null,
                          ),
                        ),
                      const SizedBox(height: 8.0),
                      ...builder(innerContext),
                      const SizedBox(height: 15.0),
                      if (nextButtonAction != NextButtonAction.none)
                        IntroNextButton(
                          text: nextButtonAction == NextButtonAction.next
                              ? context.l.onboarding_next_action
                              : context.l.onboarding_start_action,
                          color: nextButtonAction == NextButtonAction.next ? Colors.blue : Colors.green,
                          onPressed: onNextButtonPressed,
                          isLoading: isLoading,
                        ),
                      if (footBuilder != null) ...footBuilder!(innerContext),
                      onboardingSpacer(),
                      Wrap(
                        alignment: WrapAlignment.center,
                        children: [
                          onboardingTextButton(context.l.privacy, fontSize: 12, () {
                            appkit.netOpenUrl('https://piyuo.com/privacy');
                          }),
                          onboardingTextButton(context.l.terms, fontSize: 12, () {
                            appkit.netOpenUrl('https://piyuo.com/terms');
                          }),
                          onboardingTextButton(context.l.dpa, fontSize: 12, () {
                            appkit.netOpenUrl('https://piyuo.com/dpa');
                          }),
                          onboardingTextButton(context.l.settings_screen_language_title, fontSize: 12, () {
                            ref.push(const core_domain.OpenLanguage());
                          }),
                        ],
                      ),
                      const SizedBox(height: 100.0), // bottom padding so next button won't be too close to the edge
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// Back button used in [OnboardingScaffold]'s leading slot.
///
/// Re-checks [GoRouter.canPop] at tap time (not just at build time) and
/// guards against a second tap firing before the first pop is processed —
/// both of which can otherwise throw `GoError: There is nothing to pop`
/// when the button is double-tapped or the stack changes right before the
/// tap lands.
class _OnboardingBackButton extends StatefulWidget {
  const _OnboardingBackButton({required this.popEnabled});

  final bool popEnabled;

  @override
  State<_OnboardingBackButton> createState() => _OnboardingBackButtonState();
}

class _OnboardingBackButtonState extends State<_OnboardingBackButton> {
  bool _handled = false;

  void _handlePop() {
    if (_handled) return;
    final router = GoRouter.of(context);
    if (!router.canPop()) return;
    _handled = true;
    router.pop();
  }

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: widget.popEnabled ? _handlePop : null,
      child: Text(context.l.onboarding_back_action, style: const TextStyle(fontSize: 18)),
    );
  }
}

class IntroNextButton extends StatelessWidget {
  const IntroNextButton({required this.text, required this.color, this.onPressed, this.isLoading = false, super.key});

  final VoidCallback? onPressed;

  /// When true, shows a loading indicator next to the button text and disables the button.
  final bool isLoading;

  final String text;

  final Color color;

  @override
  Widget build(BuildContext context) {
    final isMacOS = Theme.of(context).platform == TargetPlatform.macOS;

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: EdgeInsets.symmetric(vertical: isMacOS ? 18.0 : 12.0),
        minimumSize: Size(0, isMacOS ? 48.0 : 40.0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
        elevation: 4,
        shadowColor: Colors.black,
        disabledBackgroundColor: color.withValues(alpha: 0.3),
      ),
      onPressed: isLoading ? null : onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
          ),
          if (isLoading) ...[
            SizedBox(width: 20),
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

Widget onboardingSpacer() {
  return const SizedBox(height: 20.0);
}

Widget onboardingImage(String assetPath) {
  return SizedBox(height: 240, child: Image.asset(assetPath, fit: BoxFit.cover));
}

Widget onboardingPanel(Widget child) {
  return Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    clipBehavior: Clip.antiAlias,
    elevation: 2,
    child: child,
  );
}

Widget onboardingTextField(BuildContext context, String text) {
  return TextFormField(
    initialValue: text,
    readOnly: true,
    style: const TextStyle(fontSize: 14, color: Colors.blue),
    decoration: InputDecoration(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
      suffixIcon: IconButton(
        icon: const Icon(Icons.copy),
        onPressed: () async {
          Clipboard.setData(ClipboardData(text: text));
          appkit.showMessage(message: context.l.piyuo_server_screen_copy_success);
        },
      ),
    ),
  );
}

Widget onboardingTextButton(String text, VoidCallback onPressed, {double fontSize = 16}) {
  return TextButton(
    onPressed: onPressed,
    child: Text(
      text,
      style: TextStyle(fontSize: fontSize, color: Colors.blue),
    ),
  );
}
