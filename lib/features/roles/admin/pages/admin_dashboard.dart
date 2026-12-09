import 'package:material_ui/material_ui.dart';

import '../../../auth/services/auth_service.dart';
import '../../../auth/login_screen.dart';

class AdminDashboard extends StatelessWidget {
  final String userEmail;
  const AdminDashboard({super.key, required this.userEmail});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'لوحة الأدمن',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await AuthService().logout();
              if (!context.mounted) return;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'مرحباً،',
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
            Text(userEmail, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildCard(context, Icons.people, 'المستخدمين', Colors.blue),
                  _buildCard(
                    context,
                    Icons.inventory,
                    'المنتجات',
                    Colors.orange,
                  ),
                  _buildCard(context, Icons.store, 'الموردين', Colors.green),
                  _buildCard(
                    context,
                    Icons.shopping_cart,
                    'المشتريات',
                    Colors.purple,
                  ),
                  _buildCard(
                    context,
                    Icons.receipt_long,
                    'المبيعات',
                    Colors.teal,
                  ),
                  _buildCard(
                    context,
                    Icons.bar_chart,
                    'التقارير',
                    Colors.redAccent,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(
    BuildContext context,
    IconData icon,
    String title,
    Color color,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
