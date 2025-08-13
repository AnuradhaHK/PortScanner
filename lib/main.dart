import 'package:flutter/material.dart';
import 'package:network_tools/network_tools.dart';
import 'package:path_provider/path_provider.dart';
import 'package:portscanner/constants.dart';
import 'package:portscanner/home.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // ignore: unused_local_variable
  final appDocDirectory = await getApplicationDocumentsDirectory();
  await configureNetworkTools(appDocDirectory.path, enableDebugging: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Port Scanner',
      //theme customization
      theme: ThemeData(
          primaryColor: kBoxShadowColor,
          scaffoldBackgroundColor: Colors.white,
          //appbar theme
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.grey,
          )),

      home: const MyHomePage(),
    );
  }
}
