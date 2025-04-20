import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/countries/countries_response.dart';
import 'package:bzabcflutter/app/data/remote/countries_remote_data_source/countries_remote_data_source.dart';

import '/app/core/base/base_remote_source.dart';
import '/app/network/dio_provider.dart';

class CountriesRemoteDataSourceImpl extends BaseRemoteSource
    implements CountriesRemoteDataSource {
  @override
  Future<BaseResponse<CountriesResponse>> getCountriesList() {
    var endpoint = "${DioProvider.baseUrl}/countries";
    var dioCall = dioClient.post(endpoint);

    try {
      return callApiWithErrorParser(dioCall).then((response) {
        return BaseResponse<CountriesResponse>.fromJson(response.data);
      });
    } catch (e) {
      rethrow;
    }
  }
}
