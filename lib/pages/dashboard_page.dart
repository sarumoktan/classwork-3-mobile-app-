import 'package:class_work_3/pages/area_of_circle_page.dart';
import 'package:class_work_3/pages/arithmetic_page.dart';
import 'package:class_work_3/pages/simple_interest_page.dart';
import 'package:class_work_3/pages/student_details_page.dart';
import 'package:class_work_3/widgets/dashboard_card_widget.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  static const Color _barColor = Color(0xFF7E9BAE);

  static const List<String> _titles = [
    'Dashboard',
    'Arithmetic',
    'Area of Circle',
    'Simple Interest',
    'Student Details',
  ];

  static const List<Color> _accentColors = [
    Color(0xFF1976D2),
    Colors.blue,
    Colors.teal,
    Colors.orange,
    Colors.purple,
  ];

  void _openTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final activeColor = _accentColors[_selectedIndex];

    final pages = [
      Padding(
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
              onTap: () => _openTab(1),
            ),
            DashboardCardWidget(
              title: 'Area of Circle',
              icon: Icons.circle_outlined,
              iconBgColor: Colors.teal,
              onTap: () => _openTab(2),
            ),
            DashboardCardWidget(
              title: 'Simple Interest',
              icon: Icons.percent,
              iconBgColor: Colors.orange,
              onTap: () => _openTab(3),
            ),
            DashboardCardWidget(
              title: 'Student Details',
              icon: Icons.people,
              iconBgColor: Colors.purple,
              onTap: () => _openTab(4),
            ),
          ],
        ),
      ),
      const ArithmeticPage(),
      const AreaOfCirclePage(),
      const SimpleInterestPage(),
      const StudentDetailsPage(),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        backgroundColor: const Color(0xFF1976D2),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        height: 72,
        backgroundColor: _barColor,
        indicatorColor: activeColor.withValues(alpha: 0.35),
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        selectedIndex: _selectedIndex,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        onDestinationSelected: _openTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined, color: Colors.black87),
            selectedIcon: Icon(Icons.dashboard, color: Colors.white),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined, color: Colors.black87),
            selectedIcon: Icon(Icons.calculate, color: Colors.white),
            label: 'Arithmetic',
          ),
          NavigationDestination(
            icon: Icon(Icons.circle_outlined, color: Colors.black87),
            selectedIcon: Icon(Icons.circle, color: Colors.white),
            label: 'Area',
          ),
          NavigationDestination(
            icon: Icon(Icons.percent, color: Colors.black87),
            selectedIcon: Icon(Icons.percent, color: Colors.white),
            label: 'Interest',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline, color: Colors.black87),
            selectedIcon: Icon(Icons.people, color: Colors.white),
            label: 'Students',
          ),
        ],
      ),
    );
  }
}