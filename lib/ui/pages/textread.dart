import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';

class TextViewer extends StatefulWidget {
  final String filePath;

  const TextViewer({super.key, required this.filePath});

  @override
  State<TextViewer> createState() => _TextViewerState();
}

class _TextViewerState extends State<TextViewer> {
  late ScrollController _scrollController;
  final List<String> _lines = [];
  late File textFile;
  bool isLoading = false;
  static const int chunkSize = 1024 * 124;
  int _bytesRead = 0;
  int _fileSize = 0;

  @override
  void initState() {
    super.initState();
    textFile = File(widget.filePath);
    _scrollController = ScrollController()..addListener(_onScroll);
    _initFile();
  }

  Future<void> _initFile() async {
    if (textFile.existsSync()) {
      _fileSize = await textFile.length();
      _loadNextChunk();
    }
  }

  Future<void> _loadNextChunk() async {
    if (isLoading || _bytesRead >= _fileSize) return;

    setState(() => isLoading = true);

    try {
      final remainingBytes = _fileSize - _bytesRead;
      final currentChunkSize = remainingBytes > chunkSize ? chunkSize : remainingBytes;

      final stream = textFile.openRead(_bytesRead, _bytesRead + currentChunkSize);
      final chunkBytes = await stream.reduce((a, b) => a + b);
      final chunkText = utf8.decode(chunkBytes);

      setState(() {
        _lines.addAll(chunkText.split('\n'));
        _bytesRead += currentChunkSize;
        isLoading = false;
      });
    } catch (e) {
      debugPrint("Error while reading: $e");
      setState(() => isLoading = false);
    }
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 100 &&
        !isLoading) {
      _loadNextChunk();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: _scrollController,
      radius: const Radius.circular(10),
      thickness: 10,
      child: ListView.builder(
        controller: _scrollController,
        itemCount: _lines.length + (isLoading ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == _lines.length) {
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              _lines[index],
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color.fromARGB(255, 213, 217, 240),
                fontSize: 20.0,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
