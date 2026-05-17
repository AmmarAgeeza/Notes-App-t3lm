import 'package:flutter/material.dart';

class NoteContentField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final int? minHeight;
  final TextStyle? style;

  const NoteContentField({
    super.key,
    required this.controller,
    this.hintText = 'Start typing your note here...',
    this.minHeight,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    final fieldStyle = style ??
        Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: const Color(0xB2464555),
            );

    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: minHeight?.toDouble() ?? 0,
      ),
      child: TextField(
        controller: controller,
        maxLines: null,
        keyboardType: TextInputType.multiline,
        style: fieldStyle,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: const Color(0x4D464555),
              ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );
  }
}
