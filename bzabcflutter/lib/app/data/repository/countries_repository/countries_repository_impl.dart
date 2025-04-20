import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/countries/countries_response.dart';
import 'package:bzabcflutter/app/data/remote/countries_remote_data_source/countries_remote_data_source.dart';
import 'package:bzabcflutter/app/data/repository/countries_repository/countries_repository.dart';

import 'package:get/get.dart';

class CountriesRepositoryImpl implements CountriesRepository {
  final CountriesRemoteDataSource _countriesRemoteSource =
      Get.find(tag: (CountriesRemoteDataSource).toString());

  @override
  Future<BaseResponse<CountriesResponse>> getCountriesList() {
    return _countriesRemoteSource.getCountriesList();
  }
}
