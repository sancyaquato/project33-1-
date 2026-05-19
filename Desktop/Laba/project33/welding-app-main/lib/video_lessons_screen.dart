import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'video_data.dart';

class VideoLessonsScreen extends StatefulWidget {
  const VideoLessonsScreen({super.key});

  @override
  State<VideoLessonsScreen> createState() => _VideoLessonsScreenState();
}

class _VideoLessonsScreenState extends State<VideoLessonsScreen> {
  List<bool> _completedStatuses = [];

  @override
  void initState() {
    super.initState();
    _completedStatuses = List<bool>.filled(weldingTutorials.length, false);
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      for (int i = 0; i < weldingTutorials.length; i++) {
        _completedStatuses[i] = prefs.getBool('video_progress_$i') ?? false;
      }
    });
  }

  Future<void> _toggleProgress(int index, bool? value) async {
    if (value == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('video_progress_$index', value);
    setState(() {
      _completedStatuses[index] = value;
    });
  }

  double _calculateProgressPercent() {
    if (_completedStatuses.isEmpty) return 0.0;
    int completedCount = _completedStatuses.where((status) => status == true).length;
    return completedCount / _completedStatuses.length;
  }

  Future<void> _launchVideo(String urlString) async {
    final Uri url = Uri.parse(urlString);
    try {
      await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
        webOnlyWindowName: '_blank',
      );
    } catch (e) {
      debugPrint('Ошибка запуска видео: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    double progressPercent = _calculateProgressPercent();
    int percentText = (progressPercent * 100).round();

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: const Color(0xFF1E293B),
        title: const Text(
          "ВИДЕОУРОКИ ОБУЧЕНИЯ СВАРКИ С НУЛЯ",
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xFF1E293B),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  // ИСПРАВЛЕНО ТУТ: вместо between теперь spaceBetween
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Ваш прогресс обучения:",
                      style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                    Text(
                      "$percentText%",
                      style: const TextStyle(color: Colors.orange, fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progressPercent,
                    minHeight: 10,
                    backgroundColor: Colors.white.withOpacity(0.1),
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.orange),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
              itemCount: weldingTutorials.length,
              itemBuilder: (context, index) {
                final video = weldingTutorials[index];
                final bool isCompleted = _completedStatuses[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 24),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isCompleted ? Colors.orange.withOpacity(0.5) : Colors.white.withOpacity(0.05),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () => _launchVideo(video.url),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                              child: Container(
                                height: 195,
                                width: double.infinity,
                                color: const Color(0xFF334155),
                                child: const Icon(Icons.play_circle_fill, color: Colors.orange, size: 64),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: const BoxDecoration(
                                color: Colors.black45,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 40),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                video.title,
                                style: TextStyle(
                                  color: isCompleted ? Colors.white70 : Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  decoration: isCompleted ? TextDecoration.lineThrough : null,
                                ),
                              ),
                            ),
                            Checkbox(
                              value: isCompleted,
                              activeColor: Colors.orange,
                              checkColor: Colors.white,
                              onChanged: (value) => _toggleProgress(index, value),
                            ),
                          ],
                        ),
                      ),
                      Theme(
                        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                        child: ExpansionTile(
                          iconColor: Colors.orange,
                          collapsedIconColor: Colors.white60,
                          title: Row(
                            children: [
                              Icon(Icons.assignment_turned_in_rounded, color: Colors.orange.withOpacity(0.8), size: 18),
                              const SizedBox(width: 8),
                              const Text(
                                "Главные тезисы урока",
                                style: TextStyle(color: Colors.orange, fontSize: 13, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: video.keyPoints.map((point) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 10),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Padding(
                                          padding: EdgeInsets.only(top: 5, right: 10),
                                          child: Icon(Icons.circle, size: 6, color: Colors.white30),
                                        ),
                                        Expanded(
                                          child: Text(
                                            point,
                                            style: const TextStyle(
                                              color: Color(0xFFE2E8F0),
                                              fontSize: 13,
                                              height: 1.4,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
