import 'package:elearning/models/lesson.dart';
import 'package:elearning/models/section.dart';
import 'package:elearning/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';
import 'package:video_player/video_player.dart';
import 'package:intl/intl.dart';

class LessonPage extends StatefulWidget {
  final Section section;
  const LessonPage({required this.section});

  @override
  State<LessonPage> createState() => _LessonPageState();
}

class _LessonPageState extends State<LessonPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.orange,
        title: Text(
          "Pembelajaran ${widget.section.title}",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Body(lessonList: widget.section.lesson),
    );
  }
}

class Body extends StatefulWidget {
  final List<Lesson> lessonList;
  const Body({required this.lessonList});

  @override
  State<Body> createState() => _BodyState();
}

class _BodyState extends State<Body> {
  void openFile(BuildContext context, String fileContent) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) =>
          const Center(child: CircularProgressIndicator(color: Colors.orange)),
    );

    final response = await ApiService().studentDownloadLesson(fileContent);
    Navigator.of(context, rootNavigator: true).pop();
    await OpenFilex.open(response.path);
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: widget.lessonList.length,
      itemBuilder: (context, index) {
        final lesson = widget.lessonList[index];
        return GestureDetector(
          onTap: () {
            if (lesson.contentType == "document") {
              openFile(context, lesson.content);
            } else if (lesson.contentType == "video") {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => VideoPlayerPage(
                    videoUrl: "http://192.168.1.92:8000/file/${lesson.content}",
                    title: lesson.title,
                  ),
                ),
              );
            }
          },
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 5,
            margin: const EdgeInsets.symmetric(vertical: 10),
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 65,
                    height: 65,
                    decoration: BoxDecoration(
                      color: Colors.orange.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      lesson.contentType == 'document'
                          ? Icons.description_rounded
                          : Icons.play_circle_fill_rounded,
                      color: Colors.orange.shade700,
                      size: 40,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          lesson.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          lesson.contentType == 'document'
                              ? 'Dokumen Pembelajaran'
                              : 'Video Pembelajaran',
                          style: TextStyle(
                            color: Colors.orange.shade700,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 18,
                    color: Colors.orange,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class VideoPlayerPage extends StatefulWidget {
  final String videoUrl;
  final String title;

  const VideoPlayerPage({required this.videoUrl, required this.title});

  @override
  State<VideoPlayerPage> createState() => _VideoPlayerPageState();
}

class _VideoPlayerPageState extends State<VideoPlayerPage> {
  late VideoPlayerController _controller;
  bool isInitialized = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) {
        setState(() {
          isInitialized = true;
        });
        _controller.play();
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String formatDuration(Duration duration) {
    return DateFormat.ms().format(
      DateTime(0, 1, 1, 0, duration.inMinutes, duration.inSeconds % 60),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.orange,
      ),
      body: Center(
        child: isInitialized
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: VideoPlayer(_controller),
                    ),
                  ),
                  const SizedBox(height: 12),
                  VideoProgressIndicator(
                    _controller,
                    allowScrubbing: true,
                    colors: VideoProgressColors(
                      playedColor: Colors.orange,
                      bufferedColor: Colors.orange.shade200,
                      backgroundColor: Colors.grey.shade700,
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          formatDuration(_controller.value.position),
                          style: const TextStyle(color: Colors.white70),
                        ),
                        Text(
                          formatDuration(_controller.value.duration),
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.replay_10,
                            color: Colors.white, size: 32),
                        onPressed: () {
                          _controller.seekTo(
                            _controller.value.position -
                                const Duration(seconds: 10),
                          );
                        },
                      ),
                      const SizedBox(width: 20),
                      FloatingActionButton(
                        backgroundColor: Colors.orange,
                        onPressed: () {
                          setState(() {
                            _controller.value.isPlaying
                                ? _controller.pause()
                                : _controller.play();
                          });
                        },
                        child: Icon(
                          _controller.value.isPlaying
                              ? Icons.pause
                              : Icons.play_arrow,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 20),
                      IconButton(
                        icon: const Icon(Icons.forward_10,
                            color: Colors.white, size: 32),
                        onPressed: () {
                          _controller.seekTo(
                            _controller.value.position +
                                const Duration(seconds: 10),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              )
            : const CircularProgressIndicator(color: Colors.orange),
      ),
    );
  }
}
