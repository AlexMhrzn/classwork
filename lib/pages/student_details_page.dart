import 'package:material_ui/material_ui.dart';

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({super.key});

  @override
  State<StudentDetailsPage> createState() => _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  final List<_Student> _students = [
    const _Student(name: 'Alex', rollNumber: '101'),
    const _Student(name: 'Rix', rollNumber: '102'),
    const _Student(name: 'Jay', rollNumber: '103'),
    const _Student(name: 'Nelish', rollNumber: '104'),
    const _Student(name: 'Surja', rollNumber: '105'),
  ];

  Future<void> _confirmDelete(_Student student) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete student?'),
        content: Text('Remove ${student.name} from the student list?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (shouldDelete == true && mounted) {
      setState(() => _students.remove(student));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Details')),
      body: _students.isEmpty
          ? const Center(child: Text('No students to show.'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _students.length,
              itemBuilder: (context, index) {
                final student = _students[index];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text(student.rollNumber)),
                    title: Text(student.name),
                    subtitle: Text('Roll number: ${student.rollNumber}'),
                    trailing: TextButton(
                      onPressed: () => _confirmDelete(student),
                      child: const Text('Delete'),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class _Student {
  const _Student({required this.name, required this.rollNumber});

  final String name;
  final String rollNumber;
}
