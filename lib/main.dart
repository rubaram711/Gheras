import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:nomou/controllers/auth_controller.dart';
import 'package:nomou/controllers/profile_controller.dart';
import 'Binding/binding.dart';
import 'LocalNotification/notifications_services.dart';
import 'Screens/splach_screen.dart';
import 'const/themes.dart';
import 'controllers/application_controller.dart';
import 'controllers/home_controller.dart';
import 'controllers/task_controller.dart';
import 'controllers/theme_controller.dart';
import 'controllers/locale_controller.dart';
import 'firebase_options.dart';
import 'lang/ar.dart';
import 'lang/en.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeNotifications();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  // String? token = await messaging.getToken();
  // print('FCM Token: $token');

  // طلب الإذن للإشعارات على iOS
  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );
  await GetStorage.init();

  // register controllers BEFORE building app
  final themeController = Get.put(ThemeController());
  final localeController = Get.put(LocaleController());
  final authController = Get.put(AuthController());
  final profileController = Get.put(ProfileController());
  final homeController = Get.put(HomeController());
  final tasksController = Get.put(TasksController());
  final applicationsController = Get.put(ApplicationsController());
  // final userController = Get.put(UserController());

  runApp(MyApp(
    initialThemeMode: themeController.currentThemeMode,
    initialLocale: localeController.currentLocale,
  ));
}

class MyApp extends StatefulWidget {
  final ThemeMode initialThemeMode;
  final Locale initialLocale;

  const MyApp({
    super.key,
    required this.initialThemeMode,
    required this.initialLocale,
  });

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    // setupFCM();
    super.initState();
  }
  // void setupFCM() async {
  //   FirebaseMessaging messaging = FirebaseMessaging.instance;
  //
  //   // الحصول على التوكن
  //   String? token = await messaging.getToken();
  //   print("FCM Token: $token");
  //   box.write('FCM_Token', token);
  //   // استقبال الرسائل في المقدمة
  //   FirebaseMessaging.onMessage.listen((RemoteMessage message) {
  //     final title = message.notification?.title ?? message.data['customTitle'];
  //     final body = message.notification?.body ?? message.data['customBody'];
  //     print('📩 Received message: $title');
  //   });
  //
  //
  //   // استقبال الرسائل عند فتح التطبيق من الإشعار
  //   FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
  //     print('🔔 Notification clicked: ${message.notification?.title}');
  //   });
  // }


@override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: MyBinding(),
      title: 'Gheras',
      translations: _AppTranslations(),
      locale: widget.initialLocale,
      fallbackLocale: const Locale('en'),
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: widget.initialThemeMode,
      home:  SplashScreen(),
    );
  }
}

class _AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en': en,
    'ar': ar,
  };
}



