import 'package:flutter/material.dart';

class BuildQuestionTitle extends StatelessWidget {
  const BuildQuestionTitle(
      {super.key,
      required this.title,
      this.backgroundColor = Colors.white,
      this.height,
      required this.showLinePattern});
  final String title;
  final Color backgroundColor;
  final double? height;
  final bool showLinePattern;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const Column(
            children: [
              Expanded(
                child: Divider(
                  color: Colors.black,
                  thickness: 1,
                  indent: 0,
                  endIndent: 0,
                ),
              ),
              Expanded(
                child: Divider(
                  color: Colors.black,
                  thickness: 0.5,
                  indent: 0,
                  endIndent: 0,
                ),
              ),
              Expanded(
                child: Divider(
                  color: Colors.black,
                  thickness: 1,
                  indent: 0,
                  endIndent: 0,
                ),
              ),
              Expanded(
                child: Divider(
                  color: Colors.black,
                  thickness: 1,
                  indent: 0,
                  endIndent: 0,
                ),
              ),
            ],
          ),
          Column(
            children: [
              Expanded(
                flex: 1,
                child: Container(),
              ),
              const Expanded(
                flex: 4,
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: Center(
                    child: Text(
                      "Select the Correct Answer.",
                      style: TextStyle(
                        color: Colors.black,
                        textBaseline: TextBaseline.ideographic,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Container(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
