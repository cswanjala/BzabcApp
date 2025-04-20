import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:native_device_orientation/native_device_orientation.dart';

enum Ratio { ratio_4_3, ratio_16_9 }

/// A widget showing a live camera preview.
class MScanner extends StatefulWidget {
  /// The controller of the camera.
  final MobileScannerController? controller;

  /// Function that gets called when a Barcode is detected.
  ///
  /// [barcode] The barcode object with all information about the scanned code.
  /// [args] Information about the state of the MobileScanner widget
  final Function(Barcode barcode, MobileScannerArguments? args) onDetect;

<<<<<<< HEAD
  ///  Function that gets called when the Widget is initialized. Can be usefull
=======
  /// : Function that gets called when the Widget is initialized. Can be usefull
>>>>>>> review
  /// to check wether the device has a torch(flash) or not.
  ///
  /// [args] Information about the state of the MobileScanner widget
  // final Function(MobileScannerArguments args)? onInitialize;5

  /// Handles how the widget should fit the screen.
  final BoxFit fit;

  /// Set to false if you don't want duplicate scans.
  final bool allowDuplicates;

  /// Create a [MobileScanner] with a [controller], the [controller] must has been initialized.
  const MScanner({
    super.key,
    required this.onDetect,
    this.controller,
    this.fit = BoxFit.cover,
    this.allowDuplicates = false,
  });

  @override
  State<MScanner> createState() => _MScannerState();
}

class _MScannerState extends State<MScanner> with WidgetsBindingObserver {
  late MobileScannerController controller;
  var _quarterTurns = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    controller = widget.controller ?? MobileScannerController();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        if (!controller.isStarting) controller.start();
        break;
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        controller.stop();
        break;
      case AppLifecycleState.hidden:
    }
  }

  String? lastScanned;

  @override
  Widget build(BuildContext context) {
    return NativeDeviceOrientationReader(
      builder: (BuildContext context) {
        final orientation = NativeDeviceOrientationReader.orientation(context);
        if (orientation == NativeDeviceOrientation.landscapeLeft) {
          _quarterTurns = -1;
        } else if (orientation == NativeDeviceOrientation.landscapeRight) {
          _quarterTurns = 1;
        }

        return LayoutBuilder(
          builder: (context, BoxConstraints constraints) {
            return ValueListenableBuilder(
              valueListenable: controller.startArguments,
              builder: (context, value, child) {
                value = value;
                if (value == null) {
                  return Container(color: Colors.black);
                } else {
                  controller.barcodes.listen((capture) {
                    final List<Barcode> barcodes = capture.barcodes;
                    Barcode barcode = barcodes.first;
                    if (!widget.allowDuplicates) {
                      if (lastScanned != barcode.rawValue) {
                        lastScanned = barcode.rawValue;
                        widget.onDetect(
                            barcode, value!);
                      }
                    } else {
                      widget.onDetect(
                          barcode, value!);
                    }
                  });
                  return RotatedBox(
                    quarterTurns: _quarterTurns,
                    child: ClipRect(
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height,
                        child: FittedBox(
                          fit: widget.fit,
                          child: SizedBox(
                            width: value.size.width,
                            height: value.size.height,
                            child: Texture(textureId: value.textureId!),
                          ),
                        ),
                      ),
                    ),
                  );
                }
              },
            );
          },
        );
      },
      useSensor: true,
    );
  }

  @override
  void didUpdateWidget(covariant MScanner oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.controller == null) {
      if (widget.controller != null) {
        controller.dispose();
        controller = widget.controller!;
      }
    } else {
      if (widget.controller == null) {
        controller = MobileScannerController();
      } else if (oldWidget.controller != widget.controller) {
        controller = widget.controller!;
      }
    }
  }

  @override
  void dispose() {
    controller.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
