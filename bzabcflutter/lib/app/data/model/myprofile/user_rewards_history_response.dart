import 'package:bzabcflutter/app/core/model/base_response.dart';

class UserRewardsHistoryResponse extends Data {
  UserRewardsHistoryResponse({
    required this.items,
  });

  final List<UserRewardHistory> items;

  factory UserRewardsHistoryResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as List<dynamic>;
    final items = data.map((e) => UserRewardHistory.fromJson(e)).toList();
    return UserRewardsHistoryResponse(items: items);
  }

  @override
  fromJson(Map<String, dynamic> json) =>
      UserRewardsHistoryResponse.fromJson(json);

  @override
  toJson() {
<<<<<<< HEAD
    // 
=======
    // : implement toJson
>>>>>>> review
    throw UnimplementedError();
  }
}

class UserRewardHistory {
  final int studentId;
  final int amount;
  final int bzPoints;
  final int walletPoints;
  final int lifetimePoints;
  final String notes;
  final String date;

  static UserRewardHistory fromJson(Map<String, dynamic> json) {
    final studentId = json['studentId'] as int;
    final amount = json['amount'] as int;
    final bzPoints = json['bzPoints'] as int;
    final walletPoints = json['walletPoints'] as int;
    final lifetimePoints = json['lifetimePoints'] as int;
    final notes = json['notes'] as String;
    final date = json['date'] as String;

    return UserRewardHistory(
        studentId: studentId,
        amount: amount,
        bzPoints: bzPoints,
        walletPoints: walletPoints,
        lifetimePoints: lifetimePoints,
        notes: notes,
        date: date);
  }

  UserRewardHistory(
      {required this.studentId,
      required this.amount,
      required this.bzPoints,
      required this.walletPoints,
      required this.lifetimePoints,
      required this.notes,
      required this.date});
}
