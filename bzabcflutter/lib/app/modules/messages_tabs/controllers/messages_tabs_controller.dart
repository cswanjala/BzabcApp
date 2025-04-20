
import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/core/base/paging_controller.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/core/values/theme_color.dart';
import 'package:bzabcflutter/app/core/widget/message_ui_state.dart';
import 'package:bzabcflutter/app/data/model/messages/get_messages_response.dart';
import 'package:bzabcflutter/app/data/model/messages/group_chats_response.dart';
import 'package:bzabcflutter/app/data/model/messages/private_chat_response.dart';
import 'package:bzabcflutter/app/data/model/messages/unread_messages_count_response.dart';
import 'package:bzabcflutter/app/data/repository/messages_repository/messages_repository.dart';
import 'package:bzabcflutter/app/modules/learners/widget/child_image_name_school_container.dart';
import 'package:bzabcflutter/app/modules/messages_alert/controllers/messages_alert_controller.dart';
import 'package:bzabcflutter/app/modules/messages_alert/views/messages_alert_home.dart';
import 'package:bzabcflutter/app/modules/messages_annoucement/controllers/messages_annoucement_controller.dart';
import 'package:bzabcflutter/app/modules/messages_annoucement/views/messages_annoucement_home.dart';
import 'package:bzabcflutter/app/modules/messages_assignment/controllers/messages_assignment_controller.dart';
import 'package:bzabcflutter/app/modules/messages_assignment/views/messages_assignment_home.dart';
import 'package:bzabcflutter/app/modules/messages_chat/controllers/messages_chat_controller.dart';
import 'package:bzabcflutter/app/modules/messages_chat/views/messages_chat_home.dart';
import 'package:bzabcflutter/app/modules/messages_dashboard/views/messages_dashboard_home.dart';
import 'package:bzabcflutter/app/modules/messages_group_chat/controllers/messages_group_chat_controller.dart';
import 'package:bzabcflutter/app/modules/messages_group_chat/views/messages_group_chat_home.dart';
import 'package:bzabcflutter/app/network/exceptions/base_api_exception.dart';
import 'package:expansion_tile_card/expansion_tile_card.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screen_layout/screen_layout.dart';

