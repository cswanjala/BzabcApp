import 'package:bzabcflutter/app/core/model/base_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'countries_response.g.dart';

@JsonSerializable()
class CountriesResponse extends Data {
  CountriesResponse({
    required this.data,
  });
  late final List<CountryResponse> data;

  factory CountriesResponse.fromJson(Map<String, dynamic> json) =>
      _$CountriesResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$CountriesResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$CountriesResponseFromJson(json);
}

@JsonSerializable()
class CountryResponse extends Data {
  CountryResponse({
    required this.id,
    required this.name,
  });
  late final String id;
  late final String name;

  factory CountryResponse.fromJson(Map<String, dynamic> json) =>
      _$CountryResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$CountryResponseToJson(this);

  @override
  fromJson(Map<String, dynamic> json) => _$CountryResponseFromJson(json);
}
