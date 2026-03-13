import 'package:app5_mvvm/models/user_model.dart';
abstract class UserRepository {
  /// Returns all users. Implementations should handle data source.
  Future<List<UserModel>> fetchAllUsers();

  Future<UserModel> fetchUserById(int id);
  Future<int> updateUser(UserModel user);
  Future<int> deleteUser(UserModel user);
}