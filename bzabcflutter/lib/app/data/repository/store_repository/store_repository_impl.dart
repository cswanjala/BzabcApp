import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/store/search_store_items_response.dart';
import 'package:bzabcflutter/app/data/model/reports/successResponse.dart';
import 'package:bzabcflutter/app/data/model/store/transaction_list_response.dart';

import 'package:bzabcflutter/app/data/model/store/update_shoping_card_item_response.dart';
import 'package:bzabcflutter/app/data/model/store/unassigned_course_credits_response.dart';
import 'package:bzabcflutter/app/data/model/store/store_items_details_response.dart';
import 'package:bzabcflutter/app/data/model/store/shopping_card_info_response.dart';
import 'package:bzabcflutter/app/data/model/store/digital_store_items_response.dart';
import 'package:bzabcflutter/app/data/model/store/add_to_card_response.dart';
import 'package:bzabcflutter/app/data/remote/store_remote_data_source/store_remote_data_source.dart';

import 'package:bzabcflutter/app/data/repository/store_repository/store_repository.dart';
import 'package:get/get.dart';

class StoreRepositoryImpl implements StoreRepository {
  final StoreRemoteDataSource _storeRemoteSource =
      Get.find(tag: (StoreRemoteDataSource).toString());

  @override
  Future<BaseResponse<AddToCardResponse>> addStoreItemtoShoppingCard(
      {required int itemId}) {
    return _storeRemoteSource.addStoreItemtoShoppingCard(itemId: itemId);
  }

  @override
  Future<BaseResponse<StoreItemsDetailsResponse>> getShoppingCardInfo(
      {String period = 'day', String dateFrom = "2018-05-01", int offset = 0}) {
    return _storeRemoteSource.getShoppingCardInfo(
        period: period, dateFrom: dateFrom, offset: offset);
  }

  @override
  Future<BaseResponse<DigitalStoreItemsResponse>> getStoreDownloads() {
    return _storeRemoteSource.getStoreDownloads();
  }

  @override
  Future<BaseResponse<UnassignedCourseCreditsResponse>>
      getUnassignedCourseCredits(
          {String period = 'day',
          String dateFrom = "2018-05-01",
          int offset = 0}) {
    return _storeRemoteSource.getUnassignedCourseCredits(
        period: period, dateFrom: dateFrom, offset: offset);
  }

  @override
  Future<BaseResponse<SuccessResponse>> removeItemFromShoppingCard(
      {required int id}) {
    return _storeRemoteSource.removeItemFromShoppingCard(id: id);
  }

  @override
  Future<BaseResponse<ShoppingCardInfoResponse>> searchStoreItemDetails(
      {required int id,
      String period = 'day',
      String dateFrom = "2018-05-01",
      int offset = 0}) {
    return _storeRemoteSource.searchStoreItemDetails(
        id: id, period: period, dateFrom: dateFrom, offset: offset);
  }

  @override
  Future<BaseResponse<SearchStoreItemsResponse>> searchStoreItems(
      {String period = 'day', String dateFrom = "2018-05-01", int offset = 0}) {
    return _storeRemoteSource.searchStoreItems(
        period: period, dateFrom: dateFrom, offset: offset);
  }

  @override
  Future<BaseResponse<UpdateShoppingCardItemResponse>>
      updateShoppingCardItemQuantity({required int shoppingCardItemId}) {
    return _storeRemoteSource.updateShoppingCardItemQuantity(
        shoppingCardItemId: shoppingCardItemId);
  }

  @override
  Future<BaseResponse<SearchStoreItemsResponse>> getStoreParentItems() {
    return _storeRemoteSource.getStoreParentItems();
  }

  @override
  Future<BaseResponse<TransactionListResponse>> getTrasactionList() {
    return _storeRemoteSource.getTransactionList();
  }
}
