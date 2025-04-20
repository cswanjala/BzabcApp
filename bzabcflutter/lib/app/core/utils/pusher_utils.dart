import 'package:bzabcflutter/app/data/local/preference/preference_manager.dart';
import 'package:bzabcflutter/app/data/local/preference/preference_manager_impl.dart';
import 'package:bzabcflutter/app/network/dio_provider.dart';
import 'package:bzabcflutter/flavors/build_config.dart';
import 'package:flutter/foundation.dart';

import 'package:get/get.dart';
import 'package:pusher_client_fixed/pusher_client_fixed.dart';

class PusherUtils extends GetxService {
  static final String pusherAPI = BuildConfig.instance.config.pusherAPI;
  static final String pusherCluster = BuildConfig.instance.config.pusherCluster;
  // PusherChannelsFlutter pusher = PusherChannelsFlutter.getInstance();
  // Rx<PusherEvent?> privateMessagesEvent = null.obs;
  List<String> activeConnections = [];
  List<Map<String, dynamic>> activeChannel = [];
  RxString newMessage = '{}'.obs;
  RxString deleteMessage = '{}'.obs;

  PusherClient? pusher;

  Future<PusherUtils> init() async {
    var pusherEndpoint = "${DioProvider.baseUrl}/broadcasting/auth";
    var token = '';
    final PreferenceManager _localStorage =
        Get.put(PreferenceManagerImpl(), tag: (PreferenceManager).toString());
    if (await _localStorage.containsKey(key: 'token')) {
      token = await _localStorage.secureStorageRead(key: "token");

      printInfo(info: token);
    }

    try {
      PusherOptions options = PusherOptions(
        host: 'bzabc.tv',
        cluster: pusherCluster,
        encrypted: false,
        auth: PusherAuth(
          pusherEndpoint,
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      pusher = PusherClient(
        pusherAPI,
        options,
        autoConnect: true,
      );

      pusher?.connect();

      pusher?.onConnectionStateChange((state) {
        if (kDebugMode) {
          print(
            "PUSHER previousState: ${state?.previousState}, currentState: ${state?.currentState}");
        }
      });

      pusher?.onConnectionError((error) {
        if (kDebugMode) {
          print("PUSHER error: ${error?.message}");
        }
      });

    } catch (e) {
      if (kDebugMode) {
        print("PUSHER ERROR: ${e.toString()}");
      }
    }

    return this;
  }

  Future<Channel?> subscribeEvent(String _channelName) async {
    if (kDebugMode) {
      print(_channelName);
    }
    if (activeChannel
            .indexWhere((element) => element["channelName"] == _channelName) !=
        -1) {
      Map<String, dynamic> activeFromChannel = activeChannel
          .firstWhere((element) => element["channelName"] == _channelName);

      var pusherChannel = activeFromChannel["channelObject"] as Channel;
      if (kDebugMode) {
        print('_channelName to ping $_channelName');
      }
      listenToMessages(pusherChannel);

      return pusherChannel;
    }

    Channel? pusherChannel = pusher?.subscribe(_channelName);

    // activeChannel.add({_channelName: pusherChannel});
    activeChannel
        .add({'channelName': _channelName, 'channelObject': pusherChannel});
    // {"event":"pusher:ping","data":{}}

    pusherChannel?.bind("pusher:subscription_succeeded", (PusherEvent? event) {
      // channel.trigger("client-istyping", {"name": "Bob"});
      if (kDebugMode) {
        print('PUSHER:: ${event?.toJson()}');
      }
    });

    listenToMessages(pusherChannel);

    return pusherChannel;
  }

  void listenToMessages(Channel? channel) {
    channel?.bind("message.created", (event) {
      if (kDebugMode) {
        print("DATA GOTTEN::: ${event?.data}");
      }

      newMessage.value = event?.data ?? "{}";
    });

    channel?.bind("message.removed", (event) {
      if (kDebugMode) {
        print("DATA TO DELETE::: ${event?.data}");
      }
      deleteMessage.value = event?.data ?? "{}";
    });
  }

  void onConnectionStateChange(dynamic currentState, dynamic previousState) {
    if (kDebugMode) {
      print("PUSHER Connection: $currentState");
    }
  }

  void onError(String message, int? code, dynamic e) {
    if (kDebugMode) {
      print("PUSHER onError: $message code: $code exception: $e");
    }
  }

  void onEvent(PusherEvent event) {
    // pusher.trigger(event);
    // privateMessagesEvent.value = event;
    if (kDebugMode) {
      print("PUSHER onEvent: $event");
    }
  }

  void onSubscriptionSucceeded(String channelName, dynamic data) {
    if (kDebugMode) {
      print("PUSHER onSubscriptionSucceeded: $channelName data: $data");
    }
    activeConnections.addIf(
      !activeConnections.contains(channelName),
      channelName,
    );
    // final me = pusher.getChannel(channelName)?.me;
    // print("Me: $me");
  }

  void onSubscriptionError(String message, dynamic e) {
    if (kDebugMode) {
      print("PUSHER onSubscriptionError: $message Exception: $e");
    }
  }

  void onDecryptionFailure(String event, String reason) {
    if (kDebugMode) {
      print("PUSHER onDecryptionFailure: $event reason: $reason");
    }
  }

  void onSubscriptionCount(String channelName, int subscriptionCount) {
    if (kDebugMode) {
      print(
        "PUSHER onSubscriptionCount: $channelName subscriptionCount: $subscriptionCount");
    }
  }

  @override
  void onClose() {
    pusher?.disconnect();
    if (kDebugMode) {
      print('PUSHER HAS CLOSED OOOOO');
    }

    super.onClose();
  }
}
