import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final _firstNumber = TextEditingController();
  final _secondNumber = TextEditingController();
  String _operation = '+';
  String? _result;

  @override
  void dispose() {
    _firstNumber.dispose();
    _secondNumber.dispose();
    super.dispose();
  }

  void _calculate() {
    final first = double.tryParse(_firstNumber.text);
    final second = double.tryParse(_secondNumber.text);
    if (first == null || second == null || (_operation == '/' && second == 0)) {
      setState(() => _result = 'Enter valid numbers (the divisor cannot be 0).');
      return;
    }

    final value = switch (_operation) {
      '+' => first + second,
      '-' => first - second,
      '×' => first * second,
      '/' => first / second,
      _ => 0,
    };
    setState(() => _result = 'Result: $value');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arithmetic')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _firstNumber,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'First number',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _secondNumber,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Second number',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: _operation,
            decoration: const InputDecoration(
              labelText: 'Operation',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: '+', child: Text('Add (+)')),
              DropdownMenuItem(value: '-', child: Text('Subtract (-)')),
              DropdownMenuItem(value: '×', child: Text('Multiply (×)')),
              DropdownMenuItem(value: '/', child: Text('Divide (÷)')),
            ],
            onChanged: (value) {
              if (value != null) setState(() => _operation = value);
            },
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
