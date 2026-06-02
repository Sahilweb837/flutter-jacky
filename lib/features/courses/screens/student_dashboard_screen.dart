import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../core/themes/app_colors.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/course_card.dart';
import 'video_player_screen.dart';
import 'quiz_screen.dart';
import '../../chat_ai/screens/chat_screen.dart';
import '../../certificates/screens/certificates_screen.dart';

class StudentDashboardScreen extends StatelessWidget {
  const StudentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAppBar(),
                const SizedBox(height: 24),
                _buildSearchBar(),
                const SizedBox(height: 24),
                _buildHeroBanner(),
                const SizedBox(height: 24),
                _buildQuickActions(context),
                const SizedBox(height: 32),
                SectionHeader(title: 'Categories', onSeeAll: () {}),
                const SizedBox(height: 16),
                _buildCategories(),
                const SizedBox(height: 32),
                SectionHeader(title: 'Popular Courses', onSeeAll: () {}),
                const SizedBox(height: 16),
                _buildPopularCourses(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hi, Rahul 👋',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Let\'s learn something new today!',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
          ),
          child: const Icon(Icons.notifications_outlined, color: AppColors.textPrimary),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const TextField(
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: 'Search for courses, notes...',
          hintStyle: TextStyle(color: AppColors.textSecondary),
          icon: Icon(Icons.search, color: AppColors.textSecondary),
        ),
      ),
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Daily Challenge',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Master Flutter\nUI Design',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.primary,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Start Now', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildActionItem(Icons.video_camera_front, 'Live Class', Colors.purple, () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const VideoPlayerScreen()));
        }),
        _buildActionItem(Icons.smart_toy, 'AI Tutor', Colors.teal, () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatScreen()));
        }),
        _buildActionItem(Icons.quiz, 'Quizzes', Colors.orange, () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizScreen()));
        }),
        _buildActionItem(Icons.workspace_premium, 'Certificate', Colors.blue, () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const CertificatesScreen()));
        }),
      ],
    );
  }

  Widget _buildActionItem(IconData icon, String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    final categories = ['Web Dev', 'App Dev', 'UI/UX', 'Cybersecurity', 'Graphic Design'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: categories.map((cat) {
          return Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: cat == 'Web Dev' ? AppColors.primary : AppColors.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: cat == 'Web Dev' ? AppColors.primary : Colors.grey.withValues(alpha: 0.2),
              ),
            ),
            child: Text(
              cat,
              style: TextStyle(
                color: cat == 'Web Dev' ? Colors.white : AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPopularCourses() {
    return const SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          CourseCard(
            title: 'Complete HTML/CSS Bootcamp',
            category: 'Web Development',
            progress: '12 / 40 Lessons',
            icon: FontAwesomeIcons.html5,
            color: Colors.orange,
          ),
          CourseCard(
            title: 'Flutter for Beginners',
            category: 'App Development',
            progress: '5 / 25 Lessons',
            icon: FontAwesomeIcons.mobileScreenButton,
            color: Colors.blue,
          ),
          CourseCard(
            title: 'React.js Masterclass',
            category: 'Web Development',
            progress: '0 / 50 Lessons',
            icon: FontAwesomeIcons.react,
            color: Colors.cyan,
          ),
        ],
      ),
    );
  }
}
