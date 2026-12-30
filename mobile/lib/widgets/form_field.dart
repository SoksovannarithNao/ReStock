import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../app/theme.dart';
import '../l10n/app_localizations.dart';
import 'controls.dart';

class AppFormField extends StatefulWidget {
  const AppFormField({
    super.key,
    required this.label,
    required this.controller,
    required this.placeholder,
    this.leading,
    this.password = false,
    this.error,
    this.hint,
    this.keyboardType,
    this.autofillHints,
    this.inputAction,
    this.maxLength = 254,
    this.onLeave,
    this.onSubmitted,
  });

  final String label;
  final TextEditingController controller;
  final String placeholder;
  final Widget? leading;
  final bool password;
  final String? error;
  final String? hint;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;
  final TextInputAction? inputAction;
  final int maxLength;
  final VoidCallback? onLeave;
  final VoidCallback? onSubmitted;

  @override
  State<AppFormField> createState() => _AppFormFieldState();
}

class _AppFormFieldState extends State<AppFormField> {
  final _focus = FocusNode();
  bool _hidden = true;

  @override
  void initState() {
    super.initState();
    _focus.addListener(() {
      if (!_focus.hasFocus) widget.onLeave?.call();
      setState(() {});
    });
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final width = widget.error != null
        ? Borders.strong
        : _focus.hasFocus
        ? Borders.medium
        : Borders.thin;
    final input = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _focus.requestFocus,
      child: Container(
        constraints: const BoxConstraints(minHeight: 53),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: Radii.input,
          border: Border.all(
            color: width == Borders.thin
                ? AppColors.border
                : AppColors.borderStrong,
            width: width,
          ),
        ),
        padding: EdgeInsets.only(
          left: 17 - width,
          right: widget.password ? 3 - width : 17 - width,
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: widget.controller,
                focusNode: _focus,
                obscureText: widget.password && _hidden,
                keyboardType: widget.keyboardType,
                autofillHints: widget.autofillHints,
                textInputAction: widget.inputAction,
                autocorrect: false,
                enableSuggestions: false,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(widget.maxLength),
                ],
                style: AppText.body.copyWith(color: AppColors.textPrimary),
                onSubmitted: (_) => widget.onSubmitted?.call(),
                decoration: InputDecoration(
                  isCollapsed: true,
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 17 - width),
                  hintText: widget.placeholder,
                  hintStyle: AppText.body,
                ),
              ),
            ),
            if (widget.password)
              IconButton(
                constraints: const BoxConstraints.tightFor(
                  width: Space.tap,
                  height: Space.tap,
                ),
                iconSize: 20,
                color: AppColors.textSecondary,
                tooltip: _hidden ? l10n.showPassword : l10n.hidePassword,
                icon: Icon(_hidden ? LucideIcons.eye : LucideIcons.eyeOff),
                onPressed: () => setState(() => _hidden = !_hidden),
              ),
          ],
        ),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Space.x8,
      children: [
        Text(widget.label, style: AppText.label),
        Semantics(
          label: widget.label,
          child: widget.leading == null
              ? input
              : Row(
                  spacing: Space.x8,
                  children: [
                    widget.leading!,
                    Expanded(child: input),
                  ],
                ),
        ),
        if (widget.error != null)
          FieldError(widget.error!)
        else if (widget.hint != null)
          Text(widget.hint!, style: AppText.caption),
      ],
    );
  }
}
