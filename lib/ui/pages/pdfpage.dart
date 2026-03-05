import 'package:encrypter/packagemng.dart';

class PdfPage extends StatelessWidget {
  final String data;
  const PdfPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.backM(),
          icon: Icon(
            Icons.arrow_back_ios_new,
            size: 30,
          ),
        ),
        backgroundColor: Colors.transparent,
        title: Text(
          'PDF Page',
          style: Theme.of(context).textTheme.titleSmall,
        ),
      ),
      body: Hero(
        tag: 'pdf',
        child: PDFView(
          preventLinkNavigation: true,
          filePath: data,
        ),
      ),
    );
  }
}
