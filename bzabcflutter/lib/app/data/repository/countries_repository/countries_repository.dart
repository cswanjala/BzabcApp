import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:bzabcflutter/app/data/model/countries/countries_response.dart';

abstract class CountriesRepository {
  Future<BaseResponse<CountriesResponse>> getCountriesList();
}
