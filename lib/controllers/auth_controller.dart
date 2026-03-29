import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:nomou/Screens/Students/student_main_screen.dart';
import 'package:nomou/controllers/profile_controller.dart';
import '../Screens/Company/company_main_screen.dart';
import '../Screens/FCM/services.dart';
import '../models/user_model.dart';

class AuthController extends GetxController {
  final _box = GetStorage();
  static const _key = 'rememberMe';
  void _saveToBox(bool value) => _box.write(_key, value);

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final box = GetStorage();

  var isLoading = false.obs;

  final isRememberMeChecked = false.obs;

  setIsRememberMeChecked(bool val){
    isRememberMeChecked.value=val;
    _saveToBox(val);
  }

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      //  تسجيل الدخول عبر Firebase Auth
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      final uid = userCredential.user?.uid;
      if (uid == null) throw Exception("User not found");

      //  جلب بيانات المستخدم من Firestore
      final doc = await _firestore.collection('Users').doc(uid).get();
      if (!doc.exists) {
        throw Exception("User data not found in Firestore");
      }

      final userData = UserModel.fromJson(doc.data()!);

      //  تخزين بيانات المستخدم محلياً
      box.write('user', userData.toJson());
      box.write('uid', uid);
      saveTokenToDatabase();

      Get.snackbar("success".tr, "logged_in_successfully".tr,
          snackPosition: SnackPosition.BOTTOM);

      //  الانتقال إلى الصفحة التالية حسب النوع
      if (userData.type == "student") {
        Get.offAll(() => const MainStdScreen());
      } else {
        Get.offAll(() => const MainCompanyScreen());
      }
    } on FirebaseAuthException catch (e) {
      String message = "login_failed".tr;
      if (e.code == 'user-not-found') message = "no_user_found_for_this_email".tr;
      if (e.code == 'wrong-password') message = "wrong_password".tr;

      Get.snackbar("error".tr, message, snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar("error".tr, e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String type, // student or company
    required String phone,
    int? age,
    String? companyType,
    String? faculty,
    String? universityName,
    int? idNumber,
  }) async {
    try {
      isLoading.value = true;

      //  تسجيل مستخدم جديد عبر Firebase Auth
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      final uid = userCredential.user?.uid;
      if (uid == null) throw Exception("Failed to create user");

      //  إنشاء مستند جديد في Firestore
      final userData = {
        'uid': uid,
        'name': name,
        'email': email,
        'type': type,
        'phone': phone,
        'age': age,
        'companyType': companyType,
        'faculty': faculty,
        'universityName': universityName,
        'idNumber': idNumber,
        'createdAt': FieldValue.serverTimestamp(),
        "certificates": [],
        "aboutMe": '',
        "isOnline": true,
        "photo": null,
        "cvBase64": null,
        "location": '',
      };

      await _firestore.collection('Users').doc(uid).set(userData);

      //  تخزين البيانات محليًا
      box.write('user', userData);
      box.write('uid', uid);

      Get.snackbar("success".tr, "account_created_successfully".tr,
          snackPosition: SnackPosition.BOTTOM);

      //  الانتقال إلى الصفحة التالية حسب النوع
      if (type == "student") {
        Get.offAll(() => const MainStdScreen());
      } else {
        ProfileController profileController=Get.find();
        profileController.userPhoto = '';
        profileController.certificates = [];
        profileController.aboutMe = '';
        Get.offAll(() => const MainCompanyScreen());
      }
    } on FirebaseAuthException catch (e) {
      String message = "registration_failed".tr;
      if (e.code == 'email-already-in-use') message = "email-already-in-use".tr;
      if (e.code == 'weak-password') message = "weak-password".tr;

      Get.snackbar("error".tr, message, snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar("error".tr, e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }



  Future<void> updateStudentAccount({
    required String name,
    required String phone,
    required int age,
    required String faculty,
    required String universityName,
    required int idNumber,
    required String aboutMe,
  }) async {
    try {
      isLoading.value = true;

      final uid = box.read('uid');
      if (uid == null) throw Exception("User not logged");

      await _firestore.collection('Users').doc(uid).update({
        'name': name,
        'phone': phone,
        'age': age,
        'faculty': faculty,
        'universityName': universityName,
        'idNumber': idNumber,
        "aboutMe": aboutMe,
      });

      // Update locally stored user data
      final userData = box.read('user') ?? {};
      userData['name'] = name;
      userData['phone'] = phone;
      userData['age'] = age;
      userData['faculty'] = faculty;
      userData['universityName'] = universityName;
      userData['idNumber'] = idNumber;
      userData["aboutMe"] = aboutMe;
      box.write('user', userData);

      Get.snackbar('success'.tr, 'account_updated_successfully'.tr);
      Get.offAll(() => MainStdScreen());

    } catch (e) {
      Get.snackbar('error'.tr, e.toString());
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> updateCompanyAccount({
    required String name,
    required String phone,
    required String location,
    required String companyType,
    required String aboutMe,
  }) async {
    try {
      isLoading.value = true;

      final uid = box.read('uid');
      if (uid == null) throw Exception("User not logged");

      await _firestore.collection('Users').doc(uid).update({
        'name': name,
        'phone': phone,
        'companyType': companyType,
        'location': location,
        "aboutMe": aboutMe,
      });

      // Update locally stored user data
      final userData = box.read('user') ?? {};
      userData['name'] = name;
      userData['phone'] = phone;
      userData['location'] = location;
      userData['companyType'] = companyType;
      userData["aboutMe"] = aboutMe;
      box.write('user', userData);

      Get.snackbar('success'.tr, 'account_updated_successfully'.tr);
      Get.offAll(() => MainCompanyScreen());

    } catch (e) {
      Get.snackbar('error'.tr, e.toString());
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> sendPasswordReset(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }
}
