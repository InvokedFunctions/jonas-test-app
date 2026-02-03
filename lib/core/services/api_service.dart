import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'api_exceptions.dart';

class ApiService {
  Future<List<dynamic>> get(String url) async {
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Accept': 'application/json',
        },
      );
      switch (response.statusCode) {
        case 200:
          return json.decode(response.body);
        case 400:
          throw BadRequestException();
        case 401:
          throw UnauthorizedException();
        case 403:
          throw ForbiddenException();
        case 404:
          throw NotFoundException();
        case 500:
        case 502:
        case 503:
          throw ServerException();

        default:
          throw ApiException(
            'Unexpected error: ${response.statusCode}',
          );
      }
    } on SocketException {
      throw NoInternetException();
    } catch (e) {
      throw ApiException(e.toString());
    }
  }
}
