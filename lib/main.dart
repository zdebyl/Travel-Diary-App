import 'package:flutter/material.dart';
import 'views/main_view.dart';

void main() async {
  // TODO: intialize firebase

  // Configure service injection dependencies
  configureDependencies();

  runApp(const MyTravelDiary());
}

// Attatch singletons
void configureDependencies() {
  //TODO: create services
}

class MyTravelDiary extends StatelessWidget {
  const MyTravelDiary({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyTravelDiary',
      debugShowCheckedModeBanner: false,
      darkTheme: ThemeData.dark(useMaterial3: true),
      themeMode: .dark,

      // Initial page
      home: const SceneManager(),
    );
  }
}

class SceneManager extends StatelessWidget {
  const SceneManager({super.key});

  @override
  Widget build(BuildContext context) => const MainView();
}
