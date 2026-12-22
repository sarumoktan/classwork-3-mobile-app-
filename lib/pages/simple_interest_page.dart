import 'package:material_ui/material_ui.dart';

import '../utils/my_snackbar.dart';
import '../widgets/card_widget.dart';

/// Calculates Simple Interest using SI = (P * R * T) / 100.
class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final _principalController = TextEditingController();
  final _rateController = TextEditingController();
  final _timeController = TextEditingController();
  double? _interest;

  @override
  void dispose() {
    _principalController.dispose();
    _rateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  void _calculateInterest() {
    final p = double.tryParse(_principalController.text.trim());
    final r = double.tryParse(_rateController.text.trim());
    final t = double.tryParse(_timeController.text.trim());

    if (p == null || r == null || t == null || p <= 0 || r < 0 || t <= 0) {
      showMySnackBar(
        context,
        'Enter valid P, R, and T values',
        color: Colors.red,
      );
      return;
    }

    setState(() {
      _interest = (p * r * t) / 100;
    });
  }

  void _clear() {
    _principalController.clear();
    _rateController.clear();
    _timeController.clear();
    setState(() => _interest = null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple Interest')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _principalController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Principal (P)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _rateController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Rate % (R)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _timeController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Time in years (T)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _calculateInterest,
                child: const Text('Calculate Simple Interest'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: _clear,
                child: const Text('Clear'),
              ),
            ),
            const SizedBox(height: 20),
            if (_interest != null)
              ResultCardWidget(
                label: 'Simple Interest',
                value: _interest!.toStringAsFixed(2),
              ),
          ],
        ),
      ),
    );
  }
}
