import 'package:material_ui/material_ui.dart';

import '../widgets/card_widget.dart';

class OutputPage extends StatelessWidget {
  final String title;
  final String label;
  final String result;

  const OutputPage({
    super.key,
    required this.title,
    required this.label,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ResultCardWidget(label: label, value: result),
            const SizedBox(height: 20),
            FilledButton.tonal(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back'),
            ),
          ],
        ),
      ),
    );
  }
}
