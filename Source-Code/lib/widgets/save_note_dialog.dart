import 'package:material_ui/material_ui.dart';

Future<String?> showSaveNoteDialog(
  BuildContext context, {
  required String title,
  required String initialNote,
}) async {
  final controller = TextEditingController(text: initialNote);
  final result = await showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text('Study note — $title'),
      content: TextField(
        controller: controller,
        maxLines: 4,
        minLines: 2,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        decoration: const InputDecoration(
          hintText: 'Record observations, pigment pairings, or reflections...',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, controller.text),
          child: const Text('Save note'),
        ),
      ],
    ),
  );
  controller.dispose();
  return result;
}
