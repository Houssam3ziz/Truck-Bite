import 'package:flutter/material.dart';

class ProfileProvider with ChangeNotifier {
  String _username = "Leen Abdallah Al Fadaa";
  String _userImage = "assets/images/splash.png";
  String _email = "leen.abdullah.alfadda28@gmail.com";

  String get username => _username;
  String get userImage => _userImage;
  String get email => _email;

  // يمكن إضافة دوال لتعديل البيانات هنا
  void updateProfile(String name, String image) {
    _username = name;
    _userImage = image;
    notifyListeners();
  }
}
