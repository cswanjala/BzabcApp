// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:layout_simulator/layout_simulator.dart';
import 'package:bzabcflutter/app/gravitybrain.dart';
import 'package:flutter/foundation.dart';

class Simulate extends StatefulWidget {
  const Simulate({super.key});

  @override
  _SimulateState createState() => _SimulateState();
}

class _SimulateState extends State<Simulate> {
  ThemeMode _themeMode = ThemeMode.system;
  bool isEnabled = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _themeMode,
      home: const GravityBrain(),
      builder: (context, child) {
        if (kDebugMode) {
          return LayoutSimulator(
            enable: isEnabled,
            child: child ?? const SizedBox(),
            onChangedThemeMode: (themeMode) {
              setState(() {
                _themeMode = themeMode;
              });
            },
          );
        } else {
          return child ?? const SizedBox();
        }
      },
    );
  }
}
