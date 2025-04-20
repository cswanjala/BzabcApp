import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/checkout/checkout_billing_address_response.dart';
import 'package:bzabcflutter/app/data/model/checkout/latest_invoice_info_response.dart';
import 'package:bzabcflutter/app/data/model/reports/all_student_attempts_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';

abstract class ReportsRemoteDataSource {
  Future<BaseResponse<CheckoutBillingAddressResponse>> getBaseSchoolStatistics(
      {required String period, required String dateFrom, required int offset});
  Future<BaseResponse<CurrentSchoolResponse>> getBaseSchoolCharts();
  Future<BaseResponse<CurrentSchoolResponse>> getBaseSchoolUnits(
      {required String period, required String dateFrom, required int offset});

  Future<BaseResponse<CurrentSchoolResponse>> getBaseSchoolLessons(
      {required String period, required String dateFrom, required int offset});

  Future<BaseResponse<AllStudentAttempts>> getAllAttemptsByStudentsId(
      {required int id, int page = 1});

  Future<BaseResponse<LatestInvoiceInfoResponse>> getStudentsStatics();
  Future<BaseResponse<LatestInvoiceInfoResponse>> getHomeroomsStatics();
  Future<BaseResponse<LatestInvoiceInfoResponse>> getClassroomsStatics();
  Future<BaseResponse<LatestInvoiceInfoResponse>> getSchoolStatistics();
  Future<BaseResponse<LatestInvoiceInfoResponse>> getAllStudentsAttempts();
}
