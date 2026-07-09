import 'package:flutter/material.dart';

import '../controllers/login_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with TickerProviderStateMixin {
  late final LoginController _controller;

  late AnimationController _formCtrl;
  late Animation<double> _formAnim;
  late AnimationController _glowCtrl;
  late Animation<double> _glowAnim;
  late AnimationController _ropeCtrl;
  late Animation<double> _ropeAnim;

  @override
  void initState() {
    super.initState();

    _controller = LoginController(onChanged: () {
      if (mounted) {
        setState(() {});
      }
    });

    _formCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 480),
    );
    _formAnim = CurvedAnimation(parent: _formCtrl, curve: Curves.easeOutBack);

    _glowCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
    );
    _glowAnim = CurvedAnimation(parent: _glowCtrl, curve: Curves.easeIn);

    _ropeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
    _ropeAnim = CurvedAnimation(parent: _ropeCtrl, curve: Curves.easeOutBack);
  }

  @override
  void dispose() {
    _formCtrl.dispose();
    _glowCtrl.dispose();
    _ropeCtrl.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _toggleLamp() {
    _controller.toggleLamp();
    if (_controller.model.lampOn) {
      _formCtrl.forward();
      _glowCtrl.forward();
      _ropeCtrl.forward();
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) {
          _controller.placeButton();
        }
      });
    } else {
      _formCtrl.reverse();
      _glowCtrl.reverse();
      _ropeCtrl.reverse();
    }
  }

  void _handleHover(Offset localInZone) {
    _controller.handleHover(localInZone);
  }

  void _onSignIn() {
    _controller.onSignIn();
    if (_controller.model.okMessage.isNotEmpty) {
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          _controller.clearOkMessage();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0C0E0C),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF0C0E0C),
                  Color(0xFF0F130F),
                  Color(0xFF111411),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 8,
              color: const Color(0xFF181F18),
              foregroundDecoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Color(0xFF2A3A2A))),
              ),
            ),
          ),
          AnimatedBuilder(
            animation: _glowAnim,
            builder: (_, __) => Positioned(
              top: 0,
              left: 0,
              bottom: 0,
              child: Container(
                width: 260,
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(-0.6, -0.7),
                    radius: 1.0,
                    colors: [
                      Color.fromRGBO(255, 200, 60, 0.07 * _glowAnim.value),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          AnimatedBuilder(
            animation: _glowAnim,
            builder: (_, __) => Positioned(
              top: 96,
              left: 200 - 190,
              child: Opacity(
                opacity: _glowAnim.value,
                child: CustomPaint(
                  size: const Size(380, 320),
                  painter: _ConePainter(),
                ),
              ),
            ),
          ),
          AnimatedBuilder(
            animation: _glowAnim,
            builder: (_, __) => Positioned(
              top: 0,
              left: 110,
              child: Container(
                width: 190,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: Color.fromRGBO(255, 210, 60, 0.20 * _glowAnim.value),
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 200,
            child: Transform.translate(
              offset: const Offset(-34, 0),
              child: _LampWidget(
                glowAnim: _glowAnim,
                ropeAnim: _ropeAnim,
                lampOn: _controller.model.lampOn,
                onPull: _toggleLamp,
              ),
            ),
          ),
          AnimatedOpacity(
            opacity: _controller.model.lampOn ? 0 : 1,
            duration: const Duration(milliseconds: 400),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(left: 60),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.lightbulb_outline,
                      size: 32,
                      color: Colors.amber.withOpacity(0.15),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Pull the rope to sign in',
                      style: TextStyle(
                        fontSize: 13,
                        letterSpacing: 0.06,
                        color: Colors.amber.withOpacity(0.18),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 108,
            left: 0,
            right: 0,
            child: Align(
              alignment: const Alignment(0.18, 0),
              child: ScaleTransition(
                scale: _formAnim,
                alignment: Alignment.topCenter,
                child: FadeTransition(
                  opacity: _formAnim,
                  child: SizedBox(
                    width: 300,
                    child: _LoginCard(
                      emailCtrl: _controller.emailCtrl,
                      passCtrl: _controller.passCtrl,
                      pwVisible: _controller.model.passwordVisible,
                      emailErr: _controller.model.emailError,
                      passErr: _controller.model.passError,
                      okMsg: _controller.model.okMessage,
                      hintText: _controller.hintText,
                      btnColor: _controller.btnColor,
                      btnLabel: _controller.btnLabel,
                      btnPos: _controller.model.btnPos,
                      btnKey: _controller.btnKey,
                      zoneKey: _controller.zoneKey,
                      onTogglePw: _controller.togglePasswordVisibility,
                      onHover: _handleHover,
                      onSignIn: _onSignIn,
                      onEmailChanged: _controller.onEmailChanged,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LampWidget extends StatelessWidget {
  final Animation<double> glowAnim;
  final Animation<double> ropeAnim;
  final bool lampOn;
  final VoidCallback onPull;

  const _LampWidget({
    required this.glowAnim,
    required this.ropeAnim,
    required this.lampOn,
    required this.onPull,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 4,
          height: 56,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF2A2A2A), Color(0xFF777777)],
            ),
          ),
        ),
        AnimatedBuilder(
          animation: glowAnim,
          builder: (_, __) {
            return Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(8),
                  bottom: Radius.circular(36),
                ),
                boxShadow: lampOn
                    ? [
                        BoxShadow(
                          color: Colors.amber.withOpacity(0.7 * glowAnim.value),
                          blurRadius: 26,
                          spreadRadius: 8,
                        ),
                        BoxShadow(
                          color: const Color(0xFFFFB41E).withOpacity(0.30 * glowAnim.value),
                          blurRadius: 60,
                          spreadRadius: 20,
                        ),
                      ]
                    : [],
              ),
              child: CustomPaint(
                size: const Size(72, 52),
                painter: _ShadePainter(glow: glowAnim.value, on: lampOn),
              ),
            );
          },
        ),
        GestureDetector(
          onTap: onPull,
          child: AnimatedBuilder(
            animation: ropeAnim,
            builder: (_, __) {
              final ropeH = lerpDouble(62, 30, ropeAnim.value)!;
              return Column(
                children: [
                  Container(
                    width: 6,
                    height: ropeH,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF7A5C10),
                          Color(0xFFD4A030),
                          Color(0xFF7A5C10),
                          Color(0xFFD4A030),
                          Color(0xFF7A5C10),
                        ],
                        stops: [0.0, 0.25, 0.5, 0.75, 1.0],
                      ),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const RadialGradient(
                        center: Alignment(-0.3, -0.35),
                        colors: [Color(0xFFF5D055), Color(0xFF7A5010)],
                      ),
                      border: Border.all(color: const Color(0xFFA07810), width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ShadePainter extends CustomPainter {
  final double glow;
  final bool on;

  const _ShadePainter({required this.glow, required this.on});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final shadePath = Path()
      ..moveTo(w * 0.08, 0)
      ..lineTo(w * 0.92, 0)
      ..quadraticBezierTo(w, 0, w, h * 0.1)
      ..quadraticBezierTo(w * 1.05, h * 0.6, w * 0.5, h)
      ..quadraticBezierTo(-w * 0.05, h * 0.6, 0, h * 0.1)
      ..quadraticBezierTo(0, 0, w * 0.08, 0)
      ..close();

    final shadePaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: const [Color(0xFFD4AA20), Color(0xFF9A7A14), Color(0xFF5C4008)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(shadePath, shadePaint);

    canvas.drawPath(
      shadePath,
      Paint()
        ..color = const Color(0xFFB09018)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    final hPath = Path()
      ..moveTo(w * 0.15, h * 0.05)
      ..lineTo(w * 0.85, h * 0.05)
      ..lineTo(w * 0.8, h * 0.25)
      ..lineTo(w * 0.2, h * 0.25)
      ..close();
    canvas.drawPath(hPath, Paint()..color = Colors.white.withOpacity(0.08));

    final rimPaint = Paint()
      ..color = const Color(0xFFB09018)
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(w * 0.22, h - 2),
      Offset(w * 0.78, h - 2),
      rimPaint,
    );

    canvas.drawCircle(
      Offset(w / 2, h * 0.3),
      6,
      Paint()..color = on ? const Color(0xFFFFF8C0) : const Color(0xFF444444),
    );
    if (on) {
      canvas.drawCircle(
        Offset(w / 2, h * 0.3),
        6,
        Paint()
          ..color = Colors.yellowAccent.withOpacity(0.85 * glow)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
      );
    }

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(w / 2, 4), width: 12, height: 8),
        const Radius.circular(2),
      ),
      Paint()..color = const Color(0xFF888820),
    );
  }

  @override
  bool shouldRepaint(_ShadePainter old) => old.glow != glow || old.on != on;
}

class _ConePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(0, size.height)
      ..lineTo(size.width, size.height)
      ..close();
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFFFFD73C).withOpacity(0.13),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_ConePainter _) => false;
}

class _LoginCard extends StatelessWidget {
  final TextEditingController emailCtrl;
  final TextEditingController passCtrl;
  final bool pwVisible;
  final String emailErr;
  final String passErr;
  final String okMsg;
  final String hintText;
  final Color btnColor;
  final String btnLabel;
  final Offset btnPos;
  final GlobalKey btnKey;
  final GlobalKey zoneKey;
  final VoidCallback onTogglePw;
  final ValueChanged<Offset> onHover;
  final VoidCallback onSignIn;
  final ValueChanged<String> onEmailChanged;

  const _LoginCard({
    required this.emailCtrl,
    required this.passCtrl,
    required this.pwVisible,
    required this.emailErr,
    required this.passErr,
    required this.okMsg,
    required this.hintText,
    required this.btnColor,
    required this.btnLabel,
    required this.btnPos,
    required this.btnKey,
    required this.zoneKey,
    required this.onTogglePw,
    required this.onHover,
    required this.onSignIn,
    required this.onEmailChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0A120A).withOpacity(0.97),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.green.withOpacity(0.12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.75),
            blurRadius: 50,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: Colors.white.withOpacity(0.03),
            blurRadius: 0,
            spreadRadius: 1,
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 26),
      child: MouseRegion(
        onHover: (e) => onHover(e.localPosition),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Welcome Back',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Color(0xFFDFF0DF),
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'Sign in to your account',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: Colors.lightGreen.withOpacity(0.38),
              ),
            ),
            const SizedBox(height: 18),
            _FieldLabel('Email'),
            const SizedBox(height: 5),
            _InputBox(
              controller: emailCtrl,
              hint: 'you@example.com',
              icon: Icons.mail_outline,
              hasError: emailErr.isNotEmpty,
              onChanged: onEmailChanged,
            ),
            _ErrLine(emailErr),
            const SizedBox(height: 10),
            _FieldLabel('Password'),
            const SizedBox(height: 5),
            _InputBox(
              controller: passCtrl,
              hint: '••••••••',
              icon: pwVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined,
              hasError: passErr.isNotEmpty,
              obscure: !pwVisible,
              onIconTap: onTogglePw,
            ),
            _ErrLine(passErr),
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () {},
                child: const Text(
                  'Forgot password?',
                  style: TextStyle(
                    fontSize: 11,
                    color: Color(0xFF5AB05A),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              key: zoneKey,
              height: 50,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOutBack,
                    left: btnPos.dx,
                    top: btnPos.dy,
                    child: GestureDetector(
                      onTap: onSignIn,
                      child: AnimatedContainer(
                        key: btnKey,
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 9),
                        decoration: BoxDecoration(
                          color: btnColor,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.4),
                              blurRadius: 12,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Text(
                          btnLabel,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: btnColor == const Color(0xFF3A9A3A)
                                ? const Color(0xFF0A180A)
                                : Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (hintText.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                hintText,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w600,
                  color: Colors.amber.withOpacity(0.65),
                ),
              ),
            ],
            if (okMsg.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                okMsg,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF5AB85A),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.12,
        color: Colors.lightGreen.withOpacity(0.5),
      ),
    );
  }
}

class _ErrLine extends StatelessWidget {
  final String text;
  const _ErrLine(this.text);

  @override
  Widget build(BuildContext context) {
    if (text.isEmpty) return const SizedBox(height: 14);
    return Padding(
      padding: const EdgeInsets.only(top: 3),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Color(0xFFF07070),
        ),
      ),
    );
  }
}

class _InputBox extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool hasError;
  final bool obscure;
  final VoidCallback? onIconTap;
  final ValueChanged<String>? onChanged;

  const _InputBox({
    required this.controller,
    required this.hint,
    required this.icon,
    required this.hasError,
    this.obscure = false,
    this.onIconTap,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      onChanged: onChanged,
      style: const TextStyle(fontSize: 14, color: Color(0xFFDFF0DF)),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: const Color(0xFFA0C88C).withOpacity(0.18),
          fontSize: 14,
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.035),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        suffixIcon: GestureDetector(
          onTap: onIconTap,
          child: Icon(icon, size: 17, color: Colors.lightGreen.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: hasError
                ? const Color(0xFFDC5050).withOpacity(0.5)
                : Colors.white.withOpacity(0.07),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.lightGreen.withOpacity(0.4)),
        ),
      ),
    );
  }
}

double? lerpDouble(num? a, num? b, double t) {
  if (a == b || (a?.isNaN ?? false) && (b?.isNaN ?? false)) {
    return a?.toDouble();
  }
  a ??= 0.0;
  b ??= 0.0;
  return a * (1.0 - t) + b * t;
}
