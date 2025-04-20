import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'student_list_response.g.dart';

@JsonSerializable()
class StudentListResponse extends Data {
  StudentListResponse({
    required this.data,
  });

  final List<StudentResponse> data;

  factory StudentListResponse.fromJson(json) {
    return _$StudentListResponseFromJson(json);
  }

  @override
  toJson() => _$StudentListResponseToJson(this);

  @override
  fromJson(dynamic json) => _$StudentListResponseFromJson(json);
}

// class StudentResponse extends Data {
//   StudentResponse({
//     required this.id,
//     required this.username,
//     required this.firstName,
//     required this.lastName,
//     this.email,
//     required this.gender,
//     this.birthday,
//     this.country,
//     this.phoneNumber,
//     required this.verified,
//     this.verificationToken,
//     required this.active,
//     required this.avatar,
//     required this.school,
//     required this.schoolId,
//     required this.homeroomId,
//     required this.passRate,
//     required this.completed,
//     required this.inProgress,
//     required this.averageGrade,
//   });
//   late final int id;
//   late final String username;
//   late final String firstName;
//   late final String lastName;
//   late final Null email;
//   late final String gender;
//   late final Null birthday;
//   late final Null country;
//   late final Null phoneNumber;
//   late final int verified;
//   late final Null verificationToken;
//   late final int active;
//   late final String avatar;
//   late final School school;
//   late final int schoolId;
//   late final int homeroomId;
//   late final int passRate;
//   late final int completed;
//   late final int inProgress;
//   late final int averageGrade;

//   StudentResponse.fromJson(Map<String, dynamic> json) {
//     fromJson(json);
//   }

//   Map<String, dynamic> toJson() {
//     final _data = <String, dynamic>{};
//     _data['id'] = id;
//     _data['username'] = username;
//     _data['firstName'] = firstName;
//     _data['lastName'] = lastName;
//     _data['email'] = email;
//     _data['gender'] = gender;
//     _data['birthday'] = birthday;
//     _data['country'] = country;
//     _data['phoneNumber'] = phoneNumber;
//     _data['verified'] = verified;
//     _data['verificationToken'] = verificationToken;
//     _data['active'] = active;
//     _data['avatar'] = avatar;
//     _data['school'] = school.toJson();
//     _data['schoolId'] = schoolId;
//     _data['homeroomId'] = homeroomId;
//     _data['passRate'] = passRate;
//     _data['completed'] = completed;
//     _data['inProgress'] = inProgress;
//     _data['averageGrade'] = averageGrade;
//     return _data;
//   }

//   @override
//   fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     username = json['username'];
//     firstName = json['firstName'];
//     lastName = json['lastName'];
//     email = null;
//     gender = json['gender'];
//     birthday = null;
//     country = null;
//     phoneNumber = null;
//     verified = json['verified'];
//     verificationToken = null;
//     active = json['active'];
//     avatar = json['avatar'];
//     school = School.fromJson(json['school']);
//     schoolId = json['schoolId'];
//     homeroomId = json['homeroomId'];
//     passRate = json['passRate'];
//     completed = json['completed'];
//     inProgress = json['inProgress'];
//     averageGrade = json['averageGrade'];
//   }
// }

// class School {
//   School({
//     required this.schId,
//     required this.schName,
//     required this.schCode,
//     required this.schType,
//     required this.schDate,
//     required this.schImage,
//     this.schCountry,
//     this.billing,
//     this.shippingAddress,
//     required this.pivot,
//     required this.logo,
//   });
//   late final int schId;
//   late final String schName;
//   late final String schCode;
//   late final int schType;
//   late final String schDate;
//   late final String schImage;
//   late final Null schCountry;
//   late final Null billing;
//   late final Null shippingAddress;
//   late final Pivot pivot;
//   late final String logo;

//   School.fromJson(Map<String, dynamic> json) {
//     schId = json['schId'];
//     schName = json['schName'];
//     schCode = json['schCode'];
//     schType = json['schType'];
//     schDate = json['schDate'];
//     schImage = json['schImage'];
//     schCountry = null;
//     billing = null;
//     shippingAddress = null;
//     pivot = Pivot.fromJson(json['pivot']);
//     logo = json['logo'];
//   }

//   Map<String, dynamic> toJson() {
//     final _data = <String, dynamic>{};
//     _data['schId'] = schId;
//     _data['schName'] = schName;
//     _data['schCode'] = schCode;
//     _data['schType'] = schType;
//     _data['schDate'] = schDate;
//     _data['schImage'] = schImage;
//     _data['schCountry'] = schCountry;
//     _data['billing'] = billing;
//     _data['shippingAddress'] = shippingAddress;
//     _data['pivot'] = pivot.toJson();
//     _data['logo'] = logo;
//     return _data;
//   }
// }

// class Pivot {
//   Pivot({
//     required this.userId,
//     required this.schoolId,
//   });
//   late final int userId;
//   late final int schoolId;

//   Pivot.fromJson(Map<String, dynamic> json) {
//     userId = json['userId'];
//     schoolId = json['schoolId'];
//   }

//   Map<String, dynamic> toJson() {
//     final _data = <String, dynamic>{};
//     _data['userId'] = userId;
//     _data['schoolId'] = schoolId;
//     return _data;
//   }
// }

// class Meta {
//   Meta({
//     required this.pagination,
//   });
//   late final Pagination pagination;

//   Meta.fromJson(Map<String, dynamic> json) {
//     pagination = Pagination.fromJson(json['pagination']);
//   }

//   Map<String, dynamic> toJson() {
//     final _data = <String, dynamic>{};
//     _data['pagination'] = pagination.toJson();
//     return _data;
//   }
// }

// class Pagination {
//   Pagination({
//     required this.page,
//     required this.perPage,
//     required this.total,
//     required this.totalPages,
//   });
//   late final int page;
//   late final int perPage;
//   late final int total;
//   late final int totalPages;

//   Pagination.fromJson(Map<String, dynamic> json) {
//     page = json['page'];
//     perPage = json['perPage'];
//     total = json['total'];
//     totalPages = json['totalPages'];
//   }

//   Map<String, dynamic> toJson() {
//     final _data = <String, dynamic>{};
//     _data['page'] = page;
//     _data['perPage'] = perPage;
//     _data['total'] = total;
//     _data['totalPages'] = totalPages;
//     return _data;
//   }
// }
