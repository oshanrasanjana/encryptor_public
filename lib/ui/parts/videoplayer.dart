import 'dart:io';
import 'package:encrypter/packagemng.dart';

class VideoPreviewpage extends StatefulWidget {
  const VideoPreviewpage({
    super.key,
    required this.path,
  });

  final String path;

  @override
  State<VideoPreviewpage> createState() => _VideoPreviewpageState();
}

class _VideoPreviewpageState extends State<VideoPreviewpage> {
  bool isPlaying = false;
  late VideoPlayerController controller;
  @override
  void initState() {
    controller = VideoPlayerController.file(File(widget.path));
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    isPlaying = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: controller.initialize(),
      builder: (context, snap) {
        return Stack(
          children: [
            Container(
              alignment: Alignment.center,
              child: controller.value.isInitialized
                  ? AspectRatio(
                      aspectRatio: controller.value.aspectRatio,
                      child: Container(
                        color: Colors.black87,
                        child: VideoPlayer(controller),
                      ),
                    )
                  : const Center(
                      child: SizedBox(
                        width: 80,
                        height: 80,
                        child: CircularProgressIndicator(),
                      ),
                    ),
            ),
            Positioned(
              bottom: 25,
              right: 25,
              child: FloatingActionButton(
                backgroundColor: Get.theme.colorScheme.primary,
                onPressed: () {
                  isPlaying ? controller.pause() : controller.play();
                  setState(() {
                    isPlaying = !isPlaying;
                  });
                },
                child: Icon(
                  isPlaying ? Icons.pause : Icons.play_arrow,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
