import 'package:flutter/material.dart';
import '../utils/app_text.dart';
import '../widgets/language_toggle_button.dart';
import 'module_detail_page.dart';

class LearningContentPage extends StatelessWidget {
  const LearningContentPage({super.key});

  List<Map<String, dynamic>> getModules() {
    return [
      {
        'icon': Icons.school_rounded,
        'title': AppText.t('Modul 1: Pengenalan', 'Module 1: Introduction'),
        'short': AppText.t(
          'Asas aktiviti cuci kereta, dan peralatan.',
          'Basic car wash activity, and equipment.',
        ),
        'image': 'assets/images/module1_intro.png',
        'content': AppText.t(
          'Modul ini bertujuan untuk memberikan asas pengetahuan awal kepada pengguna sebelum melakukan aktiviti mencuci kereta.\n\n'
              'Pengguna akan belajar maksud mencuci kereta, tujuan mencuci kereta, peralatan asas seperti sabun, span, air, dan baldi.\n\n'
              'Modul ini menggunakan gambar, audio, video pendek, dan butang ulang semula untuk membantu pengguna memahami pembelajaran dengan lebih mudah.\n\n'
              'Hasilnya, pengguna dapat mengenali peralatan asas, memahami fungsi alat, dan bersedia ke modul seterusnya.',
          'This module gives users basic knowledge before carrying out car wash activities.\n\n'
              'Users will learn the meaning of car washing, the purpose of washing a car, basic equipment such as soap, sponge, water, and bucket.\n\n'
              'This module uses pictures, audio, short videos, and replay buttons to help users understand the learning content more easily.\n\n'
              'As a result, users can recognize basic equipment, understand the function of each tool, and get ready for the next module.',
        ),
      },
      {
        'icon': Icons.record_voice_over_rounded,
        'title': AppText.t(
          'Modul 2: Mengikuti Arahan',
          'Module 2: Following Instructions',
        ),
        'short': AppText.t(
          'Latihan memahami arahan menggunakan PECS.',
          'Practice understanding instructions using PECS.',
        ),
        'image': 'assets/images/module2_instructions.png',
        'content': AppText.t(
          'Modul ini melatih pengguna memahami dan mengikuti arahan mudah semasa mencuci kereta melalui gambar dan ayat ringkas.\n\n'
              'Contoh arahan ialah Siram kereta, Letak sabun, Gosok kereta, Bilas kereta, dan Lap kering.\n\n'
              'Aplikasi akan memaparkan satu arahan pada satu masa bersama ikon besar, ayat ringkas, dan butang audio.\n\n'
              'Pengguna akan melihat ikon sambil mendengar arahan suara, melakukan tindakan sebenar, kemudian menekan butang Selesai.\n\n'
              'Hasilnya, pengguna dapat memahami arahan visual, mengikuti langkah kerja, dan menjadi lebih fokus serta berdikari.',
          'This module trains users to understand and follow simple instructions during car washing through pictures and short sentences.\n\n'
              'Examples of instructions include Rinse the car, Apply soap, Scrub the car, Rinse the car again, and Dry the car.\n\n'
              'The app will display one instruction at a time with a large icon, simple sentence, and audio button.\n\n'
              'The user will look at the icons while listening to the voice instructions, perform the real action, and then press the Done button.\n\n'
              'As a result, users can understand visual instructions, follow work steps, and become more focused and independent.',
        ),
      },
      {
        'icon': Icons.view_kanban_rounded,
        'title': AppText.t(
          'Modul 3: Langkah Kerja',
          'Module 3: Work Steps',
        ),
        'short': AppText.t(
          'Belajar urutan kerja menggunakan Kanban.',
          'Learn task sequencing using Kanban.',
        ),
        'image': 'assets/images/module3_workflow.png',
        'content': AppText.t(
          'Modul ini membantu pengguna memahami dan melaksanakan urutan kerja mencuci kereta secara sistematik menggunakan konsep Kanban.\n\n'
              'Kanban dibahagikan kepada To Do, Doing, dan Done.\n\n'
              'Langkah kerja ialah Siram Kereta, Letak Sabun, Gosok Kereta, Bilas Kereta, dan Lap Kering.\n\n'
              'Setiap tugasan mempunyai ikon, ayat ringkas, dan audio arahan.\n\n'
              'Pengguna dapat melihat tugasan yang belum dibuat, sedang dibuat, dan telah siap.',
          'This module helps users understand and carry out the car wash work sequence systematically using the Kanban concept.\n\n'
              'Kanban is divided into To Do, Doing, and Done.\n\n'
              'The work steps are Rinse the Car, Apply Soap, Scrub the Car, Rinse the Car Again, and Dry the Car.\n\n'
              'Each task has an icon, short instruction, and audio guidance.\n\n'
              'Users can see tasks that have not started, are currently being done, and have been completed.',
        ),
      },
      {
        'icon': Icons.touch_app_rounded,
        'title': AppText.t('Modul 4: Simulasi', 'Module 4: Simulation'),
        'short': AppText.t(
          'Latihan interaktif sebelum kerja sebenar.',
          'Interactive practice before real work.',
        ),
        'image': 'assets/images/practice_instruction.png',
        'video': 'assets/images/video_simulation.mp4',
        'content': AppText.t(
          'Modul ini memberi peluang kepada pengguna berlatih dalam persekitaran simulasi sebelum melakukan kerja sebenar.\n\n'
              'Aktiviti termasuk susun langkah menggunakan drag and drop dan soalan pilihan jawapan berdasarkan situasi.\n\n'
              'Contohnya, jika sabun masih ada pada kereta, pengguna perlu memilih Bilas.\n\n'
              'Sistem memberi maklum balas segera seperti Bagus! atau Cuba lagi.\n\n'
              'Modul ini membantu meningkatkan keyakinan dan mengurangkan kesilapan.',
          'This module allows users to practice in a simulation environment before doing the real task.\n\n'
              'Activities include arranging steps using drag and drop and answering situation-based multiple-choice questions.\n\n'
              'For example, if soap is still on the car, the user needs to choose Rinse.\n\n'
              'The system gives immediate feedback such as Good job! or Try again.\n\n'
              'This module helps increase confidence and reduce mistakes.',
        ),
      },
      {
        'icon': Icons.directions_car_rounded,
        'title': AppText.t(
          'Modul 5: Pelaksanaan Sebenar',
          'Module 5: Real Task Practice',
        ),
        'short': AppText.t(
          'Panduan real-time semasa mencuci kereta.',
          'Real-time guidance during car washing.',
        ),
        'image': 'assets/images/simulation_instructions.jpeg',
        'content': AppText.t(
          'Modul ini digunakan apabila pengguna sudah bersedia melakukan kerja mencuci kereta dalam situasi sebenar.\n\n'
              'Aplikasi memaparkan satu langkah pada satu masa seperti Siram kereta, Letak sabun, Gosok kereta, Bilas kereta, dan Lap kering.\n\n'
              'Setiap arahan disokong dengan ikon, ayat ringkas, dan audio.\n\n'
              'Selepas pengguna selesai satu langkah, mereka menekan butang Selesai dan sistem beralih ke langkah seterusnya.',
          'This module is used when users are ready to do the car wash task in a real situation.\n\n'
              'The app displays one step at a time, such as Rinse the car, Apply soap, Scrub the car, Rinse the car again, and Dry the car.\n\n'
              'Each instruction is supported with an icon, short sentence, and audio.\n\n'
              'After users complete one step, they press the Done button and the system moves to the next step.',
        ),
      },
      {
        'icon': Icons.insights_rounded,
        'title': AppText.t(
          'Modul 6: Pemantauan & Penilaian',
          'Module 6: Monitoring & Evaluation',
        ),
        'short': AppText.t(
          'Rekod tugasan, masa, bantuan, dan progress.',
          'Record tasks, time, support, and progress.',
        ),
        'content': AppText.t(
          'Modul ini memantau, merekod, dan menilai prestasi pengguna semasa menggunakan aplikasi PECSPath.\n\n'
              'Sistem boleh merekod bilangan tugasan disiapkan, masa yang diambil, kekerapan penggunaan bantuan PECS, dan kadar penyelesaian tugasan.\n\n'
              'Data ini membantu guru, penjaga, atau penyelidik menilai perkembangan pengguna.',
          'This module monitors, records, and evaluates user performance while using PECSPath.\n\n'
              'The system can record the number of completed tasks, time taken, frequency of PECS support use, and task completion rate.\n\n'
              'This data helps teachers, caregivers, or researchers evaluate user progress.',
        ),
      },
    ];
  }

