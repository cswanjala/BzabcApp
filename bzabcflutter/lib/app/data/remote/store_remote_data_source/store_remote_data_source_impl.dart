import 'package:bzabcflutter/app/core/base/base_remote_source.dart';
import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/reports/successResponse.dart';
import 'package:bzabcflutter/app/data/model/store/add_to_card_response.dart';
import 'package:bzabcflutter/app/data/model/store/transaction_list_response.dart';

import 'package:bzabcflutter/app/data/model/store/update_shoping_card_item_response.dart';
import 'package:bzabcflutter/app/data/model/store/unassigned_course_credits_response.dart';
import 'package:bzabcflutter/app/data/model/store/store_items_details_response.dart';
import 'package:bzabcflutter/app/data/model/store/shopping_card_info_response.dart';
import 'package:bzabcflutter/app/data/model/store/search_store_items_response.dart';
import 'package:bzabcflutter/app/data/model/store/digital_store_items_response.dart';
import 'package:bzabcflutter/app/data/remote/store_remote_data_source/store_remote_data_source.dart';

import '/app/network/dio_provider.dart';

class StoreRemoteDataSourceImpl extends BaseRemoteSource
    implements StoreRemoteDataSource {
  @override
  Future<BaseResponse<StoreItemsDetailsResponse>> getShoppingCardInfo(
      {required String period, required String dateFrom, required int offset}) {
    var endpoint = "${DioProvider.baseUrl}/store/shopping-card";
    var dioCall = dioClient.get(endpoint, queryParameters: {
      "period": period,
      "date-from": dateFrom,
      "offset": offset
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<StoreItemsDetailsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<SearchStoreItemsResponse>> getStoreParentItems() {
    var endpoint = "${DioProvider.baseUrl}/store/parent/items";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<SearchStoreItemsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<DigitalStoreItemsResponse>> getStoreDownloads() {
    var endpoint = "${DioProvider.baseUrl}/store/downloads";
    var dioCall = dioClient.get(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<DigitalStoreItemsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<UnassignedCourseCreditsResponse>>
      getUnassignedCourseCredits(
          {required String period,
          required String dateFrom,
          required int offset}) {
    var endpoint = "${DioProvider.baseUrl}/store/unassigned-items";
    var dioCall = dioClient.get(endpoint, queryParameters: {
      "period": period,
      "date-from": dateFrom,
      "offset": offset
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<UnassignedCourseCreditsResponse>.fromJson(
              response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<SuccessResponse>> removeItemFromShoppingCard(
      {required int id}) {
    var endpoint = "${DioProvider.baseUrl}/store/remove-from-card/$id";
    var dioCall = dioClient.post(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then(
          (response) => BaseResponse<SuccessResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<ShoppingCardInfoResponse>> searchStoreItemDetails(
      {required int id,
      required String period,
      required String dateFrom,
      required int offset}) {
    var endpoint = "${DioProvider.baseUrl}/store/items/$id";
    var dioCall = dioClient.get(endpoint, queryParameters: {
      "period": period,
      "date-from": dateFrom,
      "offset": offset
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<ShoppingCardInfoResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<SearchStoreItemsResponse>> searchStoreItems(
      {required String period, required String dateFrom, required int offset}) {
    var endpoint = "${DioProvider.baseUrl}/store/items";
    var dioCall = dioClient.get(endpoint, queryParameters: {
      "period": period,
      "date-from": dateFrom,
      "offset": offset
    });

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<SearchStoreItemsResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<UpdateShoppingCardItemResponse>>
      updateShoppingCardItemQuantity({required int shoppingCardItemId}) {
    var endpoint = "${DioProvider.baseUrl}/store/items/$shoppingCardItemId";
    var dioCall = dioClient.post(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<UpdateShoppingCardItemResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<AddToCardResponse>> addStoreItemtoShoppingCard(
      {required int itemId}) {
    var endpoint = "${DioProvider.baseUrl}/store/add-to-card/$itemId";
    var dioCall = dioClient.get(
      endpoint,
    );

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<AddToCardResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BaseResponse<TransactionListResponse>> getTransactionList() {
    var endpoint = "${DioProvider.baseUrl}/store/transactions";
    var dioCall = dioClient.get(
      endpoint,
    );

    try {
      return callApiWithErrorParser(dioCall).then((response) =>
          BaseResponse<TransactionListResponse>.fromJson(response.data));
    } catch (e) {
      rethrow;
    }
  }
}
