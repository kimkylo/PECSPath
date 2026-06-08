import 'package:flutter/material.dart';
import '../widgets/info_card.dart';
import '../widgets/section_title.dart';
import '../widgets/language_toggle_button.dart';
import '../utils/app_text.dart';

class PecsKanbanPage extends StatelessWidget {
  const PecsKanbanPage({super.key});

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

  Widget buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.dashboard_customize_rounded,
            color: Colors.white,
            size: 42,
          ),
          const SizedBox(height: 14),
          const Text(
            'PECS & Kanban',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            AppText.t(
              'Pelajari bagaimana komunikasi visual dan susunan tugasan membantu pengguna dalam PECSPath.',
              'Learn how visual communication and task sequencing work together in PECSPath.',
            ),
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

  Widget buildImageCard({
    required String imagePath,
    required String label,
    required IconData icon,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: const Color(0xFFE3F0FF),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              imagePath,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF4FF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  color: const Color(0xFF0A5ED7),
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF002B6B),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildConceptBadge({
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

  Widget buildConnectionCard() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 4, bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7E8),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFFFE0A6),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.link_rounded,
            color: Color(0xFFFF9F1C),
            size: 32,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              AppText.t(
                'PECS membantu pengguna memahami dan berkomunikasi melalui gambar, manakala Kanban membantu pengguna mengikuti susunan tugasan dari mula hingga selesai.',
                'PECS helps users understand and communicate through pictures, while Kanban helps users follow the task order from start to finish.',
              ),
              style: const TextStyle(
                fontSize: 15,
                height: 1.45,
                color: Color(0xFF5A3B00),
                fontWeight: FontWeight.w700,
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
          appBar: AppBar(
            title: const Text('PECS & Kanban'),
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
                buildHeader(),

                const SizedBox(height: 18),

                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    buildConceptBadge(
                      icon: Icons.image_rounded,
                      text: AppText.t('Sokongan Visual', 'Visual Support'),
                    ),
                    buildConceptBadge(
                      icon: Icons.volume_up_rounded,
                      text: AppText.t('Sokongan Audio', 'Audio Support'),
                    ),
                    buildConceptBadge(
                      icon: Icons.checklist_rounded,
                      text: AppText.t('Aliran Tugasan', 'Task Flow'),
                    ),
                  ],
                ),

                SectionTitle(AppText.t('Apa Itu PECS?', 'What is PECS?')),

                buildImageCard(
                  imagePath: 'assets/images/pecs_icons.jpg',
                  label: AppText.t(
                    'Sokongan gambar untuk membantu komunikasi',
                    'Picture-based support for communication',
                  ),
                  icon: Icons.image_rounded,
                ),

                const SizedBox(height: 16),

                InfoCard(
                  icon: Icons.image_rounded,
                  title: AppText.t('Maksud PECS', 'Meaning of PECS'),
                  content: AppText.t(
                    'PECS ialah singkatan kepada Picture Exchange Communication System. Dalam Bahasa Melayu, ia boleh difahami sebagai Sistem Komunikasi Pertukaran Gambar.',
                    'PECS stands for Picture Exchange Communication System. It is a communication approach that uses pictures to help users express needs, wants, and messages.',
                  ),
                ),

                InfoCard(
                  icon: Icons.record_voice_over_rounded,
                  title: AppText.t('Konsep PECS', 'PECS Concept'),
                  content: AppText.t(
                    'PECS menggunakan gambar sebagai medium utama untuk membantu individu yang mempunyai kesukaran bercakap menyampaikan keperluan, kehendak, dan perasaan mereka.',
                    'PECS uses pictures as the main medium to help individuals with speech or communication difficulties express their needs, wants, and feelings.',
                  ),
                ),

                InfoCard(
                  icon: Icons.phone_android_rounded,
                  title: AppText.t('Dalam PECSPath', 'In PECSPath'),
                  content: AppText.t(
                    'Pengguna boleh menekan gambar dalam aplikasi. Aplikasi akan memaparkan ayat atau mengeluarkan audio untuk membantu komunikasi semasa mencuci kereta.',
                    'Users can tap pictures in the app. The app can display simple sentences or play audio to support communication during car washing.',
                  ),
                ),

                SectionTitle(AppText.t('Apa Itu Kanban?', 'What is Kanban?')),

                buildImageCard(
                  imagePath: 'assets/images/kanban_board.jpg',
                  label: AppText.t(
                    'Papan tugasan visual untuk susunan kerja cuci kereta',
                    'Visual task board for car wash sequencing',
                  ),
                  icon: Icons.view_kanban_rounded,
                ),

                const SizedBox(height: 16),

                InfoCard(
                  icon: Icons.view_kanban_rounded,
                  title: AppText.t('Maksud Kanban', 'Meaning of Kanban'),
                  content: AppText.t(
                    'Kanban ialah kaedah pengurusan kerja secara visual menggunakan papan dan kad. Ia membantu pengguna melihat status kerja dengan lebih jelas.',
                    'Kanban is a visual work management method that uses boards and cards. It helps users clearly see the status of each task.',
                  ),
                ),

                InfoCard(
                  icon: Icons.checklist_rounded,
                  title: AppText.t('Konsep Asas Kanban', 'Basic Kanban Concept'),
                  content: AppText.t(
                    'Kanban biasanya dibahagikan kepada tiga bahagian iaitu To Do, Doing, dan Done. Tugasan bergerak dari kiri ke kanan sehingga selesai.',
                    'Kanban is usually divided into three sections: To Do, Doing, and Done. Tasks move from left to right until they are completed.',
                  ),
                ),

                InfoCard(
                  icon: Icons.directions_car_rounded,
                  title: AppText.t('Dalam PECSPath', 'In PECSPath'),
                  content: AppText.t(
                    'Kanban membantu pengguna mengikuti urutan tugasan cuci kereta seperti siram, letak sabun, gosok, bilas, dan lap kering.',
                    'Kanban helps users follow the car wash task sequence, such as rinsing, applying soap, scrubbing, rinsing again, and drying.',
                  ),
                ),

                SectionTitle(
                  AppText.t(
                    'Gabungan PECS dan Kanban',
                    'Combination of PECS and Kanban',
                  ),
                ),

                buildConnectionCard(),

                InfoCard(
                  icon: Icons.auto_awesome_rounded,
                  title: AppText.t('Kenapa Digabungkan?', 'Why Combine Them?'),
                  content: AppText.t(
                    'PECS membantu komunikasi, manakala Kanban membantu menyusun kerja. Gabungan ini menjadikan pembelajaran lebih jelas, visual, dan mudah diikuti.',
                    'PECS supports communication, while Kanban organizes tasks. This combination makes learning clearer, more visual, and easier to follow.',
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