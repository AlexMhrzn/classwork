import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key, required this.onDestinationSelected});

  final ValueChanged<int> onDestinationSelected;

  static const _pages = [
    _DashboardItem(
      destinationIndex: 1,
      title: 'Arithmetic',
      subtitle: 'Add, subtract, multiply, and divide',
      icon: Icons.calculate,
    ),
    _DashboardItem(
      destinationIndex: 2,
      title: 'Area of a Circle',
      subtitle: 'Calculate area from the radius',
      icon: Icons.circle_outlined,
    ),
    _DashboardItem(
      destinationIndex: 3,
      title: 'Simple Interest',
      subtitle: 'Calculate interest and total amount',
      icon: Icons.percent,
    ),
    _DashboardItem(
      destinationIndex: 4,
      title: 'Student Details',
      subtitle: 'View and remove students',
      icon: Icons.school,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Classwork 3'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Dashboard', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          const Text('Choose a page to get started.'),
          const SizedBox(height: 16),
          for (final item in _pages)
            Card(
              child: ListTile(
                leading: CircleAvatar(child: Icon(item.icon)),
                title: Text(item.title),
                subtitle: Text(item.subtitle),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => onDestinationSelected(item.destinationIndex),
              ),
            ),
        ],
      ),
    );
  }
}

class _DashboardItem {
  const _DashboardItem({
    required this.destinationIndex,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final int destinationIndex;
  final String title;
  final String subtitle;
  final IconData icon;
}
