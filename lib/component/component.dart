import 'package:material_ui/material_ui.dart';

class FoodInput extends StatefulWidget {
  const FoodInput({super.key, required this.onSubmitGuess});
  final void Function(String) onSubmitGuess;
  @override
  State<FoodInput> createState() => _FoodInputState();
}

class _FoodInputState extends State<FoodInput> {
  final TextEditingController _textEditingController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  @override
  void dispose() {
    _textEditingController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              focusNode: _focusNode,
              autofocus: true,
              decoration: InputDecoration(
                hintText: 'search',
                suffixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(35)),
                ),
              ),
              controller: _textEditingController,
            ),
          ),
        ),
      ],
    );
  }
}
