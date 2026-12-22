import 'package:material_ui/material_ui.dart';

import 'pages/arithmetic_page.dart';
import 'pages/circle_area_page.dart';
import 'pages/simple_interest_page.dart';
import 'pages/student_details_page.dart';

class ClassworkApp extends StatefulWidget {
  const ClassworkApp({super.key});

  @override
  State<ClassworkApp> createState() => _ClassworkAppState();
}

class _ClassworkAppState extends State<ClassworkApp> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Classwork 3',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: Scaffold(
        body: IndexedStack(
          index: _selectedIndex,
          children: [
            const ArithmeticPage(),
            const CircleAreaPage(),
            const SimpleInterestPage(),
            const StudentDetailsPage(),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _selectDestination,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.calculate_outlined),
              selectedIcon: Icon(Icons.calculate),
              label: 'Math',
            ),
            NavigationDestination(
              icon: Icon(Icons.circle_outlined),
              selectedIcon: Icon(Icons.circle),
              label: 'Area',
            ),
            NavigationDestination(
              icon: Icon(Icons.percent_outlined),
              selectedIcon: Icon(Icons.percent),
              label: 'Interest',
            ),
            NavigationDestination(
              icon: Icon(Icons.school_outlined),
              selectedIcon: Icon(Icons.school),
              label: 'Students',
            ),
          ],
        ),
      ),
    );
  }

  void _selectDestination(int index) {
    setState(() => _selectedIndex = index);
  }
}
