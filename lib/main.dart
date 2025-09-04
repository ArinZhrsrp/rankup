import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:rankup/config/routes/app_pages.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  //only allowing our app to display in portrait mode.
  SystemChrome.setPreferredOrientations(
    [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown],
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Rank Up',
      debugShowCheckedModeBanner: false,
      initialRoute: AppPages.rINITIAL,
      getPages: AppPages.routes,
    );
  }
}
