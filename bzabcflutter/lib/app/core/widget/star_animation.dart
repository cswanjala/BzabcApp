import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:bzabcflutter/app/modules/quiz/controllers/quiz_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';

class StarAnimation extends StatefulWidget {
  const StarAnimation({
    super.key,
    required this.isCorrectAns,
    required this.index,
  });

  beginAnimation() => StarAnimationState();
  @override
  StarAnimationState createState() => StarAnimationState();

  final bool isCorrectAns;
  final int index;
}

class StarAnimationState extends AppScreenState<StarAnimation>
    with TickerProviderStateMixin {
  late bool _isCorrectAns;
  late int _index;
  late Offset _centerOffset;

  double starDimension = 250;

  late AnimationController _slideController;

  late Animation<Offset> _offsetAnimation;

  QuizController? _gamePlayController = Get.find<QuizController>();

  late Offset cardBoxPosition;
  late Size cardBoxSize;

  late SMITrigger _playYellowStar;
  late SMITrigger _playBlueStar;

  void _playBlueStarAnimation() => _playBlueStar.fire();
  void _playYellowStarAnimation() => _playYellowStar.fire();

  @override
  void initState() {
    super.initState();

    _isCorrectAns = widget.isCorrectAns;
    _centerOffset = const Offset(0.0, 0.0);
    _index = widget.index;

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 700),
      reverseDuration: const Duration(milliseconds: 0),
      vsync: this,
    )
      ..addListener(() {
        setState(() {});
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          Future.delayed(const Duration(milliseconds: 800)).then((value) {
            _slideController.reverse();
          });
        }
      });

    _offsetAnimation = Tween<Offset>(
      begin: _centerOffset,
      end: const Offset(0, 0),
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    initialize();
  }

  Future<void> initialize() async {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (mounted) {
        setState(() {
          starDimension =ScreenHelpers.isMobile ? 250 : 450;
          _centerOffset = Offset(
              (50.w) - (starDimension / 2), (50.h) - (starDimension / 2));
          _offsetAnimation = Tween<Offset>(
            begin: _centerOffset,
            end: const Offset(0, 0),
          ).animate(CurvedAnimation(
            parent: _slideController,
            curve: Curves.easeOutCubic,
          ));
        });
      }
    });
  }

  @override
  void didUpdateWidget(StarAnimation oldWidget) {
    // check is user has answered or the timer has finished
    if (_index != widget.index) {
      setState(() {
        _isCorrectAns = widget.isCorrectAns;
        _index = widget.index;
      });

      if (_index > 0) {
        showStarAnimation(_isCorrectAns);
      }
    }

    super.didUpdateWidget(oldWidget);
  }

  void _onRiveInit(Artboard artBoard, bool isCorrect) {
    final controller =
        StateMachineController.fromArtboard(artBoard, 'state_machine');
    artBoard.addController(controller!);
    if (!isCorrect) {
      _playBlueStar = controller.findInput<bool>('play') as SMITrigger;
    } else {
      _playYellowStar = controller.findInput<bool>('play') as SMITrigger;
    }
  }

  showStarAnimation(bool isCorrectAns) {
    playAnimation(isCorrectAns);

    Future.delayed(const Duration(milliseconds: 1250)).then((value) {
      if (mounted) {
        setState(() {
          _offsetAnimation = Tween<Offset>(
                  begin: _centerOffset, end: getStarPosition(isCorrectAns))
              .animate(CurvedAnimation(
            parent: _slideController,
            curve: Curves.easeOutCubic,
          ));
        });
        _slideController.forward();
      }
    });
  }

  playAnimation(bool isCorrectAns) {
    if (isCorrectAns) {
      _playYellowStarAnimation();
    } else {
      _playBlueStarAnimation();
    }
  }

  Offset getStarPosition(bool isCorrectAns) {
    GlobalKey _starKey = isCorrectAns
        ? _gamePlayController!.yellowStarKey
        : _gamePlayController!.blueStarKey;
    RenderBox _cardBox =
        _starKey.currentContext!.findRenderObject() as RenderBox;
    cardBoxSize = _cardBox.size;
    cardBoxPosition = _cardBox.localToGlobal(Offset.zero);

    return cardBoxPosition -
        Offset(starDimension / 2, starDimension / 2) +
        Offset(cardBoxSize.width / 2, cardBoxSize.height / 2);
  }

  @override
  void dispose() {
    _slideController.dispose();
    _gamePlayController = null; //.dispose();
    super.dispose();
  }

  @override
  Widget buildMobilePortraitLayout(
      BuildContext context, DeviceUtils deviceUtils) {
    return IgnorePointer(
      child: Transform.translate(
        offset: _offsetAnimation.value,
        child: SizedBox(
          height: starDimension,
          width: starDimension,
          child: Stack(
            children: [
              RiveAnimation.asset(
                RiveFiles.yellowStar,
                fit: BoxFit.cover,
                onInit: (artBoard) => _onRiveInit(artBoard, true),
              ),
              RiveAnimation.asset(
                RiveFiles.blueStar,
                fit: BoxFit.cover,
                onInit: (artBoard) => _onRiveInit(artBoard, false),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
