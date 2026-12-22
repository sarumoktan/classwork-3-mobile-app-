import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatefulWidget {
  const new({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final TextEditingController radiusController = TextEditingController();

  String result = '';

  void calculateArea() {
    if (radiusController.text.isEmpty) {
      setState(() {
        result = 'Please enter radius';
      });
    } else {
      double radius = double.parse(radiusController.text);

      double area = 3.14 * radius * radius;

      setState(() {
        result = 'Area of Circle = ${area.toStringAsFixed(2)}';
      });
    }
  }

  @override
  void dispose() {
    radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Area of Circle'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const SizedBox(height: 20),

            TextField(
              controller: radiusController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter radius',
                border: OutlineInputBorder(),
              
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: calculateArea,
                child: const Text('Calculate Area'),
              ),
            ),

            const SizedBox(height: 25),

            Text(
              result,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}