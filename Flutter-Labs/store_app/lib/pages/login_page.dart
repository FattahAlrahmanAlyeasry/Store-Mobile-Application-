import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with TickerProviderStateMixin {
  late AnimationController _logoController;
  late Animation<double> _logoScale;
  late AnimationController _formController;
  late Animation<double> _formOpacity;
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;
  bool _obscureText = true;
  bool _rememberMe = true;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    
    // Logo entrance animation
    _logoController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    );
    _logoScale = CurvedAnimation(parent: _logoController, curve: Curves.elasticOut);
    
    // Form fade animation
    _formController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _formOpacity = CurvedAnimation(parent: _formController, curve: Curves.easeOut);
    
    // Shake animation
    _shakeController = AnimationController(
      duration: Duration(milliseconds: 400),
      vsync: this,
    );
    _shakeAnimation = Tween<double>(begin: 0, end: 10).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticInOut),
    );
    
    // Start animations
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
              Color(0xFF8E2DE2),
              Color(0xFF4A00E0),
              Color(0xFF00d2ff),
              Color(0xFF3a7bd5),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Animated background elements
            _buildBackgroundElements(),
            
            SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    SizedBox(height: 40),
                    
                    // Animated logo with floating effect
                    ScaleTransition(
                      scale: _logoScale,
                      child: _buildFloatingLogo(),
                    ),
                    
                    SizedBox(height: 30),
                    
                    // Form with shake animation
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
                      child: _buildLoginForm(),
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
        children: List.generate(15, (index) {
          return AnimatedPositioned(
            duration: Duration(seconds: 2 + (index % 4)),
            top: (index * 40.0) % MediaQuery.of(context).size.height,
            left: (index * 60.0) % MediaQuery.of(context).size.width,
            child: Opacity(
              opacity: 0.15,
              child: Transform.rotate(
                angle: index * 0.3,
                child: Icon(
                  index % 4 == 0 ? Icons.star : 
                  index % 4 == 1 ? Icons.circle : 
                  index % 4 == 2 ? Icons.favorite : Icons.flash_on,
                  color: Colors.white,
                  size: 15.0 + (index % 20),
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
      width: 110,
      height: 110,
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
          // Inner rotating circle
          RotationTransition(
            turns: _logoScale,
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.deepPurple, Colors.purple],
                ),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Icon(
            Icons.store_mall_directory,
            size: 45,
            color: Colors.white,
          ),
        ],
      ),
    );
  }

  Widget _buildLoginForm() {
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
              '🌟 مرحباً بك',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4A00E0),
                shadows: [
                  Shadow(
                    color: Colors.purple.withOpacity(0.3),
                    offset: Offset(1, 1),
                    blurRadius: 3,
                  ),
                ],
              ),
            ),
            SizedBox(height: 5),
            Text(
              'سجل دخول لحسابك',
              style: TextStyle(
                fontSize: 15,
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
            
            SizedBox(height: 18),
            
            // Password Field
            _buildPasswordField(),
            
            SizedBox(height: 18),
            
            // Remember me and Forgot password
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    AnimatedSwitcher(
                      duration: Duration(milliseconds: 300),
                      child: Checkbox(
                        key: ValueKey<bool>(_rememberMe),
                        value: _rememberMe,
                        onChanged: (value) {
                          setState(() {
                            _rememberMe = value!;
                          });
                        },
                        activeColor: Color(0xFF4A00E0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'تذكرني',
                      style: TextStyle(
                        color: Color(0xFF4A00E0),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/forgot_password');
                  },
                  child: Text(
                    'نسيت كلمة المرور؟',
                    style: TextStyle(
                      color: Color(0xFF4A00E0),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 25),
            
            // Login Button with pulse effect
            _buildPulseButton(),
            
            SizedBox(height: 20),
            
            // Social login
            _buildSocialLoginOptions(),
            
            SizedBox(height: 15),
            
            // Sign up link
            _buildSignUpLink(),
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
        labelStyle: TextStyle(color: Color(0xFF4A00E0)),
        prefixIcon: Icon(icon, color: Color(0xFF4A00E0)),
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
          borderSide: BorderSide(color: Color(0xFF4A00E0), width: 2),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),
      validator: validator,
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      obscureText: _obscureText,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey[50],
        labelText: 'كلمة المرور',
        labelStyle: TextStyle(color: Color(0xFF4A00E0)),
        prefixIcon: Icon(Icons.lock_outline, color: Color(0xFF4A00E0)),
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
              _obscureText ? Icons.visibility : Icons.visibility_off,
              key: ValueKey<bool>(_obscureText),
              color: Color(0xFF4A00E0),
            ),
          ),
          onPressed: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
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
          borderSide: BorderSide(color: Color(0xFF4A00E0), width: 2),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),
      validator: (value) {
        if (value!.isEmpty) {
          _triggerShake();
          return 'الرجاء إدخال كلمة المرور';
        }
        if (value.length < 6) {
          _triggerShake();
          return 'كلمة المرور قصيرة جداً';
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
            color: Color(0xFF4A00E0).withOpacity(0.4),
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
                    Text('تسجيل الدخول ناجح!'),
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
          backgroundColor: Color(0xFF4A00E0),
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
            Icon(Icons.login, size: 20),
            SizedBox(width: 10),
            Text(
              'تسجيل الدخول',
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

  Widget _buildSocialLoginOptions() {
    return Column(
      children: [
        Text(
          'أو سجل باستخدام',
          style: TextStyle(color: Colors.grey[600], fontSize: 14),
        ),
        SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSocialButton(Colors.blue, Icons.facebook, 'Facebook'),
            SizedBox(width: 12),
            _buildSocialButton(Colors.red, Icons.g_mobiledata, 'Google'),
            SizedBox(width: 12),
            _buildSocialButton(Colors.black, Icons.apple, 'Apple'),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton(Color color, IconData icon, String label) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: CircleAvatar(
        radius: 22,
        backgroundColor: color,
        child: IconButton(
          icon: Icon(icon, color: Colors.white, size: 18),
          onPressed: () {},
          padding: EdgeInsets.zero,
        ),
      ),
    );
  }

  Widget _buildSignUpLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'ليس لديك حساب؟ ',
          style: TextStyle(color: Colors.grey[600], fontSize: 14),
        ),
        TextButton(
          onPressed: () {
            Navigator.pushNamed(context, '/signup');
          },
          child: Text(
            'أنشئ حساب جديد',
            style: TextStyle(
              color: Color(0xFF4A00E0),
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ),
      ],
    );
  }
}