import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/reports/successResponse.dart';
import 'package:bzabcflutter/app/data/model/store/add_to_card_response.dart';
import 'package:bzabcflutter/app/data/model/store/digital_store_items_response.dart';
import 'package:bzabcflutter/app/data/model/store/search_store_items_response.dart';
import 'package:bzabcflutter/app/data/model/store/shopping_card_info_response.dart';
import 'package:bzabcflutter/app/data/model/store/store_items_details_response.dart';
import 'package:bzabcflutter/app/data/model/store/transaction_list_response.dart';
import 'package:bzabcflutter/app/data/model/store/unassigned_course_credits_response.dart';
import 'package:bzabcflutter/app/data/model/store/update_shoping_card_item_response.dart';

abstract class StoreRemoteDataSource {
  Future<BaseResponse<StoreItemsDetailsResponse>> getShoppingCardInfo(
      {required String period, required String dateFrom, required int offset});

  Future<BaseResponse<SearchStoreItemsResponse>> searchStoreItems(
      {required String period, required String dateFrom, required int offset});

  Future<BaseResponse<SearchStoreItemsResponse>> getStoreParentItems();

  Future<BaseResponse<DigitalStoreItemsResponse>> getStoreDownloads();
  Future<BaseResponse<ShoppingCardInfoResponse>> searchStoreItemDetails(
      {required int id,
      required String period,
      required String dateFrom,
      required int offset});
  Future<BaseResponse<AddToCardResponse>> addStoreItemtoShoppingCard(
      {required int itemId});
  Future<BaseResponse<UpdateShoppingCardItemResponse>>
      updateShoppingCardItemQuantity({required int shoppingCardItemId});
  Future<BaseResponse<SuccessResponse>> removeItemFromShoppingCard(
      {required int id});
  Future<BaseResponse<UnassignedCourseCreditsResponse>>
      getUnassignedCourseCredits(
          {required String period,
          required String dateFrom,
          required int offset});

  Future<BaseResponse<TransactionListResponse>> getTransactionList();
}