  void openModule(BuildContext context, Map<String, dynamic> module) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ModuleDetailPage(
          title: module['title'] as String,
          content: module['content'] as String,
          imagePath: module['image'] as String?,
          videoPath: module['video'] as String?,
        ),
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

  Widget buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      margin: const EdgeInsets.only(bottom: 20),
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
            Icons.menu_book_rounded,
            color: Colors.white,
            size: 42,
          ),
          const SizedBox(height: 14),
          Text(
            AppText.t('Kandungan Pembelajaran', 'Learning Content'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            AppText.t(
              'Belajar proses mencuci kereta langkah demi langkah melalui modul yang jelas, sokongan visual, dan penerangan mudah.',
              'Learn the car wash process step by step through clear modules, visual support, and simple explanations.',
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

  Widget buildModuleCard(
      BuildContext context,
      Map<String, dynamic> module,
      int index,
      ) {
    final IconData icon = module['icon'] as IconData;
    final String title = module['title'] as String;
    final String short = module['short'] as String;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => openModule(context, module),
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF0A5ED7),
                        Color(0xFF00A3FF),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF002B6B),
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        short,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.35,
                          color: Color(0xFF455A75),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF4FF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                    color: Color(0xFF0A5ED7),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppLang>(
      valueListenable: AppText.language,
      builder: (context, lang, child) {
        final modules = getModules();

        return Scaffold(
          backgroundColor: const Color(0xFFF5F9FF),
          appBar: AppBar(
            title: Text(AppText.t('Kandungan Pembelajaran', 'Learning Content')),
            backgroundColor: const Color(0xFF0A5ED7),
            foregroundColor: Colors.white,
            elevation: 0,
            actions: [
              buildLanguageButton(),
            ],
          ),
          body: ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: modules.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return buildHeader();
              }

              final module = modules[index - 1];
              return buildModuleCard(context, module, index - 1);
            },
          ),
        );
      },
    );
  }
}