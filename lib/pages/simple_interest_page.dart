import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final _principal = TextEditingController();
  final _rate = TextEditingController();
  final _time = TextEditingController();
  String? _result;

  @override
  void dispose() {
    _principal.dispose();
    _rate.dispose();
    _time.dispose();
    super.dispose();
  }

  void _calculate() {
    final principal = double.tryParse(_principal.text);
    final rate = double.tryParse(_rate.text);
    final time = double.tryParse(_time.text);
    if (principal == null ||
        rate == null ||
        time == null ||
        principal < 0 ||
        rate < 0 ||
        time < 0) {
      setState(() => _result = 'Enter valid values (0 or greater).');
      return;
    }

    final interest = principal * rate * time / 100;
    setState(() {
      _result =
          'Simple interest: $interest\nTotal amount: ${principal + interest}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple Interest')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _numberField(_principal, 'Principal amount'),
          const SizedBox(height: 16),
          _numberField(_rate, 'Annual rate (%)'),
          const SizedBox(height: 16),
          _numberField(_time, 'Time (years)'),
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

  Widget _numberField(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
