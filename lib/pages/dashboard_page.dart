import 'package:material_ui/material_ui.dart';
import 'package:class_work_3/widgets/dashboard_card_widget.dart';
import 'arithmetic_page.dart';
import 'area_of_circle_page.dart';
import 'simple_interest_page.dart';
import 'student_details_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: const Color(0xFF1976D2),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          children: [
            DashboardCardWidget(
              title: 'Arithmetic',
              icon: Icons.calculate,
              iconBgColor: Colors.blue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ArithmeticPage(),
                  ),
                );
              },
            ),
            DashboardCardWidget(
              title: 'Area of Circle',
              icon: Icons.circle_outlined,
              iconBgColor: Colors.teal,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AreaOfCirclePage(),
                  ),
                );
              },
            ),
            DashboardCardWidget(
              title: 'Simple Interest',
              icon: Icons.percent,
              iconBgColor: Colors.orange,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SimpleInterestPage(),
                  ),
                );
              },
            ),
            DashboardCardWidget(
              title: 'Student Details',
              icon: Icons.people,
              iconBgColor: Colors.purple,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const StudentDetailsPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}