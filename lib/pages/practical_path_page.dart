import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../utils/app_text.dart';
import '../widgets/language_toggle_button.dart';

class PracticalPathPage extends StatefulWidget {
  const PracticalPathPage({super.key});

  @override
  State<PracticalPathPage> createState() => _PracticalPathPageState();
}

class _PracticalPathPageState extends State<PracticalPathPage> {
  final FlutterTts flutterTts = FlutterTts();

  late List<TaskItem> toDoTasks;
  final List<TaskItem> doingTasks = [];
  final List<TaskItem> doneTasks = [];

  @override
  void initState() {
    super.initState();
    toDoTasks = createInitialTasks();
    AppText.language.addListener(handleLanguageChange);
    setupTts();
  }

  void handleLanguageChange() {
    flutterTts.stop();
    setupTts();
  }

  List<TaskItem> createInitialTasks() {
    return [
      TaskItem(
        id: 1,
        emoji: '💦',
        bmTitle: 'Siram Kereta',
        enTitle: 'Rinse Car',
      ),
      TaskItem(
        id: 2,
        emoji: '🧼',
        bmTitle: 'Letak Sabun',
        enTitle: 'Apply Soap',
      ),
      TaskItem(
        id: 3,
        emoji: '🧽',
        bmTitle: 'Gosok Kereta',
        enTitle: 'Scrub Car',
      ),
      TaskItem(
        id: 4,
        emoji: '🪣',
        bmTitle: 'Bilas Kereta',
        enTitle: 'Rinse Again',
      ),
      TaskItem(
        id: 5,
        emoji: '🧻',
        bmTitle: 'Lap Kering',
        enTitle: 'Dry Car',
      ),
    ];
  }

  Future<void> setupTts() async {
    if (AppText.isBM) {
      try {
        await flutterTts.setLanguage("ms-MY");
      } catch (e) {
        await flutterTts.setLanguage("id-ID");
      }
    } else {
      await flutterTts.setLanguage("en-US");
    }

    await flutterTts.setSpeechRate(0.45);
    await flutterTts.setVolume(1.0);
    await flutterTts.setPitch(1.0);
  }

  Future<void> speak(String text) async {
    await setupTts();
    await flutterTts.stop();
    await flutterTts.speak(text);
  }

  @override
  void dispose() {
    AppText.language.removeListener(handleLanguageChange);
    flutterTts.stop();
    super.dispose();
  }

  int get completedCount => doneTasks.length;

  int get totalCount => toDoTasks.length + doingTasks.length + doneTasks.length;

  double get progress {
    if (totalCount == 0) return 0;
    return completedCount / totalCount;
  }

  String get currentInstruction {
    if (doneTasks.length == totalCount && totalCount != 0) {
      return AppText.t(
        'Semua tugasan telah selesai!',
        'All tasks are completed!',
      );
    }

    if (doingTasks.isNotEmpty) {
      return '${AppText.t('Sekarang', 'Now')}: ${doingTasks.last.title}';
    }

    if (toDoTasks.isNotEmpty) {
      return '${AppText.t('Langkah seterusnya', 'Next step')}: ${toDoTasks.first.title}';
    }

    return AppText.t('Sedia untuk mula', 'Ready to start');
  }

