import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'pages/login_page.dart';
import 'pages/signup_page.dart';
import 'pages/forgot_password_page.dart';

void main() {
  // تحسين أداء التطبيق
  WidgetsFlutterBinding.ensureInitialized();
  
  // تشغيل التطبيق في وضعية ملء الشاشة
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(MyApp());
  });
  
  // تخصيص شريط الحالة
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      title: 'Flutter Store  Application  🌟',
      
      // ثيم متطور مع تخصيصات خاصة
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Colors.white,
        
        // تخصيص أزرار التطبيق
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            textStyle: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        
        // تخصيص حقول النص
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: Colors.deepPurple,
              width: 2,
            ),
          ),
        ),
        
        // تخصيص أزرار النص
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            textStyle: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
      ),
      
      // الصفحة الافتراضية
      initialRoute: '/login',
      
      // نظام التوجيه المتطور
      routes: {
        '/login': (context) => LoginPage(),
        '/signup': (context) => SignupPage(),
        '/forgot_password': (context) => ForgotPasswordPage(),
      },
      
      // معالج للصفحات غير الموجودة
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 60,
                  color: Colors.red,
                ),
                SizedBox(height: 20),
                Text(
                  'عذراً! الصفحة غير موجودة',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/login');
                  },
                  child: Text('العودة للصفحة الرئيسية'),
                ),
              ],
            ),
          ),
        ));
      },
      
      // معالج للتنقل بين الصفحات بتأثيرات جميلة
      onGenerateRoute: (settings) {
        // إنشاءPageRoute مع تأثيرات انتقال
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) {
            Widget page;
            switch (settings.name) {
              case '/login':
                page = LoginPage();
                break;
              case '/signup':
                page = SignupPage();
                break;
              case '/forgot_password':
                page = ForgotPasswordPage();
                break;
              default:
                page = LoginPage();
            }
            return page;
          },
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            // تأثير التلاشي الأنيق
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
          transitionDuration: Duration(milliseconds: 500),
        );
      },
    );
  }
}

// كلاس إضافي لتحسين الأداء
class AppConstants {
  static const String appName = 'Flutter Store';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'تطبيق تسوق متطور ومصمم بحب ❤️';
  
  // ألوان التطبيق الرئيسية
  static const Color primaryColor = Color(0xFF667eea);
  static const Color secondaryColor = Color(0xFF764ba2);
  static const Color accentColor = Color(0xFFf093fb);
}

// كلاس للتعامل مع الأخطاء بشكل احترافي
class AppErrorWidget extends StatelessWidget {
  final String errorMessage;
  final VoidCallback? onRetry;
  
  const AppErrorWidget({
    Key? key,
    required this.errorMessage,
    this.onRetry,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 80,
            color: Colors.redAccent,
          ),
          SizedBox(height: 20),
          Text(
            errorMessage,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
          ),
          SizedBox(height: 20),
          if (onRetry != null)
            ElevatedButton(
              onPressed: onRetry,
              child: Text('حاول مرة أخرى'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
        ],
      ),
    );
  }
}

// كلاس لعرض شاشة التحميل الأنيقة
class AppLoadingWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // شعار دائري متحرك
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepPurple, Colors.purple],
                ),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  Icons.store,
                  color: Colors.white,
                  size: 40,
                ),
              ),
            ),
            SizedBox(height: 30),
            // شريط تحميل متحرك
            Container(
              width: 120,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
              child: LinearProgressIndicator(
                backgroundColor: Colors.transparent,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.deepPurple),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'جاري التحميل...',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// كلاس للمساعدة في تصميم الواجهات
class UIHelper {
  // دالة لإنشاء مسافات رأسية
  static Widget verticalSpace(double height) {
    return SizedBox(height: height);
  }
  
  // دالة لإنشاء مسافات أفقية
  static Widget horizontalSpace(double width) {
    return SizedBox(width: width);
  }
  
  // دالة لإنشاء أزرار مخصصة
  static Widget customButton({
    required String text,
    required VoidCallback onPressed,
    Color? backgroundColor,
    Color? textColor,
    double? width,
    double? height,
  }) {
    return Container(
      width: width,
      height: height ?? 50,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: backgroundColor != null 
            ? [backgroundColor, backgroundColor.withOpacity(0.8)]
            : [Colors.deepPurple, Colors.purple],
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: (backgroundColor ?? Colors.deepPurple).withOpacity(0.3),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: textColor ?? Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}