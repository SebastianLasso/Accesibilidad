import 'package:flutter/material.dart';

class AccessibleButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final String text;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? textColor;
  final double fontSize;
  final double? width;

  const AccessibleButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.fontSize = 16,
    this.width,
  });

  @override
  State<AccessibleButton> createState() => _AccessibleButtonState();
}

class _AccessibleButtonState extends State<AccessibleButton> {
  bool _hasFocus = false;
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      button: true,
      enabled: widget.onPressed != null,
      label: widget.text,
      child: Tooltip(
        message: widget.text,
        child: Focus(
          focusNode: _focusNode,
          onFocusChange: (value) {
            setState(() {
              _hasFocus = value;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: widget.width,

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),

              border:
                  _hasFocus
                      ? Border.all(color: const Color(0xFFFF6B00), width: 3)
                      : null,
            ),

            constraints: const BoxConstraints(minHeight: 48),

            child: ElevatedButton(
              onPressed: widget.onPressed,

              style: ElevatedButton.styleFrom(
                backgroundColor:
                    widget.backgroundColor ?? theme.colorScheme.primary,

                foregroundColor:
                    widget.textColor ?? theme.colorScheme.onPrimary,

                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 24,
                ),

                textStyle: TextStyle(
                  fontSize: widget.fontSize,
                  fontWeight: FontWeight.w600,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),

                elevation: 2,
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (widget.icon != null) ...[
                    Icon(widget.icon, size: widget.fontSize + 2),

                    const SizedBox(width: 8),
                  ],

                  Flexible(
                    child: Text(
                      widget.text,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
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
