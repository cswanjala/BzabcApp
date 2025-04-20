// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

typedef SwitchOnChange = Function(int);

class CustomFlippingSwitch extends StatefulWidget {
  SwitchOnChange onChange;

  CustomFlippingSwitch({super.key, required this.onChange});

  @override
  State<StatefulWidget> createState() {
    return CustomFlippingSwitchState();
  }
}

class CustomFlippingSwitchState extends State<CustomFlippingSwitch>
    with TickerProviderStateMixin {
  AnimationController? controller;
  Animation? animation;

  GlobalKey key = GlobalKey();
  @override
  void initState() {
    Future.delayed(const Duration(milliseconds: 100)).then((v) {
      controller = AnimationController(
          vsync: this, duration: const Duration(milliseconds: 300));

      tabWidth = key.currentContext!.size!.width / 2;
      // var width = (media.size.width - (2 * media.padding.left)) / 2;
      animation = Tween<double>(begin: 0, end: tabWidth).animate(controller!);

      setState(() {});

      controller!.addListener(() {
        setState(() {});
      });
    });
    super.initState();
  }

  var selectedValue = 0;
  double tabWidth = 0;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        selectedValue == 0 ? controller!.forward() : controller!.reverse();
        selectedValue = selectedValue == 0 ? 1 : 0;
      },
      child: Container(
        key: key,
        height: 44,
        decoration: BoxDecoration(
            color: Colors.blue, borderRadius: BorderRadius.circular(22)),
        child: Stack(
          children: <Widget>[
            Row(
              children: <Widget>[
                Transform.translate(
                  offset: Offset(animation?.value ?? 0, 0),
                  child: Container(
                    height: 44,
                    width: tabWidth,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: const [
                          BoxShadow(color: Colors.grey, blurRadius: 3),
                        ]),
                  ),
                ),
              ],
            ),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  SizedBox(
                    width: tabWidth,
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Icon(Icons.directions_walk),
                        SizedBox(width: 5),
                        Text("Place Bid")
                      ],
                    ),
                  ),
                  SizedBox(
                    width: tabWidth,
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Icon(Icons.directions_walk),
                        SizedBox(width: 5),
                        Text("Buy now")
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
