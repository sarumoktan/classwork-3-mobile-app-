import 'package:material_ui/material_ui.dart';

class GridviewPage extends StatelessWidget {
  final List<Widget> children;
  final int crossAxisCount;

  const GridviewPage({
    super.key,
    required this.children,
    this.crossAxisCount = 2,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: crossAxisCount,
      crossAxisSpacing: 14,
      mainAxisSpacing: 14,
      children: children,
    );
  }
}