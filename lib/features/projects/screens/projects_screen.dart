import 'package:flutter/material.dart';
import '../../../core/themes/app_colors.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Beginner Projects', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.surface,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildProjectCategory('HTML/CSS', [
            _buildProjectTile('Portfolio Website', 'Beginner', Icons.web),
            _buildProjectTile('Landing Page', 'Beginner', Icons.pages),
          ]),
          const SizedBox(height: 16),
          _buildProjectCategory('JavaScript', [
            _buildProjectTile('Calculator', 'Intermediate', Icons.calculate),
            _buildProjectTile('Todo App', 'Beginner', Icons.checklist),
          ]),
          const SizedBox(height: 16),
          _buildProjectCategory('Flutter', [
            _buildProjectTile('Chat App', 'Advanced', Icons.chat),
            _buildProjectTile('Ecommerce App', 'Advanced', Icons.shopping_cart),
          ]),
        ],
      ),
    );
  }

  Widget _buildProjectCategory(String title, List<Widget> projects) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary),
        ),
        const SizedBox(height: 12),
        ...projects,
      ],
    );
  }

  Widget _buildProjectTile(String title, String difficulty, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 0,
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppColors.primary),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(difficulty),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.textSecondary),
        onTap: () {},
      ),
    );
  }
}