class MessagesTabsController extends BaseController
    with GetSingleTickerProviderStateMixin {
  bool allowDiscussionValue = true;
  var openedIndexArrow = [0].obs;
  var selectedIndex = 0.obs;
  RxMap<dynamic, dynamic> messageHighlights = {}.obs;
  RxMap<dynamic, dynamic> messageCounts = {}.obs;

  Rx<String> privateChatTypeId = ''.obs;
  Rx<String> groupChatTypeId = ''.obs;

  var tabViews = [].obs;

  Rx<MessageUIState> messageUIState = MessageUIState.loading.obs;

  void inOpenedIndexArrow(newval) {
    if (openedIndexArrow.contains(newval)) {
      openedIndexArrow.remove(newval);
    } else {
      openedIndexArrow.add(newval);
    }
  }

  bool isMobile = ScreenHelpers.isMobile;
  var zeroCount = 0.obs;
  var assignmentCount = 0.obs;
  var alertsCount = 0.obs;
  var announcementCount = 0.obs;
  var groupChatCount = 0.obs;
  var privateCount = 0.obs;
  var isMenuReady = false.obs;

  var groupChatRooms = [].obs;
  var privateChatRooms = [].obs;
  var assignmentRooms = [].obs;
  var alertRooms = [].obs;
  var announcementRooms = [].obs;

  TabController? tabController;

  late final MessagesRepository _messagesRepository =
      Get.find(tag: (MessagesRepository).toString());
  final pagingController = PagingController();

  List<GlobalKey<ExpansionTileCardState>> globalKey = [
    GlobalKey(),
    GlobalKey(),
    GlobalKey(),
    GlobalKey(),
    GlobalKey()
  ];

  List<Color> iconColors = [
    ThemeColor.sortPurpleColor,
    ThemeColor.skyBlueLightColor,
    const Color(0xFFC9E2A3),
    ThemeColor.redColor.withOpacity(.4),
    const Color(0xFFEFD5A4),
  ];

  List<Color> notificationColor = [
    ThemeColor.purpleColor,
    ThemeColor.skyBlueColor,
    ThemeColor.greenColor,
    ThemeColor.redColor,
    ThemeColor.orangeColor,
    ThemeColor.whiteColor,
  ];

  late List<RxInt> notificationNumber = [
    groupChatCount,
    privateCount,
    assignmentCount,
    alertsCount,
    announcementCount,
    0.obs
  ];

  List<bool> isExpandable = [true, true, false, true, true, false];

  var appBarTitleText = 'Messages Dashboard'.obs;
  late Map<String, Widget> iconScreenMap = {
    'group-messages.svg': MessagesGroupChatHome(
      groupTypeId: groupChatTypeId.value,
    ),
    'message-DM.svg': MessagesChatHome(
      chatTypeId: privateChatTypeId.value,
    ),
    'assignments.svg': MessagesAssignmentHome(),
    'alert_messages.svg': MessagesAlertHome(),
    'annoucement.svg': MessagesAnnoucementHome(),
    'addnew': MessagesAnnoucementHome(),
  };

  Map<String, String> smhighlights = {
    'messaging_group_up_highlight': 'SM_Group_highlight',
    'messaging_dm_up_highlight': 'SM_DM_highlight',
    'messaging_assignment_highlight': 'SM_assign_highlight',
    'messaging_alert_highlight': 'SM_alert_highlight',
    'messaging_announcement_highlight': 'SM_annouce_highlight',
    'add': 'nil'
  };

  String stateMachineFromIcon(String icon) {
    return smhighlights[icon] ?? "";
  }

  getAppBarTitleText(var className) {
    switch (className.runtimeType) {
      case MessagesDashboardHome:
        return "Messages Dashboard";
      case MessagesGroupChatHome:
        return "Messages Group Chat";
      case MessagesChatHome:
        return "Messages Chat";
      case MessagesAssignmentHome:
        return "Messages Assignment";
      case MessagesAlertHome:
        return "Messages Alert";
      case MessagesAnnoucementHome:
        return "Messages AnnoucementHome";
      default:
        return "Messages Dashboard";
    }
  }

  int getTabViewIndex(int indexNum) {
    int totalTabNum = tabViews.length;

    switch (indexNum) {
      // (index == 2 || index == 3 || index == 4)
      case 2:
        return totalTabNum - 3;
      case 3:
        return totalTabNum - 2;
      case 4:
        return totalTabNum - 1;
      default:
        return 0;
    }
  }

  @override
  void onInit() async {
    super.onInit();
    ever(pusherCtrl.newMessage,
        (String event) => getUnreadMessagesCountOnly(event));

    showBaseWidgets.value = false;
    getUnreadMessagesCount();
    super.onInit();
  }

  @override
  void onHidden() {}

<<<<<<< HEAD
=======
  @override
  void onReady() {
    // channel?.bind("message.created", (event) {
    //   print('Retrieve DATA: ${event?.data}');
>>>>>>> review


  void getUnreadMessagesCountOnly(event) async {
    //   print(eventData.chatId == privateChatId);
    //   print(eventData["chatId"]);
    //   print(eventData.body);

    var unreadService = _messagesRepository.getCountOfUnreadMessages();
    callDataService(unreadService, onSuccess: _handleUnreadCountFetchSuccess,
        onError: (e) {
      if (e is BaseApiException) {
        showMessage(e.message);
      }
    });
  }

  void getUnreadMessagesCount() async {
    if (!pagingController.canLoadNextPage()) return;

    pagingController.isLoadingPage = true;

    await getGroupChatRooms();
    await getPrivateChatRooms();
    // await getAssignments();
    // await getAlerts();
    // await getAnnouncements();

    var unreadService = _messagesRepository.getCountOfUnreadMessages();
    callDataService(
      unreadService,
      onSuccess: _handleUnreadCountFetchSuccess,
      onError: (e) {
        if (e is BaseApiException) {
          showMessage(e.message);
        }
      },
    );

    if (groupChatRooms.isNotEmpty && privateChatRooms.isNotEmpty) {
      pagingController.isLoadingPage = false;
    }
  }

  void _handleUnreadCountFetchSuccess(
      BaseResponse<UnreadMessagesResponse> response) async {
    for (var element in response.data.data) {
        switch (element.type) {
          case "alerts":
            alertsCount.value = element.count;
            break;
          case "announcements":
            announcementCount.value = element.count;
            break;
          case "assignments":
            assignmentCount.value = element.count;
            break;
          case "chats":
            privateCount.value = element.countPrivate!;
            groupChatCount.value = element.countGroup!;
            break;
        }
      }
  }

  forwardActionToPage(int index, dynamic page) {
    appBarTitleText.value = getAppBarTitleText(page);

    tabController!.animateTo(index,
        duration: const Duration(microseconds: 60), curve: Curves.ease);
    selectedIndex.value = index;
  }

  getGroupChatRooms() async {
    var _chatRoomsService = _messagesRepository.getAllGroupMessages();

    await callDataService(
      _chatRoomsService,
      onSuccess: (BaseResponse<GroupChatsResponse> rooms) {
        for (int i = 0; i < rooms.data.data.length; i++) {
          final room = rooms.data.data[i];
          if (i == 0) {
            Get.delete<MessagesGroupChatController>();
            Get.lazyPut<MessagesGroupChatController>(() =>
                MessagesGroupChatController(
                    groupChatId: room.chatId, groupName: room.name));
          }
          tabViews.add(MessagesGroupChatHome(
            groupTypeId: room.chatId,
            groupName: room.name,
          ));
          groupChatRooms.add(room);
        }

        // rooms.data.data.forEach((room) {
        //   tabViews.add(MessagesGroupChatHome(
        //     groupTypeId: room.chatId,
        //     groupName: room.name,
        //   ));
        //   groupChatRooms.add(room);
        // });
      },
      onError: (e) {
<<<<<<< HEAD
        if (kDebugMode) {
          print('======= onError  room $e =====================');
        }
=======
>>>>>>> review
      },
    );
  }

  getPrivateChatRooms() async {
    var _chatRoomsService = _messagesRepository.getPrivateChats();

    await callDataService(
      _chatRoomsService,
      onSuccess: (BaseResponse<PrivateChatsResponse> rooms) {
        for (int i = 0; i < rooms.data.data.length; i++) {
          final room = rooms.data.data[i];
          if (i == 0) {
            Get.delete<MessagesChatController>();
            Get.lazyPut<MessagesChatController>(
              () => MessagesChatController(privateChatId: room.chatId),
            );
          }
          tabViews.add(MessagesChatHome(
            chatTypeId: room.chatId,
          ));
          privateChatRooms.add(room);
        }

        tabViews.add(MessagesAssignmentHome());
<<<<<<< HEAD

        tabViews.add(MessagesAlertHome());

=======
        tabViews.add(MessagesAlertHome());
>>>>>>> review

        tabViews.add(MessagesAnnoucementHome());

        tabController = TabController(vsync: this, length: tabViews.length);
        messageUIState.value = MessageUIState.ready;
        // tabViews.add(MessagesAssignmentHome());
      },
      onError: (e) {
<<<<<<< HEAD
        if (kDebugMode) {
          print('======= onError  room $e =====================');
        }
=======
>>>>>>> review

        showToast('Server down');
      },
    );
  }

  getAssignments() async {
    var _assignmentObj =
        _messagesRepository.getAllEvents(filterType: 'assignment');

    await callDataService(
      _assignmentObj,
      onSuccess: (BaseResponse<GetMessagesResponse> rooms) {
        // print('Rooms Assignment ${rooms.toJson()}');
        for (int i = 0; i < rooms.data.data.length; i++) {
          final room = rooms.data.data[i];
          // print(room.toJson());
          if (i == 0) {
            Get.delete<MessagesAssignmentController>();
            Get.lazyPut<MessagesAssignmentController>(
                () => MessagesAssignmentController());
          }
          // tabViews.add(MessagesChatHome(
          //   chatTypeId: '${room.id}',
          // ));
          tabViews.add(MessagesAssignmentHome());
          assignmentRooms.add(room);
        }

        // tabViews.add(MessagesAlertHome());

        // tabViews.add(MessagesAnnoucementHome());
        // tabController = TabController(vsync: this, length: tabViews.length);
        // messageUIState.value = MessageUIState.READY;
      },
      onError: (e) {
<<<<<<< HEAD
        if (kDebugMode) {
          print('======= onError  room $e =====================');
        }
=======
>>>>>>> review

        showToast('Server down');
      },
    );
  }

  getAlerts() async {
    var _alertObj = _messagesRepository.getAllEvents(filterType: 'alert');
    await callDataService(
      _alertObj,
      onSuccess: (BaseResponse<GetMessagesResponse> rooms) {
        // print('Rooms Assignment ${rooms.toJson()}');
        for (int i = 0; i < rooms.data.data.length; i++) {
          final room = rooms.data.data[i];
          // print(room.toJson());
          if (i == 0) {
            Get.delete<MessagesAlertController>();
            Get.lazyPut<MessagesAlertController>(
                () => MessagesAlertController());
          }
          // tabViews.add(MessagesChatHome(
          //   chatTypeId: '${room.id}',
          // ));
          tabViews.add(MessagesAlertHome());
          alertRooms.add(room);
        }
      },
      onError: (e) {
<<<<<<< HEAD
        if (kDebugMode) {
          print('======= onError  room $e =====================');
        }
=======
>>>>>>> review

        showToast('Server down');
      },
    );
  }

  getAnnouncements() async {
    var _announceObj =
        _messagesRepository.getAllEvents(filterType: 'announcement');
    await callDataService(
      _announceObj,
      onSuccess: (BaseResponse<GetMessagesResponse> rooms) {
        // print('Rooms Assignment ${rooms.toJson()}');
        for (int i = 0; i < rooms.data.data.length; i++) {
          final room = rooms.data.data[i];
          // print(room.toJson());
          if (i == 0) {
            Get.delete<MessagesAnnoucementController>();
            Get.lazyPut<MessagesAnnoucementController>(
                () => MessagesAnnoucementController());
          }
          // tabViews.add(MessagesChatHome(
          //   chatTypeId: '${room.id}',
          // ));
          tabViews.add(MessagesAnnoucementHome());
          announcementRooms.add(room);
        }

        tabController = TabController(vsync: this, length: tabViews.length);
        messageUIState.value = MessageUIState.ready;
      },
      onError: (e) {
<<<<<<< HEAD
        if (kDebugMode) {
          print('======= onError  room $e =====================');
        }
=======
>>>>>>> review

        showToast('Server down');
      },
    );
  }

  @override
  void dispose() {
    tabController!.dispose();
    super.dispose();
  }

  @override
  void onClose() {
    tabController?.dispose();
    openedIndexArrow.close();
    selectedIndex.close();
    privateChatTypeId.close();
    groupChatTypeId.close();
    tabViews.close();
    zeroCount.close();
    assignmentCount.close();
    alertsCount.close();
    announcementCount.close();
    groupChatCount.close();
    privateCount.close();
    groupChatRooms.close();
    privateChatRooms.close();
    appBarTitleText.close();
    super.onClose();
  }
}
