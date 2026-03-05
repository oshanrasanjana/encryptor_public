import 'dart:io';

import 'package:encrypter/packagemng.dart';

class Output extends StatefulWidget {
  final String title;
  final FileOperations fileOps;
  const Output({
    this.title = "The Encryptor",
    required this.fileOps,
    super.key,
  });
  @override
  State<Output> createState() => _OutputState();
}

class _OutputState extends State<Output> {
  AudioPlayer player = AudioPlayer();
  FileOperations fileops = FileOperations();
  List<dynamic> list = [];

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: ()=> Get.backM(),
          icon: Icon(Icons.arrow_back_ios_new, size: 30),
        ),
        title: Text(
          widget.title,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: Color.fromARGB(255, 240, 246, 254),
          ),
        ),
        backgroundColor: Colors.transparent,
        centerTitle: true,
        // actions: [
        //   IconButton(
        //     onPressed: () => UserInt.showRating(),
        //     icon: Icon(
        //       Icons.star_outline_outlined,
        //       color: Get.theme.colorScheme.primary,
        //       size: 30,
        //     ),
        //   ),
        //   const SizedBox(width: 20),
        // ],
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 20),
          child: bodyView(context),
        ),
      ),
    );
  }

  Widget bodyView(BuildContext context) {
    return Column(
      spacing: 20,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Congratulations Decrypted",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: Color.fromARGB(255, 213, 217, 240),
              ),
            ),
            Image.asset("assets/2 image.png", width: 40, height: 40),
          ],
        ),
        Text(
          "File Type Is '${widget.fileOps.end?.substring(1)}'",
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w400,
            color: Colors.white60,
          ),
        ),
        Container(
          width: MediaQuery.of(context).size.width * 0.9,
          height: MediaQuery.of(context).size.height * 0.55,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset("assets/2 lock.png", width: 50, height: 50),
                const SizedBox(height: 4),
                Expanded(
                  child: Builder(
                    builder: (context) {
                      final f = widget.fileOps;
                      final file = File(f.crypted!);

                      if (f.end == ".jpeg" ||
                          f.end == ".jpg" ||
                          f.end == ".png") {
                        return Image.file(file);
                      }
                      if (f.end == ".mp3" || f.end == ".mp4a") {
                        player.setSource(DeviceFileSource(f.crypted!));
                        return PlayerWidget(player: player);
                      }
                      if (f.end == ".pdf") {
                        return GestureDetector(
                          onVerticalDragStart: (_) => _movePage(context),
                          onTap: () => _movePage(context),
                          child: Hero(
                            tag: 'pdf',
                            child: AbsorbPointer(
                              absorbing: true,
                              child: PDFView(
                                gestureRecognizers: const {},
                                preventLinkNavigation: true,
                                filePath: f.crypted,
                              ),
                            ),
                          ),
                        );
                      }
                      if (f.end == ".txt") {
                        return TextViewer(filePath: f.crypted!);
                      }
                      if (f.end == ".mp4") {
                        return VideoPreviewpage(path: f.crypted!);
                      }
                      return TextViewer(filePath: f.crypted ?? "");
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        Row(
          spacing: 15,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            LowRoundedButton(
              label: "Share",
              icon: Icons.share,
              maxsize: const Size(170, 80),
              onPressed: () => widget.fileOps.share(false),
            ),
            LowRoundedButton(
              label: "Save",
              icon: Icons.save_alt_rounded,
              maxsize: const Size(170, 80),
              background: Get.theme.colorScheme.primary,
              foreground: Colors.white,
              onPressed: () => widget.fileOps.download(false),
            ),
          ],
        ),
      ],
    );
  }

  void _movePage(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => PdfPage(data: widget.fileOps.crypted!)),
    );
  }
}
