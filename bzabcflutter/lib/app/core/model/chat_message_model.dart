import 'package:bzabcflutter/app/core/model/chat_user_model.dart';

class ChatMessage {
  final ChatUser sender;
  final String
      time; // Would usually be type DateTime or Firebase Timestamp in production apps
  final String text;
  final bool unread;

  ChatMessage({
    required this.sender,
    required this.time,
    required this.text,
    required this.unread,
  });
}

// EXAMPLE CHATS ON HOME SCREEN
List<ChatMessage> chats = [
  ChatMessage(
    sender: ironMan,
    time: '2020-8-11 5:30 PM',
    text: 'Hey dude! Even dead I\'m the hero. Love you 3000 guys.',
    unread: true,
  ),
  ChatMessage(
    sender: captainAmerica,
    time: '2021-8-15 4:30 PM',
    text: 'Hey, how\'s it going? What did you do today?',
    unread: true,
  ),
  ChatMessage(
    sender: blackWindow,
    time: '2022-1-2 3:30 PM',
    text: 'WOW! this soul world is amazing, but miss you guys.',
    unread: false,
  ),
  ChatMessage(
    sender: spiderMan,
    time: '2020-2-15 2:30 PM',
    text: 'I\'m exposed now. Please help me to hide my identity.',
    unread: true,
  ),
  ChatMessage(
    sender: hulk,
    time: '2020-5-18 1:30 PM',
    text: 'HULK SMASH!!',
    unread: false,
  ),
  ChatMessage(
    sender: thor,
    time: '2019-5-22 12:30 PM',
    text:
        'I\'m hitting gym bro. I\'m immune to mortal deseases. Are you coming?',
    unread: false,
  ),
  ChatMessage(
    sender: scarletWitch,
    time: '2017-8-11 11:30 AM',
    text: 'My twins are giving me headache. Give me some time please.',
    unread: false,
  ),
  ChatMessage(
    sender: captainMarvel,
    time: '2020-8-11 12:45 AM',
    text: 'You\'re always special to me nick! But you know my struggle.',
    unread: false,
  ),
];

// EXAMPLE MESSAGES IN CHAT SCREEN
List<ChatMessage> messages = [
  ChatMessage(
    sender: ironMan,
    time: '2019-5-22 5:30 PM',
    text: 'Hey dude! Event dead I\'m the hero. Love you 3000 guys.',
    unread: true,
  ),
  ChatMessage(
    sender: currentUser,
    time: '2019-5-22  4:30 PM',
    text: 'We could surely handle this mess much easily if you were here.',
    unread: true,
  ),
  ChatMessage(
    sender: ironMan,
    time: '2019-5-22 3:45 PM',
    text: 'Take care of peter. Give him all the protection & his aunt.',
    unread: true,
  ),
  ChatMessage(
    sender: ironMan,
    time: ' 2019-5-22 3:15 PM',
    text: 'I\'m always proud of her and blessed to have both of them.',
    unread: true,
  ),
  ChatMessage(
    sender: currentUser,
    time: ' 2019-5-22 2:30 PM',
    text:
        'But that spider kid is having some difficulties due his identity reveal by a blog called daily bugle.',
    unread: true,
  ),
  ChatMessage(
    sender: currentUser,
    time: ' 2019-5-22 2:30 PM',
    text:
        'Pepper & Morgan is fine. They\'re strong as you. Morgan is a very brave girl, one day she\'ll make you proud.',
    unread: true,
  ),
  ChatMessage(
    sender: currentUser,
    time: '2019-5-22 2:30 PM',
    text: 'Yes Tony!',
    unread: true,
  ),
  ChatMessage(
    sender: ironMan,
    time: '2019-5-22 2:00 PM',
    text: 'I hope my family is doing well.',
    unread: true,
  ),
];
