import 'package:bzabcflutter/app/data/model/checkout/checkout_billing_address_response.dart';
import 'package:bzabcflutter/app/data/model/checkout/latest_invoice_info_response.dart';
import 'package:bzabcflutter/app/data/model/countries/countries_response.dart';
import 'package:bzabcflutter/app/data/model/courses/course_response.dart';
import 'package:bzabcflutter/app/data/model/homerooms/assigned_students_response.dart';
import 'package:bzabcflutter/app/data/model/messages/get_messages_response.dart';
import 'package:bzabcflutter/app/data/model/messages/group_chats_response.dart';
import 'package:bzabcflutter/app/data/model/messages/message_as_read_response.dart';
import 'package:bzabcflutter/app/data/model/messages/message_by_type_response.dart';
import 'package:bzabcflutter/app/data/model/messages/messages_by_type.dart';
import 'package:bzabcflutter/app/data/model/messages/messages_response.dart';
import 'package:bzabcflutter/app/data/model/messages/new_message_response.dart';
import 'package:bzabcflutter/app/data/model/messages/private_chat_response.dart';
import 'package:bzabcflutter/app/data/model/messages/recipients_groups_response.dart';
import 'package:bzabcflutter/app/data/model/messages/unread_messages_count_response.dart';
import 'package:bzabcflutter/app/data/model/messages/update_message_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/school_settings_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/student_history_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_address_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_history_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_rates_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_response.dart';
import 'package:bzabcflutter/app/data/model/myprofile/user_rewards_transaction_response.dart';
import 'package:bzabcflutter/app/data/model/parents/parent_response.dart';
import 'package:bzabcflutter/app/data/model/parents/parents_list_response.dart';
import 'package:bzabcflutter/app/data/model/qrcode_result_response.dart';
import 'package:bzabcflutter/app/data/model/reports/Base_school_statistics_response.dart';
import 'package:bzabcflutter/app/data/model/reports/all_student_attempts_response.dart';
import 'package:bzabcflutter/app/data/model/reports/delete_parent_response.dart';
import 'package:bzabcflutter/app/data/model/reports/publisher_response.dart';
import 'package:bzabcflutter/app/data/model/store/add_to_card_response.dart';
import 'package:bzabcflutter/app/data/model/store/digital_store_items_response.dart';
import 'package:bzabcflutter/app/data/model/store/search_store_items_response.dart';
import 'package:bzabcflutter/app/data/model/classrooms/classroom_details_response.dart';
import 'package:bzabcflutter/app/data/model/classrooms/classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/homerooms/homerooms_response.dart';
import 'package:bzabcflutter/app/data/model/reports/schedule_response.dart';
import 'package:bzabcflutter/app/data/model/reports/successResponse.dart';
import 'package:bzabcflutter/app/data/model/store/shopping_card_info_response.dart';
import 'package:bzabcflutter/app/data/model/store/store_addtocard_response.dart';
import 'package:bzabcflutter/app/data/model/store/store_items_details_response.dart';
import 'package:bzabcflutter/app/data/model/store/store_items_response.dart';
import 'package:bzabcflutter/app/data/model/store/store_shopping_cards_response.dart';
import 'package:bzabcflutter/app/data/model/store/transaction_list_response.dart';
import 'package:bzabcflutter/app/data/model/store/unassigned_course_credits_response.dart';
import 'package:bzabcflutter/app/data/model/store/update_shoping_card_item_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/online_students.dart';
import 'package:bzabcflutter/app/data/model/reports/report_charts_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classroom_reports_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_classrooms_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_details_response.dart';
import 'package:bzabcflutter/app/data/model/student_courses/student_progress_response.dart';
import 'package:bzabcflutter/app/data/model/student_rewards/rewards_details_response.dart';
import 'package:bzabcflutter/app/data/model/student_rewards/student_reports_response.dart';
import 'package:bzabcflutter/app/data/model/student_rewards/student_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_delete_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_from_parent_list_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_info_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_list_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_report_details_response.dart';
import 'package:bzabcflutter/app/data/model/students/student_report_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollment_autoguide_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_response.dart';
import 'package:bzabcflutter/app/data/model/surveys/surveys_answer_response.dart';
import 'package:bzabcflutter/app/data/model/surveys/surveys_response.dart';
import 'package:bzabcflutter/app/data/model/surveys/surveys_result_response.dart';
import 'package:bzabcflutter/app/data/model/teachers/teacher_details_response.dart';
import 'package:bzabcflutter/app/data/model/teachers/teacher_list_students_report_response.dart';
import 'package:bzabcflutter/app/data/model/teachers/teachers_response.dart';
import 'package:bzabcflutter/app/data/model/token_response.dart';

