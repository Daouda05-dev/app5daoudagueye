import 'package:app5_mvvm/models/user_model.dart';
import 'package:app5_mvvm/repositories/user_repository.dart';
import 'package:flutter/material.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepository _userRepository;

  UserViewModel(this._userRepository);
  
  List<UserModel> tousLesUtilisateurs = [];

  Future<List<UserModel>> chargerUtilisateurs() async {
    // 1. appel à l'API pour récupérer la liste des utilisateurs
    // 2. stocker les utilisateurs dans la variable d'état tousLesUtilisateurs
    tousLesUtilisateurs = await _userRepository.fetchAllUsers();
    return tousLesUtilisateurs;
  }
} b