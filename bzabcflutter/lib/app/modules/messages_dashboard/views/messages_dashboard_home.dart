import 'package:bzabcflutter/app/core/base/base_view.dart';
import 'package:bzabcflutter/app/core/values/app_colors.dart';
import 'package:bzabcflutter/app/core/values/app_strings.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/values/theme_text.dart';
import 'package:bzabcflutter/app/modules/messages_dashboard/controllers/messages_dashboard_controller.dart';
import 'package:bzabcflutter/app/modules/messages_dashboard/widgets/messages_header.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

class MessagesDashboardHome extends BaseView<MessagesDashboardController> {
  MessagesDashboardHome({super.key});

  @override
  Widget body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          child: rightDisplayContainer(context),
        ),
      ],
    );
  }

  Widget rightDisplayContainer(BuildContext context) {
    return Container(
      color: AppColors.offWhiteBgChatMain,
      padding: const EdgeInsets.only(
        left: 17,
        right: 40,
        top: 10,
      ),
      // height: double.infinity,
      // width: double.infinity,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MessagesHeader(
              child: ThemeText.headingOne(
                AppStrings.newMessages.tr,
                color: Colors.black,
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),
            buildChatContainer(
              username: 'Star H,',
              groupName: 'Group Name 1',
              time: '9:30 01.10.22',
              message:
                  'Hellow Blair, Mamta has pushed her changes today, after merging them i think it will take 1-2 hours more to make a build',
              image: 'child.png',
              color: ThemeColor.purpleColor,
            ),
            buildChatContainer(
              username: 'Blair Z,',
              groupName: 'Group Name 1',
              time: '9:30 01.10.22',
              message: 'Nice work. Keep it up.',
              image: 'teachers.jpg',
              color: ThemeColor.skyBlueColor,
              noOfMoreMsgs: 2,
            ),
            buildChatContainer(
              username: 'Blair Z,',
              groupName: 'Group Name 2',
              time: '9:30 01.10.22',
              message:
                  'Has anyone seen my ruler? Weird, i though i left if right here...',
              image: 'child.png',
              color: ThemeColor.greenColor,
            ),
            buildChatContainer(
              username: 'Blair Z,',
              groupName: 'Group Name 1',
              time: '9:30 01.10.22',
              message: 'Nice work. Keep it up.',
              image: 'teachers.jpg',
              color: ThemeColor.redColor,
            ),
            buildChatContainer(
              username: 'Blair Z,',
              groupName: 'Group Name 1',
              time: '9:30 01.10.22',
              message:
                  'Has anyone seen my ruler? Weird, i though i left if right here...',
              image: 'child.png',
              color: ThemeColor.orangeColor,
            ),
            const SizedBox(height: 30)
          ],
        ),
      ),
    );
  }

  Widget buildChatContainer(
      {required String username,
      required String groupName,
      required String time,
      required String message,
      required String image,
      required Color color,
      int? noOfMoreMsgs = 0}) {
    return Container(
      margin: const EdgeInsets.only(top: 20, bottom: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(8),
                  ),
                  border: Border.all(color: color, width: 3),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(8),
                  ),
                  child: Image.asset(
                    'assets/images/$image',
                    height: 38,
                    width: 38,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          username,
                          style: const TextStyle(
                            color: AppColors.tableBlackColor,
                            fontSize: 14,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Text(
                          groupName,
                          style: const TextStyle(
                            color: AppColors.tableBlackColor,
                            fontSize: 12,
                            fontFamily: 'Arial',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          time,
                          style: const TextStyle(
                            color: AppColors.tableBlackColor,
                            fontSize: 10,
                            fontFamily: 'Arial',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        message,
                        style: const TextStyle(
                          color: AppColors.tableBlackColor,
                          fontSize: 14,
                          fontFamily: 'Arial',
                        ),
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: noOfMoreMsgs != 0 ? 9 : 0),
          noOfMoreMsgs != 0
              ? Text(
                  '… and 2 more',
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontFamily: 'Arial',
                    fontWeight: FontWeight.w700,
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}
