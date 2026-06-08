import 'package:flutter/material.dart';
import '../widgets/info_card.dart';
import '../widgets/section_title.dart';
import '../widgets/language_toggle_button.dart';
import '../utils/app_text.dart';

class AboutAppPage extends StatelessWidget {
  const AboutAppPage({super.key});

  Widget buildHeaderCard() {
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
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 170,
            height: 170,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(32),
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

          const SizedBox(height: 8),
          Text(
            AppText.t(
              'Aplikasi pembelajaran mudah alih untuk komunikasi berfungsi dan susunan tugasan',
              'A mobile learning app for functional communication and structured task sequencing',
            ),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              height: 1.45,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildFeatureBadge({
    required IconData icon,
    required String text,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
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
            text,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: Color(0xFF002B6B),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildLanguageButton() {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Container(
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
          appBar: AppBar(
            title: Text(AppText.t('Tentang Aplikasi', 'About App')),
            backgroundColor: const Color(0xFF0A5ED7),
            foregroundColor: Colors.white,
            elevation: 0,
            actions: [
              buildLanguageButton(),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildHeaderCard(),

                const SizedBox(height: 22),

                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    buildFeatureBadge(
                      icon: Icons.image_rounded,
                      text: AppText.t('Sokongan PECS', 'PECS Support'),
                    ),
                    buildFeatureBadge(
                      icon: Icons.view_kanban_rounded,
                      text: AppText.t('Aliran Kanban', 'Kanban Flow'),
                    ),
                    buildFeatureBadge(
                      icon: Icons.volume_up_rounded,
                      text: AppText.t('Panduan Audio', 'Audio Guide'),
                    ),
                  ],
                ),

                SectionTitle(
                  AppText.t('Tujuan Aplikasi', 'Purpose of the App'),
                ),

                InfoCard(
                  icon: Icons.info_rounded,
                  title: AppText.t(
                    'Apa itu PECSPath?',
                    'What is PECSPath?',
                  ),
                  content: AppText.t(
                    'PECSPath ialah aplikasi latihan yang membantu pengguna belajar melalui gambar, arahan ringkas, audio, dan susunan tugasan yang jelas.',
                    'PECSPath is a training app that helps users learn through pictures, simple instructions, audio, and clear task sequencing.',
                  ),
                ),

                InfoCard(
                  icon: Icons.accessibility_new_rounded,
                  title: AppText.t(
                    'Untuk siapa aplikasi ini?',
                    'Who is this app for?',
                  ),
                  content: AppText.t(
                    'Aplikasi ini sesuai untuk individu yang mempunyai kesukaran komunikasi, pengguna yang memerlukan sokongan visual, serta pelajar yang sedang belajar melakukan tugasan kerja secara langkah demi langkah.',
                    'This app is suitable for individuals with communication difficulties, users who need visual support, and learners who are learning to complete work tasks step by step.',
                  ),
                ),

                SectionTitle(
                  AppText.t('Sokongan Pembelajaran Utama', 'Main Learning Support'),
                ),

                InfoCard(
                  icon: Icons.image_search_rounded,
                  title: AppText.t(
                    'Komunikasi Berfungsi',
                    'Functional Communication',
                  ),
                  content: AppText.t(
                    'Melalui PECS, pengguna boleh memahami dan menyampaikan arahan menggunakan gambar. Ini membantu komunikasi menjadi lebih mudah, jelas, dan praktikal semasa melakukan aktiviti.',
                    'Through PECS, users can understand and communicate instructions using pictures. This makes communication easier, clearer, and more practical during activities.',
                  ),
                ),

                InfoCard(
                  icon: Icons.checklist_rounded,
                  title: AppText.t(
                    'Susunan Tugasan',
                    'Task Sequencing',
                  ),
                  content: AppText.t(
                    'Melalui Kanban, tugasan disusun kepada To Do, Doing, dan Done. Ini membantu pengguna melihat kerja yang belum dibuat, sedang dibuat, dan telah selesai.',
                    'Through Kanban, tasks are organized into To Do, Doing, and Done. This helps users see which tasks have not started, are in progress, and are completed.',
                  ),
                ),

                InfoCard(
                  icon: Icons.directions_car_rounded,
                  title: AppText.t(
                    'Latihan Tugasan Sebenar',
                    'Real Task Practice',
                  ),
                  content: AppText.t(
                    'PECSPath bukan sekadar memberi maklumat, tetapi membantu pengguna mengikuti urutan kerja sebenar.',
                    'PECSPath does not only provide information. It helps users follow real task steps.',
                  ),
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        );
      },
    );
  }
}