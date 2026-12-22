import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class CircleAreaPage extends StatefulWidget {
  const CircleAreaPage({super.key});

  @override
  State<CircleAreaPage> createState() => _CircleAreaPageState();
}

class _CircleAreaPageState extends State<CircleAreaPage> {
  final _radius = TextEditingController();
  String? _result;

  @override
  void dispose() {
    _radius.dispose();
    super.dispose();
  }

  void _calculate() {
    final radius = double.tryParse(_radius.text);
    if (radius == null || radius < 0) {
      setState(() => _result = 'Enter a valid radius (0 or greater).');
      return;
    }
    setState(() => _result = 'Area: ${math.pi * radius * radius}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Area of a Circle')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _radius,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Radius',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: _calculate, child: const Text('Calculate')),
          if (_result != null) ...[
            const SizedBox(height: 16),
            Text(_result!, style: Theme.of(context).textTheme.titleMedium),
          ],
        ],
      ),
    );
  }
}
