import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../app/theme.dart';
import '../l10n/app_localizations.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) => Container(
    width: 72,
    height: 72,
    alignment: Alignment.center,
    decoration: const BoxDecoration(
      color: AppColors.logo,
      borderRadius: Radii.logo,
    ),
    child: const Text(
      'LOGO',
      textScaler: TextScaler.noScaling,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppColors.onPrimary,
      ),
    ),
  );
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.busyLabel,
  });

  final String label;
  final VoidCallback? onPressed;
  final String? busyLabel;

  @override
  Widget build(BuildContext context) {
    final busy = busyLabel != null;
    final enabled = onPressed != null && !busy;
    return Semantics(
      button: true,
      enabled: enabled,
      child: Opacity(
        opacity: enabled || busy ? 1 : 0.35,
        child: Material(
          color: AppColors.primary,
          borderRadius: Radii.card,
          child: InkWell(
            borderRadius: Radii.card,
            onTap: enabled ? onPressed : null,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(Space.x16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (busy) ...[const _Spinner(), const SizedBox(width: 8)],
                  Flexible(
                    child: Text(
                      busyLabel ?? label,
                      textAlign: TextAlign.center,
                      style: AppText.button,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Spinner extends StatefulWidget {
  const _Spinner();

  @override
  State<_Spinner> createState() => _SpinnerState();
}

class _SpinnerState extends State<_Spinner>
    with SingleTickerProviderStateMixin {
  late final _turn = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _turn.stop();
    } else {
      _turn.repeat();
    }
  }

  @override
  void dispose() {
    _turn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RotationTransition(
    turns: _turn,
    child: const Icon(
      LucideIcons.loaderCircle,
      size: 20,
      color: AppColors.onPrimary,
    ),
  );
}

class LinkRow extends StatelessWidget {
  const LinkRow({
    super.key,
    required this.label,
    required this.onTap,
    this.before,
    this.alignment = Alignment.center,
    this.style,
  });

  final String label;
  final String? before;
  final TextStyle? style;
  final VoidCallback? onTap;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) => Align(
    alignment: alignment,
    child: Semantics(
      button: true,
      enabled: onTap != null,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: Space.tap),
          child: Align(
            alignment: alignment,
            widthFactor: 1,
            heightFactor: 1,
            child: Text.rich(
              TextSpan(
                children: [
                  if (before != null)
                    TextSpan(text: '$before ', style: AppText.linkMeta),
                  TextSpan(text: label),
                ],
              ),
              textAlign: TextAlign.center,
              style:
                  (style ??
                          (before == null ? AppText.link : AppText.linkStrong))
                      .copyWith(
                        color: onTap == null ? AppColors.textSecondary : null,
                      ),
            ),
          ),
        ),
      ),
    ),
  );
}

class OfflineNote extends StatelessWidget {
  const OfflineNote({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(
      vertical: Space.x12,
      horizontal: Space.x16,
    ),
    decoration: const BoxDecoration(
      color: AppColors.surfaceMuted,
      borderRadius: Radii.card,
    ),
    child: Row(
      children: [
        const Icon(LucideIcons.info, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: Space.x12),
        Expanded(
          child: Text(
            AppLocalizations.of(context).offlineNote,
            style: AppText.caption,
          ),
        ),
      ],
    ),
  );
}

class AlertBanner extends StatelessWidget {
  const AlertBanner({
    super.key,
    required this.title,
    this.message,
    this.icon = LucideIcons.triangleAlert,
    this.action,
    this.onAction,
  });

  final String title;
  final String? message;
  final IconData icon;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: Space.x12,
        horizontal: Space.x16,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceStrong,
        borderRadius: Radii.card,
        border: Border.all(
          color: AppColors.borderStrong,
          width: Borders.medium,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.textPrimary),
          const SizedBox(width: Space.x12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppText.label.copyWith(color: AppColors.textPrimary),
                ),
                if (message != null) ...[
                  const SizedBox(height: Space.x2),
                  Text(message!, style: AppText.caption),
                ],
                if (action != null)
                  LinkRow(
                    label: action!,
                    onTap: onAction,
                    alignment: Alignment.centerLeft,
                  ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class FieldError extends StatelessWidget {
  const FieldError(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          LucideIcons.triangleAlert,
          size: 16,
          color: AppColors.textPrimary,
        ),
        const SizedBox(width: Space.x8),
        Expanded(child: Text(message, style: AppText.captionStrong)),
      ],
    ),
  );
}

class _PillSwitch extends StatelessWidget {
  const _PillSwitch({required this.optionWidth, required this.options});

  final double optionWidth;
  final List<({bool selected, String label, Widget child, VoidCallback onTap})>
  options;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: Space.tap,
    child: Stack(
      children: [
        const Positioned.fill(
          top: 6,
          bottom: 6,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.surfaceStrong,
              borderRadius: Radii.pill,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.x2),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: Space.x2,
            children: [
              for (final option in options)
                Semantics(
                  button: true,
                  selected: option.selected,
                  label: option.label,
                  excludeSemantics: true,
                  onTap: option.onTap,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: option.onTap,
                    child: Center(
                      child: Container(
                        width: optionWidth,
                        height: 32,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: option.selected ? AppColors.surface : null,
                          borderRadius: Radii.pill,
                        ),
                        child: option.child,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    ),
  );
}

class LanguageSwitch extends ConsumerWidget {
  const LanguageSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = ref.watch(languageProvider);
    return _PillSwitch(
      optionWidth: 44,
      options: [
        for (final (code, short, name) in const [
          ('km', 'KH', 'ខ្មែរ'),
          ('en', 'EN', 'English'),
        ])
          (
            selected: language == code,
            label: name,
            onTap: () => ref.read(languageProvider.notifier).choose(code),
            child: Text(
              short,
              textScaler: TextScaler.noScaling,
              style: language == code
                  ? AppText.captionBold
                  : AppText.caption.copyWith(fontWeight: FontWeight.w500),
            ),
          ),
      ],
    );
  }
}

class ThemeSwitch extends ConsumerWidget {
  const ThemeSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dark = ref.watch(darkThemeProvider);
    final l10n = AppLocalizations.of(context);
    return _PillSwitch(
      optionWidth: 40,
      options: [
        for (final (value, icon, name) in [
          (false, LucideIcons.sun, l10n.lightTheme),
          (true, LucideIcons.moon, l10n.darkTheme),
        ])
          (
            selected: dark == value,
            label: name,
            onTap: () => ref.read(darkThemeProvider.notifier).choose(value),
            child: Icon(
              icon,
              size: 16,
              color: dark == value
                  ? AppColors.textPrimary
                  : AppColors.textSecondary,
            ),
          ),
      ],
    );
  }
}

void showToast(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.primaryStrong,
        elevation: 0,
        margin: const EdgeInsets.all(Space.x16),
        padding: const EdgeInsets.all(Space.x16),
        shape: const RoundedRectangleBorder(borderRadius: Radii.card),
        duration: const Duration(seconds: 4),
        content: Text(
          message,
          style: AppText.body.copyWith(color: AppColors.onPrimary),
        ),
      ),
    );
}
