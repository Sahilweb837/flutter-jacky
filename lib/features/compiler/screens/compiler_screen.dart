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
  String _consoleOutput = 'Console Output...';
  bool _isRunning = false;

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
          _isRunning 
            ? const Padding(padding: EdgeInsets.all(16.0), child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)))
            : IconButton(
                icon: const Icon(Icons.play_arrow, color: AppColors.primary),
                onPressed: () {
                  setState(() {
                    _isRunning = true;
                    _consoleOutput = 'Executing code...';
                  });
                  Future.delayed(const Duration(seconds: 1), () {
                    setState(() {
                      _isRunning = false;
                      _consoleOutput = '> Build finished successfully.\n> ' + _codeController.text.substring(0, _codeController.text.length > 20 ? 20 : _codeController.text.length) + '... compiled.';
                    });
                  });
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
            flex: 2,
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
          // Console Output
          Expanded(
            flex: 1,
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('CONSOLE', style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(
                    _consoleOutput,
                    style: TextStyle(color: _consoleOutput.contains('error') ? Colors.red : Colors.greenAccent, fontFamily: 'monospace'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
