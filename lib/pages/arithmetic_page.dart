import 'package:material_ui/material_ui.dart';
import '../utils/my_snackbar.dart';
import 'output_page.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final _firstController = TextEditingController();
  final _secondController = TextEditingController();

  @override
  void dispose() {
    _firstController.dispose();
    _secondController.dispose();
    super.dispose();
  }

  void _calculate(String operation) {
    final a = double.tryParse(_firstController.text.trim());
    final b = double.tryParse(_secondController.text.trim());

    if (a == null || b == null) {
      showMySnackBar(context, 'Please enter valid numbers', color: Colors.red);
      return;
    }

    double result;
    switch (operation) {
      case 'Add':
        result = a + b;
        break;
      case 'Subtract':
        result = a - b;
        break;
      case 'Multiply':
        result = a * b;
        break;
      case 'Divide':
        if (b == 0) {
          showMySnackBar(context, 'Cannot divide by zero', color: Colors.red);
          return;
        }
        result = a / b;
        break;
      default:
        return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OutputPage(
          title: 'Arithmetic Result',
          label: '$operation ($a, $b)',
          result: result.toStringAsFixed(2),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arithmetic')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _firstController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'First Number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _secondController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Second Number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                FilledButton(
                  onPressed: () => _calculate('Add'),
                  child: const Text('Add'),
                ),
                FilledButton(
                  onPressed: () => _calculate('Subtract'),
                  child: const Text('Subtract'),
                ),
                FilledButton(
                  onPressed: () => _calculate('Multiply'),
                  child: const Text('Multiply'),
                ),
                FilledButton(
                  onPressed: () => _calculate('Divide'),
                  child: const Text('Divide'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}