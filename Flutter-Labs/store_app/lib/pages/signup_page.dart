import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';

class SignupPage extends StatefulWidget {
  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> with TickerProviderStateMixin {
  late AnimationController _logoController;
  late Animation<double> _logoScale;
  late AnimationController _formController;
  late Animation<double> _formOpacity;
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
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
              Color(0xFF11998e),
              Color(0xFF38ef7d),
              Color(0xFF00c9ff),
              Color(0xFF92fe9d),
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
                    SizedBox(height: 30),
                    
                    ScaleTransition(
                      scale: _logoScale,
                      child: _buildFloatingLogo(),
                    ),
                    
                    SizedBox(height: 25),
                    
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
                      child: _buildSignupForm(),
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
        children: List.generate(12, (index) {
          return AnimatedPositioned(
            duration: Duration(seconds: 2 + (index % 3)),
            top: (index * 50.0) % MediaQuery.of(context).size.height,
            left: (index * 70.0) % MediaQuery.of(context).size.width,
            child: Opacity(
              opacity: 0.12,
              child: Transform.rotate(
                angle: index * 0.4,
                child: Icon(
                  index % 3 == 0 ? Icons.account_circle : 
                  index % 3 == 1 ? Icons.person_add : Icons.group,
                  color: Colors.white,
                  size: 18.0 + (index % 15),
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
                  colors: [Colors.green, Colors.teal],
                ),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Icon(
            Icons.person_add_alt_1,
            size: 40,
            color: Colors.white,
          ),
        ],
      ),
    );
  }

  Widget _buildSignupForm() {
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
              '✨ إنشاء حساب جديد',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF11998e),
                shadows: [
                  Shadow(
                    color: Colors.green.withOpacity(0.3),
                    offset: Offset(1, 1),
                    blurRadius: 3,
                  ),
                ],
              ),
            ),
            SizedBox(height: 5),
            Text(
              'مرحباً بك معنا',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 25),
            
            // Name Field
            _buildNeumorphicField(
              icon: Icons.person_outline,
              label: 'الاسم الكامل',
              validator: (value) {
                if (value!.isEmpty) {
                  _triggerShake();
                  return 'الرجاء إدخال الاسم';
                }
                if (value.length < 3) {
                  _triggerShake();
                  return 'الاسم قصير جداً';
                }
                return null;
              },
            ),
            
            SizedBox(height: 15),
            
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
            
            SizedBox(height: 15),
            
            // Phone Field
            _buildNeumorphicField(
              icon: Icons.phone_outlined,
              label: 'رقم الهاتف',
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value!.isEmpty) {
                  _triggerShake();
                  return 'الرجاء إدخال رقم الهاتف';
                }
                if (value.length < 10) {
                  _triggerShake();
                  return 'رقم الهاتف غير صحيح';
                }
                return null;
              },
            ),
            
            SizedBox(height: 15),
            
            // Password Field
            _buildPasswordField(
              obscureText: _obscurePassword,
              onToggle: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              },
              label: 'كلمة المرور',
            ),
            
            SizedBox(height: 15),
            
            // Confirm Password Field
            _buildPasswordField(
              obscureText: _obscureConfirmPassword,
              onToggle: () {
                setState(() {
                  _obscureConfirmPassword = !_obscureConfirmPassword;
                });
              },
              label: 'تأكيد كلمة المرور',
            ),
            
            SizedBox(height: 25),
            
            // Signup Button
            _buildPulseButton(),
            
            SizedBox(height: 20),
            
            // Login link
            _buildLoginLink(),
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
        labelStyle: TextStyle(color: Color(0xFF11998e)),
        prefixIcon: Icon(icon, color: Color(0xFF11998e)),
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
          borderSide: BorderSide(color: Color(0xFF11998e), width: 2),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),
      validator: validator,
    );
  }

  Widget _buildPasswordField({
    required bool obscureText,
    required VoidCallback onToggle,
    required String label,
  }) {
    return TextFormField(
      obscureText: obscureText,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey[50],
        labelText: label,
        labelStyle: TextStyle(color: Color(0xFF11998e)),
        prefixIcon: Icon(Icons.lock_outline, color: Color(0xFF11998e)),
        suffixIcon: IconButton(
          icon: AnimatedSwitcher(
            duration: Duration(milliseconds: 300),
            transitionBuilder: (child, animation) {
              return RotationTransition(
                turns: Tween<double>(begin: 0.5, end: 1.0).animate(animation),
                child: child,
              );
            },
            child: Icon(
              obscureText ? Icons.visibility : Icons.visibility_off,
              key: ValueKey<bool>(obscureText),
              color: Color(0xFF11998e),
            ),
          ),
          onPressed: onToggle,
        ),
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
          borderSide: BorderSide(color: Color(0xFF11998e), width: 2),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),
      validator: (value) {
        if (value!.isEmpty) {
          _triggerShake();
          return 'الرجاء إدخال ' + label;
        }
        if (value.length < 6) {
          _triggerShake();
          return label + ' قصيرة جداً';
        }
        return null;
      },
    );
  }

  Widget _buildPulseButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF11998e).withOpacity(0.4),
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
                    Icon(Icons.check_circle, color: Colors.white),
                    SizedBox(width: 10),
                    Text('تم إنشاء الحساب بنجاح!'),
                  ],
                ),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                duration: Duration(seconds: 2),
              ),
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF11998e),
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 50, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 15,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.person_add, size: 20),
            SizedBox(width: 10),
            Text(
              'إنشاء حساب',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'لديك حساب بالفعل؟ ',
          style: TextStyle(color: Colors.grey[600], fontSize: 14),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(
            'سجل دخول',
            style: TextStyle(
              color: Color(0xFF11998e),
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ),
      ],
    );
  }
}