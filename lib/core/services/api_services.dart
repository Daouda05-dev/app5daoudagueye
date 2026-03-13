import 'dart:convert';

import 'package:app5_mvvm/config/app_logger.dart';
import 'package:app5_mvvm/core/constant/app_constants.dart';
import 'package:app5_mvvm/dtos/user_dto.dart';
import 'package:http/http.dart' as http;

class ApiService {
  ApiService._(); // constructeur privé

  static const String _prefixLog = "ApiService";

  static Future<List<UserDto>> getUsers() async {
    try{
      AppLogger.info(
        "$_prefixLog => debut de la recuperation des utilisateurs"
        );
        final response = await http.get(Uri.parse(AppConstants.baseUrl));
        if (response.statusCode == 200) {
          AppLogger.info(
        "$_prefixLog => utilisateurs recuperes avec success"
        );
        AppLogger.info(
        "$_prefixLog => ${response.body}"
        );
          // convert json list to UserDto objects
          final List<dynamic> decoded = jsonDecode(response.body) as List<dynamic>;
          return decoded
              .map((e) => UserDto.fromJson(e as Map<String, dynamic>))
              .toList();
        } else {
          throw Exception('erreur de recuperation des utilisateurs');
        }
    }catch(e, stackTrace){
      AppLogger.erreur(
        "$_prefixLog =>lors de la recuperation des utilisateurs => ${e.toString()} == ${stackTrace.toString()}"
      );
      rethrow;
    }
  }
}