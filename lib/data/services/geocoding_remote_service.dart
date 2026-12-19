import 'package:dio/dio.dart';
import 'package:viom/core/constants/api_constants.dart';
import 'package:viom/data/models/geocoding_city_dto.dart';

/// Remote HTTP service for Open-Meteo Geocoding city search.
class GeocodingRemoteService {
  /// Creates a [GeocodingRemoteService] backed by [Dio].
  GeocodingRemoteService(this._dio);

  final Dio _dio;

  /// Searches for cities matching [query].
  Future<List<GeocodingCityDto>> searchCities(
    String query, {
    int count = 10,
  }) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return const <GeocodingCityDto>[];

    final response = await _dio.get<Map<String, dynamic>>(
      '${ApiConstants.openMeteoGeocodingBaseUrl}${ApiConstants.geocodingSearchPath}',
      queryParameters: <String, dynamic>{
        'name': trimmed,
        'count': count,
        'language': 'en',
        'format': 'json',
      },
    );

    final data = response.data;
    if (data == null) {
      throw const FormatException('Empty geocoding response from Open-Meteo.');
    }

    return GeocodingSearchResponseDto.fromJson(data).results;
  }
}
