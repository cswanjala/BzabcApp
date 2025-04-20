import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/checkout/latest_invoice_info_response.dart';
import 'package:bzabcflutter/app/data/model/checkout/checkout_billing_address_response.dart';
import 'package:bzabcflutter/app/data/model/reports/all_student_attempts_response.dart';
import 'package:bzabcflutter/app/data/model/schools/school_response.dart';
import 'package:bzabcflutter/app/data/remote/reports_remote_data_source/reports_remote_data_source.dart';
import 'package:bzabcflutter/app/data/repository/reports_repository/reports_repository.dart';
import 'package:get/get.dart';

class ReportsRepositoryImpl implements ReportsRepository {
  final ReportsRemoteDataSource _reportsRemoteSource =
      Get.find(tag: (ReportsRemoteDataSource).toString());

  @override
  Future<BaseResponse<AllStudentAttempts>> getAllAttemptsByStudentsId(
      {required int id, int page = 1}) {
    return _reportsRemoteSource.getAllAttemptsByStudentsId(id: id, page: page);
  }

  @override
  Future<BaseResponse<LatestInvoiceInfoResponse>> getAllStudentsAttempts() {
    return _reportsRemoteSource.getAllStudentsAttempts();
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getBaseSchoolCharts() {
    return _reportsRemoteSource.getBaseSchoolCharts();
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getBaseSchoolLessons(
      {required String period, required String dateFrom, required int offset}) {
    return _reportsRemoteSource.getBaseSchoolLessons(
        period: period, dateFrom: dateFrom, offset: offset);
  }

  @override
  Future<BaseResponse<CheckoutBillingAddressResponse>> getBaseSchoolStatistics(
      {required String period, required String dateFrom, required int offset}) {
    return _reportsRemoteSource.getBaseSchoolStatistics(
        period: period, dateFrom: dateFrom, offset: offset);
  }

  @override
  Future<BaseResponse<CurrentSchoolResponse>> getBaseSchoolUnits(
      {required String period, required String dateFrom, required int offset}) {
    return _reportsRemoteSource.getBaseSchoolUnits(
        period: period, dateFrom: dateFrom, offset: offset);
  }

  @override
  Future<BaseResponse<LatestInvoiceInfoResponse>> getClassroomsStatics() {
    return _reportsRemoteSource.getClassroomsStatics();
  }

  @override
  Future<BaseResponse<LatestInvoiceInfoResponse>> getHomeroomsStatics() {
    return _reportsRemoteSource.getHomeroomsStatics();
  }

  @override
  Future<BaseResponse<LatestInvoiceInfoResponse>> getSchoolStatistics() {
    return _reportsRemoteSource.getSchoolStatistics();
  }

  @override
  Future<BaseResponse<LatestInvoiceInfoResponse>> getStudentsStatics() {
    return _reportsRemoteSource.getStudentsStatics();
  }
}
