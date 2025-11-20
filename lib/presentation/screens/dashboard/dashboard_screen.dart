import 'package:flutter/material.dart';
import '../posts/posts_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  // Data structure for the grid menu
  final List<Map<String, dynamic>> _menuItems = const [
    {'title': 'Posts', 'icon': Icons.article, 'color': Colors.deepPurple, 'route': PostsScreen()},
    {'title': 'Profile', 'icon': Icons.person, 'color': Colors.teal, 'route': null},
    {'title': 'Settings', 'icon': Icons.settings, 'color': Colors.blueGrey, 'route': null},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Center(child: const Text('Dashboard',
        style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600,),)),
        elevation: 0, 
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              'Hello, BalaVigensh!',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
            Text(
              'What would you like to do today?',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 40),

   
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(), 
              itemCount: _menuItems.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, 
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
                childAspectRatio: 1.2, 
              ),
              itemBuilder: (context, index) {
                final item = _menuItems[index];
                return _buildDashboardCard(
                  context,
                  title: item['title'],
                  icon: item['icon'],
                  color: item['color'],
                  onTap: () {
                    if (item['route'] != null) {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => item['route']));
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${item['title']} Screen is not implemented yet.')),
                      );
                    }
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildDashboardCard(BuildContext context, {required String title, required IconData icon, required Color color, required VoidCallback onTap}) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 30, color: color),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Go to ${title.toLowerCase()}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}