import 'package:material_ui/material_ui.dart';

// 1. Create a StatelessWidget class (DashboardCardWidget).
class DashboardCardWidget extends StatelessWidget {
  // 2. Add the required fields (title, icon, iconBgColor, onTap) and constructor.
  final String title;
  final IconData icon;
  final Color iconBgColor;
  final VoidCallback onTap;

  const DashboardCardWidget({
    super.key,
    required this.title,
    required this.icon,
    required this.iconBgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Wrap the card in InkWell for tap and ripple support.
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      // Create the card box with Card (shadow + rounded corners).
      child: Card(
        elevation: 3,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        // Add inner Padding.
        child: Padding(
          padding: const EdgeInsets.all(16),
          //Stack items vertically with Column.
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Put a colored Container + Icon inside.
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  size: 36,
                  color: Colors.white,
                ),
              ),
              // Add spacing with SizedBox.
              const SizedBox(height: 12),
              // Add the Text label at the bottom.
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}