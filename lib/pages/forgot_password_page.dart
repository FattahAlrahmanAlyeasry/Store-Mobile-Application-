import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';

class ForgotPasswordPage extends StatefulWidget {
  @override
  _ForgotPasswordPageState createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> with TickerProviderStateMixin {
  late AnimationController _logoController;
  late Animation<double> _logoScale;
  late AnimationController _formController;
  late Animation<double> _formOpacity;
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    
    _logoController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    );
    _logoScale = CurvedAnimation(parent: _logoController, curve: Curves.elasticOut);
    
    _formController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _formOpacity = CurvedAnimation(parent: _formController, curve: Curves.easeOut);
    
    _shakeController = AnimationController(
      duration: Duration(milliseconds: 400),
      vsync: this,
    );
    _shakeAnimation = Tween<double>(begin: 0, end: 10).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticInOut),
    );
    
    Future.delayed(Duration(milliseconds: 300), () {
      _logoController.forward();
      _formController.forward();
    });
  }

  void _triggerShake() {
    _shakeController.forward().then((_) => _shakeController.reset());
  }

  @override
  void dispose() {
    _logoController.dispose();
    _formController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFff416c),
              Color(0xFFff4b2b),
              Color(0xFFf09819),
              Color(0xFFff5858),
            ],
          ),
        ),
        child: Stack(
          children: [
            _buildBackgroundElements(),
            
            SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    SizedBox(height: 50),
                    
                    ScaleTransition(
                      scale: _logoScale,
                      child: _buildFloatingLogo(),
                    ),
                    
                    SizedBox(height: 30),
                    
                    AnimatedBuilder(
                      animation: _shakeAnimation,
                      builder: (context, child) {
                        return Transform.translate(
                          offset: Offset(
                            _shakeAnimation.value * sin(_shakeController.value * 20),
                            0,
                          ),
                          child: FadeTransition(
                            opacity: _formOpacity,
                            child: child,
                          ),
                        );
                      },
                      child: _buildForgotPasswordForm(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackgroundElements() {
    return Container(
      child: Stack(
        children: List.generate(10, (index) {
          return AnimatedPositioned(
            duration: Duration(seconds: 2 + (index % 3)),
            top: (index * 60.0) % MediaQuery.of(context).size.height,
            left: (index * 80.0) % MediaQuery.of(context).size.width,
            child: Opacity(
              opacity: 0.15,
              child: Transform.rotate(
                angle: index * 0.5,
                child: Icon(
                  index % 3 == 0 ? Icons.lock : 
                  index % 3 == 1 ? Icons.key : Icons.vpn_key,
                  color: Colors.white,
                  size: 20.0 + (index % 12),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildFloatingLogo() {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, Colors.white70],
        ),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 30,
            offset: Offset(0, 15),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          RotationTransition(
            turns: _logoScale,
            child: Container(
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.red, Colors.orange],
                ),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Icon(
            Icons.lock_reset,
            size: 40,
            color: Colors.white,
          ),
        ],
      ),
    );
  }

  Widget _buildForgotPasswordForm() {
    return Container(
      padding: EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 40,
            offset: Offset(0, 20),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Text(
              '🔒 نسيت كلمة المرور؟',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFFff416c),
                shadows: [
                  Shadow(
                    color: Colors.red.withOpacity(0.3),
                    offset: Offset(1, 1),
                    blurRadius: 3,
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Text(
              'أدخل بريدك الإلكتروني لإعادة تعيين كلمة المرور',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 25),
            
            // Email Field
            _buildNeumorphicField(
              icon: Icons.email_outlined,
              label: 'البريد الإلكتروني',
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value!.isEmpty) {
                  _triggerShake();
                  return 'الرجاء إدخال البريد الإلكتروني';
                }
                if (!value.contains('@')) {
                  _triggerShake();
                  return 'البريد الإلكتروني غير صحيح';
                }
                return null;
              },
            ),
            
            SizedBox(height: 30),
            
            // Reset Button
            _buildPulseButton(),
            
            SizedBox(height: 20),
            
            // Back to login
            _buildBackToLogin(),
          ],
        ),
      ),
    );
  }

  Widget _buildNeumorphicField({
    required IconData icon,
    required String label,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      keyboardType: keyboardType,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey[50],
        labelText: label,
        labelStyle: TextStyle(color: Color(0xFFff416c)),
        prefixIcon: Icon(icon, color: Color(0xFFff416c)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide(color: Colors.transparent),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide(color: Color(0xFFff416c), width: 2),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),
      validator: validator,
    );
  }

  Widget _buildPulseButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFff416c).withOpacity(0.4),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            HapticFeedback.mediumImpact();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    Icon(Icons.email, color: Colors.white),
                    SizedBox(width: 10),
                    Text('تم إرسال رابط إعادة التعيين إلى بريدك الإلكتروني'),
                  ],
                ),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                duration: Duration(seconds: 3),
              ),
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFFff416c),
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 15,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.send, size: 20),
            SizedBox(width: 10),
            Text(
              'إرسال رابط إعادة التعيين',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackToLogin() {
    return TextButton(
      onPressed: () {
        Navigator.pop(context);
      },
      child: Text(
        'العودة لتسجيل الدخول',
        style: TextStyle(
          color: Color(0xFFff416c),
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
      ),
    );
  }
}