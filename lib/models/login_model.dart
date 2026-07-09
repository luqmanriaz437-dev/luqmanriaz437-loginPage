import 'package:flutter/material.dart';

class LoginModel {
  bool lampOn = false;
  bool passwordVisible = false;
  String email = '';
  String password = '';
  String emailError = '';
  String passError = '';
  String okMessage = '';
  String dodgeMode = 'empty';
  Offset btnPos = Offset.zero;
  bool btnPlaced = false;
}
