\
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const NutriWalkApp());
}

class NutriWalkApp extends StatelessWidget {
  const NutriWalkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NutriWalk AI',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int caloriesIn = 0;
  int steps = 0;
  double weightKg = 0;

  @override
  Widget build(BuildContext context) {
    final today = DateFormat('EEE, d MMM yyyy').format(DateTime.now());
    return Scaffold(
      appBar: AppBar(
        title: const Text('NutriWalk AI'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(today, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            _statTile('Calories in (today)', caloriesIn.toString()),
            _statTile('Steps (today)', steps.toString()),
            _statTile('Weight (kg)', weightKg == 0 ? 'Not set' : weightKg.toStringAsFixed(1)),
            const SizedBox(height: 16),
            const Text(
              'This is a clean MVP scaffold so Codemagic builds reliably.\n'
              'Next: plug in Health Connect, meal upload backend, weekly engine, and nudges.',
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: () => setState(() => caloriesIn += 250),
                    child: const Text('Add 250 kcal'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => setState(() => steps += 500),
                    child: const Text('Add 500 steps'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _statTile(String label, String value) {
    return Card(
      child: ListTile(
        title: Text(label),
        trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ),
    );
  }
}
