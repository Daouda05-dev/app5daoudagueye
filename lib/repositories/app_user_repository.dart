import 'package:app5_mvvm/models/user_model.dart';
import 'package:app5_mvvm/repositories/user_repository.dart';

import 'package:app5_mvvm/models/user_model.dart';
import 'package:app5_mvvm/repositories/user_repository.dart';

class AppUserRepository implements UserRepository {
  @override
  Future<int> deleteUser(UserModel user) {
    // TODO: implement deleteUser
    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() async {
    // stub implementation, return empty list for now
    return [];
  }

  @override
  Future<UserModel> fetchUserById(int id) {
    // TODO: implement fetchUserById
    throw UnimplementedError();
  }

  @override
  Future<int> updateUser(UserModel user) {
    // TODO: implement updateUser
    throw UnimplementedError();
  }
}
 