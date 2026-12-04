import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';

enum UserState { initial, loading, loaded, error }

class UserProvider extends ChangeNotifier {
  final UserService _userService = UserService();

  UserState _state = UserState.initial;
  List<UserModel> _users = [];
  String _errorMessage = '';

  UserState get state => _state;
  List<UserModel> get users => _users;
  String get errorMessage => _errorMessage;
  bool get isLoading => _state == UserState.loading;

  Future<void> fetchUsers() async {
    _state = UserState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _users = await _userService.getUsers();
      _state = UserState.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _state = UserState.error;
    }

    notifyListeners();
  }
}