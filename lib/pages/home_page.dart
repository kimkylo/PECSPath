import 'package:flutter/material.dart';
import '../widgets/app_button.dart';
import '../widgets/language_toggle_button.dart';
import '../utils/app_text.dart';
import 'about_app_page.dart';
import 'pecs_kanban_page.dart';
import 'learning_content_page.dart';
import 'practical_path_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void goTo(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  Widget buildLanguageButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF0A5ED7),
            Color(0xFF00A3FF),
          ],
        ),
      ),
      child: const LanguageToggleButton(),
    );
  }

  Widget buildFeatureChip({
    required IconData icon,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF4FF),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: const Color(0xFFD7EAFF),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 18,
            color: const Color(0xFF0A5ED7),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Color(0xFF002B6B),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildHeroCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF0A5ED7),
            Color(0xFF00A3FF),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0A5ED7).withOpacity(0.22),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => goTo(context, const AboutAppPage()),
            child: Container(
              width: 190,
              height: 190,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(34),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.10),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Image.asset(
                'assets/images/PECSPath_logo.jpg',
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            AppText.t(
              'Tekan logo untuk lihat maklumat aplikasi',
              'Tap the logo to view app information',
            ),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              buildHeroBadge('PECS'),
              buildHeroBadge('Kanban'),
              buildHeroBadge(
                AppText.t('Tugasan Cuci Kereta', 'Car Wash Task'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildHeroBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget buildMiniInfoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFE3F0FF),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(
            Icons.lightbulb_rounded,
            color: Color(0xFFFFB347),
            size: 30,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              AppText.t(
                'Belajar setiap tugasan cuci kereta langkah demi langkah menggunakan sokongan visual, arahan jelas, dan rekod kemajuan.',
                'Learn each car wash task step by step using visual support, clear instruction and progress tracking.',
              ),
              style: const TextStyle(
                fontSize: 14,
                height: 1.4,
                color: Color(0xFF3A3A3A),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppLang>(
      valueListenable: AppText.language,
      builder: (context, lang, child) {
        return Scaffold(
          backgroundColor: const Color(0xFFF5F9FF),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppText.t('Selamat datang ke', 'Welcome to'),
                        style: const TextStyle(
                          fontSize: 18,
                          color: Color(0xFF5B6F8C),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      buildLanguageButton(),
                    ],
                  ),

                  const SizedBox(height: 4),

                  const Text(
                    'PECSPath',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF002B6B),
                      letterSpacing: 0.2,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    AppText.t(
                      'Aplikasi pembelajaran berasaskan mudah alih untuk komunikasi fungsi dan susunan tugasan',
                      'A Mobile-Based learning app for functional communication and task sequencing',
                    ),
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.45,
                      color: Color(0xFF455A75),
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 18),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      buildFeatureChip(
                        icon: Icons.image_rounded,
                        label: AppText.t('Sokongan Visual', 'Visual Support'),
                      ),
                      buildFeatureChip(
                        icon: Icons.view_kanban_rounded,
                        label: AppText.t('Aliran Kanban', 'Kanban Flow'),
                      ),
                      buildFeatureChip(
                        icon: Icons.volume_up_rounded,
                        label: AppText.t('Panduan Audio', 'Audio Guide'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  buildHeroCard(context),

                  const SizedBox(height: 26),

                  Text(
                    AppText.t('Menu Pantas', 'Quick Menu'),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF002B6B),
                    ),
                  ),

                  const SizedBox(height: 14),

                  AppButton(
                    text: 'PECS & Kanban',
                    icon: Icons.image_rounded,
                    onTap: () => goTo(context, const PecsKanbanPage()),
                  ),

                  const SizedBox(height: 14),

                  AppButton(
                    text: AppText.t(
                      'Kandungan Pembelajaran',
                      'Learning Content',
                    ),
                    icon: Icons.menu_book_rounded,
                    onTap: () => goTo(context, const LearningContentPage()),
                  ),

                  const SizedBox(height: 14),

                  AppButton(
                    text: AppText.t(
                      'Laluan Praktikal',
                      'Practical Path',
                    ),
                    icon: Icons.directions_car_rounded,
                    onTap: () => goTo(context, const PracticalPathPage()),
                  ),

                  const SizedBox(height: 20),

                  buildMiniInfoCard(),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}