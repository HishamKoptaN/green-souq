import 'package:material_ui/material_ui.dart';

/// يعرض النص ويبرز المنشنات `@username` بنفس نمط فيسبوك.
class MentionText extends StatelessWidget {
  const MentionText({super.key, required this.text, this.style});

  final String text;
  final TextStyle? style;

  static final RegExp _mention = RegExp(r'@[a-zA-Z0-9_]+');

  @override
  Widget build(BuildContext context) {
    final base = style ?? DefaultTextStyle.of(context).style;
    final spans = <TextSpan>[];
    var last = 0;

    for (final match in _mention.allMatches(text)) {
      if (match.start > last) {
        spans.add(TextSpan(text: text.substring(last, match.start)));
      }
      spans.add(
        TextSpan(
          text: match.group(0),
          style: base.copyWith(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
      last = match.end;
    }

    if (last < text.length) {
      spans.add(TextSpan(text: text.substring(last)));
    }

    if (spans.isEmpty) {
      return Text(text, style: style);
    }

    return Text.rich(TextSpan(style: base, children: spans));
  }
}