  void moveTask(TaskItem task, List<TaskItem> targetList) {
    setState(() {
      toDoTasks.removeWhere((item) => item.id == task.id);
      doingTasks.removeWhere((item) => item.id == task.id);
      doneTasks.removeWhere((item) => item.id == task.id);

      targetList.add(task);
    });

    if (identical(targetList, doneTasks)) {
      speak(AppText.t('Siap', 'Done'));

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppText.t(
              'Bagus! ${task.title} telah siap.',
              'Good job! ${task.title} is done.',
            ),
          ),
          duration: const Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.green,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      );
    } else {
      speak(task.title);
    }
  }

  void resetTasks() {
    setState(() {
      toDoTasks.clear();
      doingTasks.clear();
      doneTasks.clear();

      toDoTasks.addAll(createInitialTasks());
    });

    speak(
      AppText.t(
        'Tugasan telah dimulakan semula',
        'Tasks have been restarted',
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

  Widget buildTopHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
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
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.20),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  Icons.directions_car_rounded,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppText.t('Laluan Praktikal', 'Practical Path'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      AppText.t(
                        'Seret setiap tugasan dari To Do ke Done',
                        'Drag each task from To Do to Done',
                      ),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        height: 1.3,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.16),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: Colors.white.withOpacity(0.22),
              ),
            ),
            child: Column(
              children: [
                Text(
                  currentInstruction,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    height: 1.3,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 12,
                    backgroundColor: Colors.white.withOpacity(0.35),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFF7CFF9B),
                    ),
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  AppText.t(
                    '$completedCount / $totalCount tugasan siap',
                    '$completedCount / $totalCount tasks done',
                  ),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildInstructionBar() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 16, bottom: 14),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7E8),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFFFE0A6),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.touch_app_rounded,
            color: Color(0xFFFF9F1C),
            size: 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              AppText.t(
                'Tekan tugasan untuk dengar arahan. Seret tugasan ke ruangan yang betul apabila status tugasan berubah.',
                'Tap a task to hear the instruction. Drag it into the correct column when the task status changes.',
              ),
              style: const TextStyle(
                fontSize: 14,
                height: 1.4,
                color: Color(0xFF5A3B00),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTaskCard(TaskItem task) {
    return Draggable<TaskItem>(
      data: task,
      feedback: Material(
        color: Colors.transparent,
        child: SizedBox(
          width: 150,
          child: taskCardUI(task, dragging: true),
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.35,
        child: taskCardUI(task),
      ),
      child: taskCardUI(task),
    );
  }

  Widget taskCardUI(TaskItem task, {bool dragging = false}) {
    return InkWell(
      onTap: () => speak(task.title),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: dragging ? const Color(0xFFEAF4FF) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: const Color(0xFFD7EAFF),
            width: 1.4,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: const Color(0xFFEAF4FF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  task.emoji,
                  style: const TextStyle(fontSize: 31),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              task.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.25,
                fontWeight: FontWeight.w900,
                color: Color(0xFF002B6B),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F9FF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.volume_up_rounded,
                    color: Color(0xFF0A5ED7),
                    size: 17,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    AppText.t('Dengar', 'Listen'),
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: Color(0xFF0A5ED7),
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildKanbanColumn({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required List<TaskItem> tasks,
  }) {
    return Expanded(
      child: DragTarget<TaskItem>(
        onAccept: (task) {
          moveTask(task, tasks);
        },
        builder: (context, candidateData, rejectedData) {
          final isHovering = candidateData.isNotEmpty;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: isHovering ? color.withOpacity(0.18) : Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: isHovering ? color : const Color(0xFFE3F0FF),
                width: isHovering ? 2.2 : 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.13),
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        icon,
                        color: color,
                        size: 24,
                      ),
                      const SizedBox(height: 5),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          color: color,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10.5,
                          height: 1.2,
                          color: color,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: tasks.isEmpty
                      ? Center(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F9FF),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFFE3F0FF),
                        ),
                      ),
                      child: Text(
                        AppText.t('Seret sini', 'Drag here'),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  )
                      : ListView(
                    children: tasks.map(buildTaskCard).toList(),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget buildCompletionCard() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFE9FFF0),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFF2ECC71),
          width: 1.6,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.14),
            blurRadius: 16,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(
            Icons.celebration_rounded,
            color: Color(0xFF1EAD5A),
            size: 34,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              AppText.t(
                'Tahniah! Semua langkah mencuci kereta telah selesai.',
                'Congratulations! All car wash steps have been completed.',
              ),
              textAlign: TextAlign.left,
              style: const TextStyle(
                fontSize: 16,
                height: 1.35,
                fontWeight: FontWeight.w900,
                color: Color(0xFF167A3A),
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
        final bool isCompleted = completedCount == totalCount && totalCount != 0;

        return Scaffold(
          backgroundColor: const Color(0xFFF5F9FF),
          appBar: AppBar(
            title: Text(AppText.t('Laluan Praktikal', 'Practical Path')),
            backgroundColor: const Color(0xFF0A5ED7),
            foregroundColor: Colors.white,
            elevation: 0,
            actions: [
              IconButton(
                onPressed: resetTasks,
                icon: const Icon(Icons.restart_alt_rounded),
                tooltip: AppText.t('Mula semula', 'Reset'),
              ),
              buildLanguageButton(),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                buildTopHeader(),
                buildInstructionBar(),
                Expanded(
                  child: Row(
                    children: [
                      buildKanbanColumn(
                        title: 'To Do',
                        subtitle: AppText.t('Belum mula', 'Not started'),
                        icon: Icons.pending_actions_rounded,
                        color: Colors.orange,
                        tasks: toDoTasks,
                      ),
                      buildKanbanColumn(
                        title: 'Doing',
                        subtitle: AppText.t('Sedang buat', 'In progress'),
                        icon: Icons.handyman_rounded,
                        color: Colors.blue,
                        tasks: doingTasks,
                      ),
                      buildKanbanColumn(
                        title: 'Done',
                        subtitle: AppText.t('Sudah siap', 'Completed'),
                        icon: Icons.check_circle_rounded,
                        color: Colors.green,
                        tasks: doneTasks,
                      ),
                    ],
                  ),
                ),
                if (isCompleted) buildCompletionCard(),
              ],
            ),
          ),
        );
      },
    );
  }
}

class TaskItem {
  final int id;
  final String emoji;
  final String bmTitle;
  final String enTitle;

  TaskItem({
    required this.id,
    required this.emoji,
    required this.bmTitle,
    required this.enTitle,
  });

  String get title => AppText.t(bmTitle, enTitle);
}