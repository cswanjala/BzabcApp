import 'package:bzabcflutter/app/modules/game_questions/controllers/game_questions_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';

class StarAnimationNew extends StatefulWidget {
  const StarAnimationNew({
    super.key,
    required this.isCorrectAns,
    this.index,
  });

  beginAnimation() => StarAnimationNewState();
  @override
  StarAnimationNewState createState() => StarAnimationNewState();

  final bool isCorrectAns;
  final int? index;
}

class StarAnimationNewState extends State<StarAnimationNew>
    with TickerProviderStateMixin {
  bool? _isCorrectAns;
  int? _index;
  Offset? _centerOffset;

  double starDimension = 250;

  // late AnimationController _scaleController;
  // late Animation<double> _scaleAnimation;

  final GamePlayController _gamePlayController = Get.put(GamePlayController());

  late AnimationController _slideController;
  late Animation<Offset> _offsetAnimation;

<<<<<<< HEAD
  // final Offset _offset = const Offset(0.2, 0.6);
=======
>>>>>>> review
  Offset? cardBoxPosition;
  Size? cardBoxSize;

  SMITrigger? _playYellowStar;
  SMITrigger? _playBlueStar;

  void _playBlueStarAnimation() => _playBlueStar?.fire();
  void _playYellowStarAnimation() => _playYellowStar?.fire();

  @override
  void initState() {
    super.initState();

    _isCorrectAns = widget.isCorrectAns;
    starDimension = ScreenHelpers.isMobile ? 250 : 450;
    _centerOffset = Offset(
        (100.w / 2) - (starDimension / 2), (100.h / 2) - (starDimension / 2));

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 700),
      reverseDuration: const Duration(milliseconds: 0),
      vsync: this,
    );

    _offsetAnimation = Tween<Offset>(
      begin: _centerOffset,
      end: const Offset(0, 0),
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ))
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
  }

  @override
  void didUpdateWidget(StarAnimationNew oldWidget) {
    // check is user has answered or the timer has finished
    if (_index != widget.index) {
      setState(() {
        _isCorrectAns = widget.isCorrectAns;
        _index = widget.index;
      });

      if (_index! > 1) {
        showStarAnimation(_isCorrectAns!);
      }
    }

    super.didUpdateWidget(oldWidget);
  }

  void _onRiveInit(Artboard artboard, bool isCorrect) {
    final controller =
        StateMachineController.fromArtboard(artboard, 'state_machine');
    artboard.addController(controller!);
    if (!isCorrect) {
      _playBlueStar = controller.findInput<bool>('play') as SMITrigger;
    } else {
      _playYellowStar = controller.findInput<bool>('play') as SMITrigger;
    }
  }

  showStarAnimation(bool isCorrectAns) {
    playAnimation(isCorrectAns);

    Future.delayed(const Duration(milliseconds: 1250)).then((value) {
      setState(() {
        _offsetAnimation = Tween<Offset>(
                begin: _centerOffset, end: getStarPosition(isCorrectAns))
            .animate(CurvedAnimation(
          parent: _slideController,
          curve: Curves.easeOutCubic,
        ));
      });

      _slideController.forward();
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
        ? _gamePlayController.yellowStarKey
        : _gamePlayController.blueStarKey;
    RenderBox _cardBox =
        _starKey.currentContext!.findRenderObject() as RenderBox;
    cardBoxSize = _cardBox.size;
    cardBoxPosition = _cardBox.localToGlobal(Offset.zero);

    return cardBoxPosition! -
        Offset(starDimension / 2, starDimension / 2) +
        Offset(cardBoxSize!.width / 2, cardBoxSize!.height / 2);
  }

  @override
  void dispose() {
    super.dispose();
    _slideController.dispose();
  }

  //========================

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Transform.translate(
        offset: _offsetAnimation.value,
        child: SizedBox(
          height: starDimension,
          width: starDimension,
          child: Stack(
            children: [
              RiveAnimation.asset(
                'assets/rive/star_animation/star_yellow_animation.riv',
                fit: BoxFit.cover,
                onInit: (artboard) => _onRiveInit(artboard, true),
              ),
              RiveAnimation.asset(
                'assets/rive/star_animation/star_blue_animation.riv',
                fit: BoxFit.cover,
                onInit: (artboard) => _onRiveInit(artboard, false),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
