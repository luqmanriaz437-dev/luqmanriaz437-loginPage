import 'dart:math';
import 'package:flutter/material.dart';

import '../models/login_model.dart';

class LoginController {
  LoginController({VoidCallback? onChanged}) : _onChanged = onChanged {
    passCtrl.addListener(_handlePasswordChanged);
  }

  final LoginModel model = LoginModel();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();
  final GlobalKey btnKey = GlobalKey();
  final GlobalKey zoneKey = GlobalKey();

  static const String correctPassword = '123123123';

  final VoidCallback? _onChanged;

  void _notify() {
    _onChanged?.call();
  }

  void onEmailChanged(String value) {
    model.email = value;
    model.emailError = '';
    _notify();
  }

  void _handlePasswordChanged() {
    model.password = passCtrl.text;
    model.passError = '';
    if (passCtrl.text.isEmpty) {
      model.dodgeMode = 'empty';
    } else if (model.dodgeMode == 'wrong') {
      if (passCtrl.text == correctPassword) {
        model.dodgeMode = 'none';
        placeButton();
      }
    } else {
      model.dodgeMode = 'none';
      placeButton();
    }
    _notify();
  }

  void togglePasswordVisibility() {
    model.passwordVisible = !model.passwordVisible;
    _notify();
  }

  void toggleLamp() {
    model.lampOn = !model.lampOn;
    _notify();
  }

  void placeButton() {
    final zCtx = zoneKey.currentContext;
    if (zCtx == null) return;
    final zBox = zCtx.findRenderObject() as RenderBox;
    final bCtx = btnKey.currentContext;
    if (bCtx == null) return;
    final bBox = bCtx.findRenderObject() as RenderBox;
    final zSize = zBox.size;
    final bSize = bBox.size;
    model.btnPos = Offset(
      (zSize.width - bSize.width) / 2,
      (zSize.height - bSize.height) / 2,
    );
    model.btnPlaced = true;
    _notify();
  }

  void handleHover(Offset localInZone) {
    if (model.dodgeMode == 'none') return;
    final bCtx = btnKey.currentContext;
    if (bCtx == null) return;
    final bBox = bCtx.findRenderObject() as RenderBox;
    final bSize = bBox.size;
    final zCtx = zoneKey.currentContext;
    if (zCtx == null) return;
    final zBox = zCtx.findRenderObject() as RenderBox;
    final zSize = zBox.size;

    final bCx = model.btnPos.dx + bSize.width / 2;
    final bCy = model.btnPos.dy + bSize.height / 2;
    final dx = localInZone.dx - bCx;
    final dy = localInZone.dy - bCy;
    if (sqrt(dx * dx + dy * dy) < 80) {
      final rng = Random();
      double nx = model.btnPos.dx - dx * 1.7 + (rng.nextDouble() - 0.5) * 90;
      double ny = model.btnPos.dy - dy * 1.7 + (rng.nextDouble() - 0.5) * 60;
      const pad = 6.0;
      nx = nx.clamp(pad, zSize.width - bSize.width - pad);
      ny = ny.clamp(pad, zSize.height - bSize.height - pad);
      model.btnPos = Offset(nx, ny);
      _notify();
    }
  }

  bool validateEmail(String value) =>
      RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(value.trim());

  void onSignIn() {
    if (model.dodgeMode != 'none') return;
    model.emailError = '';
    model.passError = '';
    model.okMessage = '';

    bool ok = true;
    if (emailCtrl.text.isEmpty) {
      model.emailError = 'Email is required.';
      ok = false;
    } else if (!validateEmail(emailCtrl.text)) {
      model.emailError = 'Enter a valid email.';
      ok = false;
    }

    if (passCtrl.text.isEmpty) {
      model.passError = 'Password is required.';
      model.dodgeMode = 'empty';
      ok = false;
    } else if (passCtrl.text != correctPassword) {
      model.passError = 'Wrong password!';
      model.dodgeMode = 'wrong';
      ok = false;
    }

    if (ok) {
      model.okMessage = 'Welcome! You made it! 🎉';
    }
    _notify();
  }

  void clearOkMessage() {
    model.okMessage = '';
    _notify();
  }

  Color get btnColor {
    switch (model.dodgeMode) {
      case 'wrong':
        return const Color(0xFFB05050);
      case 'empty':
        return const Color(0xFFD4901A);
      default:
        return const Color(0xFF3A9A3A);
    }
  }

  String get btnLabel => model.dodgeMode == 'wrong' ? 'Wrong! 😝' : 'Sign In';

  String get hintText {
    switch (model.dodgeMode) {
      case 'wrong':
        return 'Wrong password — fix it first!';
      case 'empty':
        return 'Type your password first 🙈';
      default:
        return '';
    }
  }

  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
  }
}
