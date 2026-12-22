import 'package:material_ui/material_ui.dart';
import '../models/student.dart';

class ListviewPage extends StatelessWidget {
  const ListviewPage({super.key});

  final List<Student> _students = const [
    Student(id: '1', name: 'Aarav Sharma', course: 'BSc.CSIT', age: 20),
    Student(id: '2', name: 'Priya Thapa', course: 'BCA', age: 19),
    Student(id: '3', name: 'Rohan Adhikari', course: 'BIT', age: 21),
    Student(id: '4', name: 'Sita KC', course: 'BIM', age: 20),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('ListView Page'),
        backgroundColor: const Color(0xFF1976D2),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _students.length,
        itemBuilder: (context, index) {
          final student = _students[index];

          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color(0xFF1976D2),
                foregroundColor: Colors.white,
                child: Text(student.name[0]),
              ),
              title: Text(
                student.name,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text('${student.course} • Age ${student.age}'),
              trailing: Text(
                '#${student.id}',
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ),
          );
        },
      ),
    );
  }
}