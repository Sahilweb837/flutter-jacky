import 'package:flutter/material.dart';
import '../../../core/themes/app_colors.dart';

class CompilerScreen extends StatefulWidget {
  const CompilerScreen({super.key});

  @override
  State<CompilerScreen> createState() => _CompilerScreenState();
}

class _CompilerScreenState extends State<CompilerScreen> {
  String _selectedLanguage = 'HTML/CSS/JS';
  final _codeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _codeController.text = '<h1>Hello NetCoder</h1>';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Online Compiler', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.surface,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.play_arrow, color: AppColors.primary),
            onPressed: () {
              // TODO: Implement Run Code
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Executing Code...')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: AppColors.surface,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DropdownButton<String>(
                  value: _selectedLanguage,
                  underline: const SizedBox(),
                  items: ['HTML/CSS/JS', 'PHP', 'React', 'Flutter']
                      .map((lang) => DropdownMenuItem(value: lang, child: Text(lang)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _selectedLanguage = val);
                  },
                ),
                Row(
                  children: [
                    IconButton(icon: const Icon(Icons.save_outlined), onPressed: () {}),
                    IconButton(icon: const Icon(Icons.share_outlined), onPressed: () {}),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E), // Dark code editor background
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: _codeController,
                maxLines: null,
                style: const TextStyle(color: Colors.white, fontFamily: 'monospace'),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
