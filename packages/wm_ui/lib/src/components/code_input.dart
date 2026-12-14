import 'dart:ui' show FontFeature;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../tokens/tokens.dart';

/// One-time code entry: N boxes drawn over a single hidden TextField,
class CodeInput extends StatefulWidget {
  const CodeInput({
    super.key,
    this.length = 6,
    this.controller,
    this.onChanged,
    this.onCompleted,
    this.errorText,
    this.enabled = true,
    this.autofocus = true,
    this.label = 'Verification code',
  });

  final int length;

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;

  final String? errorText;
  final bool enabled;
  final bool autofocus;
  final String label;

  @override
  State<CodeInput> createState() => _CodeInputState();
}

class _CodeInputState extends State<CodeInput> {
  late final TextEditingController _controller =
      widget.controller ?? TextEditingController();
  final FocusNode _focus = FocusNode();

  void _rebuild() => setState(() {});

  @override
  void initState() {
    super.initState();
    _controller.addListener(_rebuild);
    _focus.addListener(_rebuild);
  }

  @override
  void dispose() {
    _controller.removeListener(_rebuild);
    if (widget.controller == null) _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    final code = _controller.text;
    final hasError = widget.errorText != null;
    final active = code.length.clamp(0, widget.length - 1);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            ExcludeSemantics(
              child: Row(
                children: [
                  for (var i = 0; i < widget.length; i++) ...[
                    if (i > 0) const SizedBox(width: WmSpacing.sm),
                    Expanded(
                      child: _Box(
                        digit: i < code.length ? code[i] : '',
                        active: _focus.hasFocus && i == active,
                        error: hasError,
                        enabled: widget.enabled,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Positioned.fill(
              child: Opacity(
                opacity: 0,
                alwaysIncludeSemantics: true,
                child: TextField(
                  controller: _controller,
                  focusNode: _focus,
                  enabled: widget.enabled,
                  autofocus: widget.autofocus,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  showCursor: false,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(widget.length),
                  ],
                  decoration: InputDecoration.collapsed(hintText: widget.label),
                  onChanged: (value) {
                    widget.onChanged?.call(value);
                    if (value.length == widget.length) {
                      widget.onCompleted?.call(value);
                    }
                  },
                ),
              ),
            ),
          ],
        ),
        if (hasError) ...[
          const SizedBox(height: WmSpacing.sm),
          Semantics(
            liveRegion: true,
            child: Text(
              widget.errorText!,
              style: WmTypography.caption.copyWith(color: colors.error),
            ),
          ),
        ],
      ],
    );
  }
}

class _Box extends StatelessWidget {
  const _Box({
    required this.digit,
    required this.active,
    required this.error,
    required this.enabled,
  });

  final String digit;
  final bool active;
  final bool error;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    final (borderColor, width) = !enabled
        ? (colors.divider, 1.0)
        : error
            ? (colors.error, 1.5)
            : active
                ? (colors.primary, 2.0)
                : digit != ''
                    ? (colors.textPrimary, 2.5)
                    : (colors.border, 1.0);

    return AnimatedContainer(
      duration: WmMotion.of(context),
      curve: WmMotion.curve,
      constraints: const BoxConstraints(minHeight: 56),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: WmRadius.inputAll,
        border: Border.all(color: borderColor, width: width),
      ),
      child: Text(
        digit,
        style: WmTypography.title.copyWith(
          color: enabled ? colors.textPrimary : colors.textSecondary,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}