import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'features/visits/bindings/visits_binding.dart';
import 'features/visits/views/visits_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const FieldVisitsApp());
}

class FieldVisitsApp extends StatelessWidget {
  const FieldVisitsApp({super.key});
  @override
  Widget build(BuildContext context) => GetMaterialApp(
        title: 'Field Visits',
        debugShowCheckedModeBanner: false,
        initialBinding: VisitsBinding(),
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff176b59)),
          scaffoldBackgroundColor: const Color(0xfff5f7f3),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(centerTitle: false, elevation: 0),
          inputDecorationTheme: const InputDecorationTheme(labelStyle: TextStyle(color: Color(0xff52645d))),
        ),
        home: const VisitsPage(),
      );
}
