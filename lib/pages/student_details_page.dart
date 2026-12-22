import 'package:material_ui/material_ui.dart';
import '../models/student.dart';
import '../utils/my_snackbar.dart';
import '../widgets/delete_alert_dialog.dart';

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({super.key});

  @override
  State<StudentDetailsPage> createState() => _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  final List<Student> _students = [
    const Student(id: '1', name: 'Aarav Sharma', course: 'BSc.CSIT', age: 20),
    const Student(id: '2', name: 'Priya Thapa', course: 'BCA', age: 19),
    const Student(id: '3', name: 'Rohan Adhikari', course: 'BIT', age: 21),
  ];

  final _nameController = TextEditingController();
  final _courseController = TextEditingController();
  final _ageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _courseController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _addStudent() {
    final name = _nameController.text.trim();
    final course = _courseController.text.trim();
    final age = int.tryParse(_ageController.text.trim());

    if (name.isEmpty || course.isEmpty || age == null || age <= 0) {
      showMySnackBar(context, 'Enter valid student details', color: Colors.red);
      return;
    }

    setState(() {
      _students.add(
        Student(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: name,
          course: course,
          age: age,
        ),
      );
    });

    _nameController.clear();
    _courseController.clear();
    _ageController.clear();
    showMySnackBar(context, 'Student added');
  }

  Future<void> _deleteStudent(int index) async {
    final student = _students[index];
    final confirmed = await showDeleteAlertDialog(
      context,
      studentName: student.name,
    );

    if (!confirmed || !mounted) return;

    setState(() {
      _students.removeAt(index);
    });
    showMySnackBar(context, '${student.name} deleted');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Details')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Student Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _courseController,
                    decoration: const InputDecoration(
                      labelText: 'Course',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _ageController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Age',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _addStudent,
                icon: const Icon(Icons.add),
                label: const Text('Add Student'),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _students.isEmpty
                  ? const Center(child: Text('No students available'))
                  : ListView.builder(
                      itemCount: _students.length,
                      itemBuilder: (context, index) {
                        final s = _students[index];
                        return Card(
                          child: ListTile(
                            leading: CircleAvatar(child: Text(s.name[0])),
                            title: Text(s.name),
                            subtitle: Text('${s.course} • Age ${s.age}'),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _deleteStudent(index),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}