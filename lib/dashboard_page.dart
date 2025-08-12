import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  // Re-using the primary purple color for consistency
  static const Color primaryPurple = Color(0xFF6A1B9A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // A very light grey background
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Header Text ---
              const Text(
                'Welcome to Plate Jotter',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Select an option to get started.',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 30),

              // --- Dashboard Grid ---
              // Using Expanded and SingleChildScrollView to make the grid scrollable
              // if it overflows on smaller screens.
              Expanded(
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: 16.0, // Horizontal space between items
                    runSpacing: 16.0, // Vertical space between items
                    children: const [
                      _DashboardItem(
                        icon: Icons.camera_alt_outlined,
                        title: 'Take Inventory',
                        subtitle:
                            'Scan license plates and record vehicle locations.',
                      ),
                      _DashboardItem(
                        icon: Icons.build_outlined,
                        title: 'Build Inventory Map',
                        subtitle:
                            'Scan license plates and record vehicle locations.',
                      ),
                      _DashboardItem(
                        icon: Icons.map_outlined,
                        title: 'Locate Vehicle',
                        subtitle:
                            'Find specific vehicle by its license plate number.',
                      ),
                      _DashboardItem(
                        icon: Icons.article_outlined,
                        title: 'Reports',
                        subtitle: 'View analytics, KPIs, and historical data.',
                      ),
                      _DashboardItem(
                        icon: Icons.sync_outlined,
                        title: 'Sync Inventory',
                        subtitle:
                            'Manually sync data from all connected devices.',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      // --- Bottom Navigation Bar ---
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: 'Scan'),
          BottomNavigationBarItem(icon: Icon(Icons.logout), label: 'Logout'),
        ],
        currentIndex: 0, // Sets the 'Home' tab as currently selected
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        backgroundColor: primaryPurple,
        type: BottomNavigationBarType
            .fixed, // Ensures background color is applied
        onTap: (index) {
          // TODO: Handle bottom navigation tap
          print('Tapped item $index');
        },
      ),
    );
  }
}

// --- Reusable Widget for the Dashboard Items ---
// This avoids repeating a lot of code for each button.
class _DashboardItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _DashboardItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    // Using LayoutBuilder to make the cards responsive.
    return LayoutBuilder(
      builder: (context, constraints) {
        // This logic creates a two-column layout.
        final itemWidth = (constraints.maxWidth - 16.0) / 2;
        return SizedBox(
          width: itemWidth,
          child: Card(
            elevation: 2.0,
            color: Colors.grey[200],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(icon, size: 40, color: DashboardPage.primaryPurple),
                  const SizedBox(height: 12),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