class BaseResponse<D extends Data> {
  BaseResponse({
    required this.data,
    required this.meta,
  });
  late final D data;
  late final List<dynamic> meta;

  BaseResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] is List) {
      data = dataFromMap(json);
    } else {
      data = dataFromMap(json['data']);
    }
    // meta = metaFromMap(json['meta']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['data'] = data.toJson();
    _data['meta'] = meta;
    return _data;
  }

  dataFromMap(dynamic json) {
    switch (D) {
      case TokenResponse:
        return TokenResponse.fromJson(json);
      case UserResponse:
        return UserResponse.fromJson(json);
      case TeachersResponse:
        return TeachersResponse.fromJson(json);
      case SurveysResultResponse:
        return SurveysResultResponse.fromJson(json);
      case SurveysResponse:
        return SurveysResponse.fromJson(json);
      case SubscriptionsResponse:
        return SubscriptionsResponse.fromJson(json);
      case SubscriptionEnrollmentResponse:
        return SubscriptionEnrollmentResponse.fromJson(json);
      case StudentResponse:
        return StudentResponse.fromJson(json);
      case StudentReportsResponse:
        return StudentReportsResponse.fromJson(json);
      case StoreShoppingCardResponse:
        return StoreShoppingCardResponse.fromJson(json);
      case StoreItemsResponse:
        return StoreItemsResponse.fromJson(json);
      case StoreAddToCardResponse:
        return StoreAddToCardResponse.fromJson(json);
      case CurrentSchoolResponse:
        return CurrentSchoolResponse.fromJson(json);
      case SchedulesResponse:
        return SchedulesResponse.fromJson(json);
      case ReportsChartsResponse:
        return ReportsChartsResponse.fromJson(json);
      case OnlineStudentsResponse:
        return OnlineStudentsResponse.fromJson(json);
      case HomeroomsResponse:
        return HomeroomsResponse.fromJson(json);
      case ClassroomsResponse:
        return ClassroomsResponse.fromJson(json);
      case ClassroomDetailsResponse:
        return ClassroomDetailsResponse.fromJson(json);
      case SuccessResponse:
        return SuccessResponse.fromJson(json);
      case StudentClassroomReportsResponse:
        return StudentClassroomReportsResponse.fromJson(json);
      case StudentProgressResponse:
        return StudentProgressResponse.fromJson(json);
      case StudentClassRoomsResponse:
        return StudentClassRoomsResponse.fromJson(json);

      case AddToCardResponse:
        return AddToCardResponse.fromJson(json);
      case DigitalStoreItemsResponse:
        return DigitalStoreItemsResponse.fromJson(json);
      case SearchStoreItemsResponse:
        return SearchStoreItemsResponse.fromJson(json);
      case StudentListResponse:
        return StudentListResponse.fromJson(json);
      case StudentFromParentListResponse:
        return StudentFromParentListResponse.fromJson(json);
      case ShippingAddress:
        return ShippingAddress.fromJson(json);
      case LatestInvoiceInfoResponse:
        return LatestInvoiceInfoResponse.fromJson(json);
      case CountriesResponse:
        return CountriesResponse.fromJson(json);
      case CoursesResponse:
        return CoursesResponse.fromJson(json);
      case StudentHistoryResponse:
        return StudentHistoryResponse.fromJson(json);
      case GetMessageResponse:
        return GetMessageResponse.fromJson(json);
      case GroupChatsResponse:
        return GroupChatsResponse.fromJson(json);
      case MarkMessagesReadResponse:
        return MarkMessagesReadResponse.fromJson(json);
      case MessagesByType:
        return MessagesByType.fromJson(json);
      case MessageByTypeResponse:
        return MessageByTypeResponse.fromJson(json);
      case MessageByType:
        return MessageByType.fromJson(json);
      case MessagesResponse:
        return MessagesResponse.fromJson(json);
      case NewMessageResponse:
        return NewMessageResponse.fromJson(json);
      case RecipientsGroupsResponse:
        return RecipientsGroupsResponse.fromJson(json);
      case UnreadMessagesResponse:
        return UnreadMessagesResponse.fromJson(json);
      case UpdateMessageResponse:
        return UpdateMessageResponse.fromJson(json);
      case SchoolSettingResponse:
        return SchoolSettingResponse.fromJson(json);
      case UserAddressResponse:
        return UserAddressResponse.fromJson(json);
      case PublisherResponse:
        return PublisherResponse.fromJson(json);
      case BaseSchoolStatistics:
        return BaseSchoolStatistics.fromJson(json);
      case ShoppingCardInfoResponse:
        return ShoppingCardInfoResponse.fromJson(json);
      case StoreItemsDetailsResponse:
        return StoreItemsDetailsResponse.fromJson(json);
      case UnassignedCourseCreditsResponse:
        return UnassignedCourseCreditsResponse.fromJson(json);
      case UpdateShoppingCardItemResponse:
        return UpdateShoppingCardItemResponse.fromJson(json);
      case StudentDetailsResponse:
        return StudentDetailsResponse.fromJson(json);
      case RewardsDetailsResponse:
        return RewardsDetailsResponse.fromJson(json);
      case StudentDeleteResponse:
        return StudentDeleteResponse.fromJson(json);
      case StudentInfoResponse:
        return StudentInfoResponse.fromJson(json);
      case StudentReportsDetailsResponse:
        return StudentReportsDetailsResponse.fromJson(json);
      case StudentReportResponse:
        return StudentReportResponse.fromJson(json);
      case SurveysAnswersResponse:
        return SurveysAnswersResponse.fromJson(json);
      case TeacherDetailsResponse:
        return TeacherDetailsResponse.fromJson(json);
      case SubscriptionEnrollmentsResponse:
        return SubscriptionEnrollmentsResponse.fromJson(json);
      case SubscriptionEnrollmentAutoguidResponse:
        return SubscriptionEnrollmentAutoguidResponse.fromJson(json);
      case GetMessagesResponse:
        return GetMessagesResponse.fromJson(json);
      case TransactionListResponse:
        return TransactionListResponse.fromJson(json);
      case TeacherListStudentsReportResponse:
        return TeacherListStudentsReportResponse.fromJson(json);
      case AllStudentAttempts:
        return AllStudentAttempts.fromJson(json);
      case StudentReportsDataResponse:
        return StudentReportsDataResponse.fromJson(json);
      case ParentsListResponse:
        return ParentsListResponse.fromJson(json);
      case ParentResponse:
        return ParentResponse.fromJson(json);

      case PrivateChatsResponse:
        return PrivateChatsResponse.fromJson(json);

      case QrCodeResultResponse:
        return QrCodeResultResponse.fromJson(json);

      case UserRewardsRatesResponse:
        return UserRewardsRatesResponse.fromJson(json);
      case UserRewardsResponse:
        return UserRewardsResponse.fromJson(json);
      case UserRewardsHistoryResponse:
        return UserRewardsHistoryResponse.fromJson(json);
      case UserRewardsTransactionResponse:
        return UserRewardsTransactionResponse.fromJson(json);
      case AssignedStudentsResponse:
        return AssignedStudentsResponse.fromJson(json);
      case DeleteParentResponse:
        return DeleteParentResponse.fromJson(json);
      default:
        return null;
    }
  }

  metaFromMap(List<dynamic> json) {
    switch (Meta) {
      default:
        return List.castFrom<dynamic, dynamic>(json);
    }
  }
}

abstract class Data {
  fromJson(Map<String, dynamic> json);

  dynamic toJson();
}

abstract class Meta {
  fromJson(Map<String, dynamic> json);

  Map<String, dynamic> toJson();
}
