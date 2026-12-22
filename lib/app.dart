import 'package:class_work_3/bottom_pages/dashboard2_page.dart';
import 'package:class_work_3/pages/dashboard_page.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Apps for College',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Switch to Dashboard2Page() if you want the bottom bar on launch.
      home: const DashboardPage(),
    );
  }
}