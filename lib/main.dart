import 'package:flutter/material.dart';
import 'package:paint_dart_ui/custom_box.dart';
import 'package:paint_dart_ui/custom_column.dart';
import 'package:paint_dart_ui/vertical_box.dart';
import 'package:paint_dart_ui/vertical_manager.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final firstView = WidgetsBinding.instance.platformDispatcher.views.first;
  final screenSize = firstView.physicalSize / firstView.devicePixelRatio;

  runApp(App(screenSize: screenSize));
}

class App extends StatelessWidget {
  final Size screenSize;
  const App({required this.screenSize, super.key});

  // это ветка другой реализации,
  // с использованием уже готовых классов и миксинов, ParentData и тп
  // то, что используют Column и Contaner

  // @override
  // Widget build(BuildContext context) {
  //   return const MaterialApp(
  //     home: Scaffold(
  //       body: CustomColumn(
  //         children: [
  //           CustomBox(
  //             color: Color.fromARGB(255, 187, 66, 90),
  //             defaultSize: Size(200, 100),
  //             swappedSize: Size(300, 180),
  //           ),
  //           CustomBox(
  //             color: Color.fromARGB(255, 210, 151, 210),
  //             defaultSize: Size(200, 100),
  //             swappedSize: Size(300, 180),
  //           ),
  //           CustomBox(
  //             color: Color.fromARGB(255, 187, 66, 90),
  //             defaultSize: Size(200, 100),
  //             swappedSize: Size(300, 180),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: screenSize.width,
          height: screenSize.height,
          child: const VerticalManager(
            boxes: [
              VerticalBoxConfig(
                color: Color.fromARGB(255, 187, 66, 90),
                defaultSize: Size(200, 100),
                swappedSize: Size(300, 180),
              ),
              VerticalBoxConfig(
                color: Color.fromARGB(255, 210, 151, 210),
                defaultSize: Size(200, 100),
                swappedSize: Size(300, 180),
              ),
              VerticalBoxConfig(
                color: Color.fromARGB(255, 187, 66, 90),
                defaultSize: Size(200, 100),
                swappedSize: Size(300, 180),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
