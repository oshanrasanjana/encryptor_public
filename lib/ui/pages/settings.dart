// ignore_for_file: use_build_context_synchronously
import 'package:encrypter/packagemng.dart';

class Settings extends StatefulWidget {
  final String title;
  const Settings({super.key, this.title = 'Settings'});

  @override
  State<Settings> createState() => _SettingState();
}

class _SettingState extends State<Settings> {
  bool secured = false;
  FileOperations fileops = FileOperations();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.backM();
          },
          icon: Image.asset(
            "assets/back.png",
            width: 35,
            height: 35,
          ),
        ),
        title: Text(
          widget.title,
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
        backgroundColor: Colors.transparent,
        centerTitle: true,
        // actions: [
        //   IconButton(
        //     onPressed: () => UserInt.showRating(),
        //     icon: Image.asset(
        //       "assets/star.png",
        //       width: 35,
        //       height: 35,
        //     ),
        //   ),
        //   const SizedBox(
        //     width: 20,
        //   ),
        // ],
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
            top: 50,
          ),
          child: bodyView(context),
        ),
      ),
    );
  }

  Widget bodyView(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ListTile(
          leading: const Icon(
            Icons.cleaning_services_rounded,
            size: 40,
            color: Colors.white,
          ),
          title: const Text(
            'Clean Cached Data',
            style: TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.w900,
            ),
          ),
          subtitle: const Text(
            'Clean All Cached Data For A Better Experience',
            maxLines: 2,
            style: TextStyle(
              color: Color.fromARGB(255, 185, 183, 183),
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          onTap: () {
            fileops.deleteCache();
            showSnack(
              title: 'Cleaned!',
              description: 'The Cached Data Has been Cleaned',
              type: SnackType.success,
            );
          },
        ),
      ],
    );
  }
}
