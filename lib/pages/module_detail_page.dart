import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../utils/app_text.dart';
import '../widgets/language_toggle_button.dart';

class ModuleDetailPage extends StatefulWidget {
  final String title;
  final String content;
  final String? imagePath;
  final String? videoPath;

  const ModuleDetailPage({
    super.key,
    required this.title,
    required this.content,
    this.imagePath,
    this.videoPath,
  });

  @override
  State<ModuleDetailPage> createState() => _ModuleDetailPageState();
}

class _ModuleDetailPageState extends State<ModuleDetailPage> {
  VideoPlayerController? _videoController;
  bool _isVideoReady = false;

  List<String> get paragraphs {
    return widget.content
        .split('\n\n')
        .where((text) => text.trim().isNotEmpty)
        .toList();
  }

  @override
  void initState() {
    super.initState();
    setupVideo();
  }

  void setupVideo() {
    if (widget.videoPath == null || widget.videoPath!.isEmpty) return;

    _videoController = VideoPlayerController.asset(widget.videoPath!)
      ..initialize().then((_) {
        if (!mounted) return;

        setState(() {
          _isVideoReady = true;
        });
      });
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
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
            Icons.auto_stories_rounded,
            color: Colors.white,
            size: 42,
          ),
          const SizedBox(height: 14),
          Text(
            widget.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.w900,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            AppText.t(
              'Baca, faham, dan ikuti modul pembelajaran ini langkah demi langkah.',
              'Read, understand, and follow this learning module step by step.',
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

  Widget buildModuleImage() {
    if (widget.imagePath == null || widget.imagePath!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(10),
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Image.asset(
          widget.imagePath!,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  Widget buildLocalVideo() {
    if (_videoController == null) {
      return const SizedBox.shrink();
    }

    if (!_isVideoReady) {
      return Container(
        width: double.infinity,
        height: 220,
        margin: const EdgeInsets.only(bottom: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: const Color(0xFFE3F0FF),
          ),
        ),
        child: const Center(
          child: CircularProgressIndicator(
            color: Color(0xFF0A5ED7),
          ),
        ),
      );
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(10),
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
      child: Column(
        children: [
          Text(
            AppText.t('Video Simulasi', 'Simulation Video'),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: Color(0xFF002B6B),
            ),
          ),
          const SizedBox(height: 12),

          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: AspectRatio(
              aspectRatio: _videoController!.value.aspectRatio,
              child: VideoPlayer(_videoController!),
            ),
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    if (_videoController!.value.isPlaying) {
                      _videoController!.pause();
                    } else {
                      _videoController!.play();
                    }
                  });
                },
                icon: Icon(
                  _videoController!.value.isPlaying
                      ? Icons.pause_rounded
                      : Icons.play_arrow_rounded,
                ),
                label: Text(
                  _videoController!.value.isPlaying
                      ? AppText.t('Jeda', 'Pause')
                      : AppText.t('Main', 'Play'),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0A5ED7),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton.icon(
                onPressed: () {
                  _videoController!.seekTo(Duration.zero);
                  _videoController!.pause();

                  setState(() {});
                },
                icon: const Icon(Icons.replay_rounded),
                label: Text(AppText.t('Ulang', 'Replay')),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEAF4FF),
                  foregroundColor: const Color(0xFF0A5ED7),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildParagraphCard(String text, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF4FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                '${index + 1}',
                style: const TextStyle(
                  color: Color(0xFF0A5ED7),
                  fontWeight: FontWeight.w900,
                  fontSize: 15,
                ),
              ),
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                height: 1.55,
                color: Color(0xFF333333),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTipCard() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.all(17),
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
            Icons.lightbulb_rounded,
            color: Color(0xFFFF9F1C),
            size: 30,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              AppText.t(
                'Tip: Baca perlahan-lahan dan kaitkan setiap modul dengan tugasan cuci kereta sebenar.',
                'Tip: Read slowly and connect each module with the real car wash task.',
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

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppLang>(
      valueListenable: AppText.language,
      builder: (context, lang, child) {
        return Scaffold(
          backgroundColor: const Color(0xFFF5F9FF),
          appBar: AppBar(
            title: Text(AppText.t('Butiran Modul', 'Module Detail')),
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
              children: [
                buildHeader(),
                const SizedBox(height: 22),
                buildModuleImage(),
                buildLocalVideo(),
                ...paragraphs.asMap().entries.map(
                      (entry) => buildParagraphCard(entry.value, entry.key),
                ),
                buildTipCard(),
                const SizedBox(height: 14),
              ],
            ),
          ),
        );
      },
    );
  }
}