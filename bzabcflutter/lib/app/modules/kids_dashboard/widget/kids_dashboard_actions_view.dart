
import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:screen_layout/screen_layout.dart';

class KidsDashboardActionsView extends StatelessWidget {
  const KidsDashboardActionsView(
<<<<<<< HEAD
      {Key? key, required this.maxSize, required this.onTapItem})
      : super(key: key);
=======
      {super.key, required this.maxSize, required this.onTapItem});
>>>>>>> review

  final Size maxSize;
  final Function(KidsDashboardAction action) onTapItem;

  @override
  Widget build(BuildContext context) {
    return ScreenHelpers.isMobile ? _phoneLayout() : _tabletLayout();
  }

  Widget _phoneLayout() {
    final actions = <KidsDashboardAction>[
      KidsDashboardAction.home,
      KidsDashboardAction.qr,
      KidsDashboardAction.autoguide,
      KidsDashboardAction.messages,
      KidsDashboardAction.courses,
      KidsDashboardAction.stop
    ];

    return Container(
      alignment: Alignment.center,
      width: maxSize.width,
      height: maxSize.height,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 4.44.h,
          mainAxisSpacing: 4.44.h,
        ),
        itemCount: actions.length,
        itemBuilder: (context, index) => GestureDetector(
          child: _riveWidget(actions[index]),
        ),
      ),
    );
  }

  Widget _tabletLayout() {
    final actions = <KidsDashboardAction>[
      KidsDashboardAction.home,
      KidsDashboardAction.autoguide,
      KidsDashboardAction.courses,
      KidsDashboardAction.qr,
      KidsDashboardAction.messages,
      KidsDashboardAction.stop
    ];
    final riveButtons = List.generate(actions.length, (index) {
      return _riveWidget(actions[index]);
    });

    return Container(
      //padding: EdgeInsets.symmetric(horizontal: 7.h),
      padding:
          EdgeInsets.only(left: 7.h, top: maxSize.height * 0.2, right: 7.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: riveButtons,
      ),
    );
  }

  Widget _riveWidget(KidsDashboardAction action) {
    return GestureDetector(
      child: SizedBox(
        height: ScreenHelpers.isTablet ? 12.h : double.maxFinite,
        width: ScreenHelpers.isTablet ? 17.h : double.maxFinite,
        child: RiveAnimation.asset(
          'assets/rive/icons/${action.riveIcon}.riv',
          fit: BoxFit.contain,
          onInit: (Artboard artboard) {
            final menuBtnCtrl = StateMachineController.fromArtboard(
                artboard, action.stateMachine);
            artboard.addController(menuBtnCtrl!);

            final reportTrigger =
                menuBtnCtrl.findInput<bool>('trigger_icon') as SMITrigger;
            reportTrigger.fire();
          },
        ),
      ),
      onTap: () {
        onTapItem(action);
      },
    );
  }
}

enum KidsDashboardAction { home, autoguide, courses, qr, messages, stop }

extension KidsDashboardActionExtension on KidsDashboardAction {
  String get riveIcon {
    switch (this) {
      case KidsDashboardAction.home:
        return 'home-icon-learners';
      case KidsDashboardAction.autoguide:
        return 'autoguide-icon-learners';
      case KidsDashboardAction.courses:
        return 'course-icon-learners';
      case KidsDashboardAction.qr:
        return 'qr-icon-learners';
      case KidsDashboardAction.messages:
        return 'messages-icons-leaners';
      case KidsDashboardAction.stop:
        return 'stop-icon-learners';
    }
  }

  String get stateMachine {
    switch (this) {
      case KidsDashboardAction.home:
        return 'state_machine_home';
      case KidsDashboardAction.autoguide:
        return 'state_machine_autoguide';
      case KidsDashboardAction.courses:
        return 'state_machine_coursemenu';
      case KidsDashboardAction.qr:
        return 'state_machine_qr';
      case KidsDashboardAction.messages:
        return 'state_machine_messages';
      case KidsDashboardAction.stop:
        return 'state_machine_stop';
    }
  }
}
