import 'package:material_ui/material_ui.dart';

class TypedText extends StatelessWidget {
  const TypedText({
    super.key,
    required this.text,
    required this.typedCharacterCount,
    required this.style,
  });

  final String text;
  final int typedCharacterCount;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final characters = text.characters;
    if (typedCharacterCount >= characters.length) {
      return Text(text, style: style);
    }
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: characters.take(typedCharacterCount).string),
          TextSpan(
            text: characters.skip(typedCharacterCount).string,
            style: const TextStyle(color: Colors.transparent),
          ),
        ],
      ),
      style: style,
    );
  }
}
