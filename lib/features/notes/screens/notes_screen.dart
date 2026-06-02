import 'package:flutter/material.dart';
import '../../../core/themes/app_colors.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Study Materials', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.surface,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildCategoryHeader('HTML & CSS'),
          _buildNoteTile('HTML Cheat Sheet', 'PDF • 2 MB', Icons.picture_as_pdf, Colors.red),
          _buildNoteTile('CSS Flexbox Guide', 'DOCX • 1.5 MB', Icons.description, Colors.blue),
          const SizedBox(height: 16),
          _buildCategoryHeader('JavaScript'),
          _buildNoteTile('JS Interview Questions', 'PDF • 3 MB', Icons.picture_as_pdf, Colors.red),
          _buildNoteTile('DOM Manipulation Notes', 'ZIP • 5 MB', Icons.folder_zip, Colors.orange),
          const SizedBox(height: 16),
          _buildCategoryHeader('Cybersecurity'),
          _buildNoteTile('OWASP Top 10 Basics', 'PDF • 4 MB', Icons.picture_as_pdf, Colors.red),
        ],
      ),
    );
  }

  Widget _buildCategoryHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary),
      ),
    );
  }

  Widget _buildNoteTile(String title, String subtitle, IconData icon, Color color) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: color, size: 36),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: IconButton(
          icon: const Icon(Icons.download, color: AppColors.primary),
          onPressed: () {},
        ),
      ),
    );
  }
}
