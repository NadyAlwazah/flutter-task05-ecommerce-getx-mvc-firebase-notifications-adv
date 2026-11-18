import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/classes/status_class.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_constants.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/app_strings.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/firestore_paths.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/constants/supabase_storage_paths.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/helpful_function/check_internet.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/helpful_function/pick_image.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/mixins/status_mixin.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/auth_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/firestore_services.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/core/services/supabase_storage_service.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/models/user_model.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/view/auth/signup/data/account_draft_dao.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/image_picker/image_picker_bottom_sheet.dart';
import 'package:flutter_task05_ecommerce_getx_mvc_firebase_notifications_adv/widgets/app_snackbar.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class SignupController extends GetxController with StatusMixin {
  final AuthService authService;
  final FirestoreServices firestore;
  final AccountDraftDao draftDao;
  final SupabaseStorageService storageService;
  SignupController({
    required this.authService,
    required this.firestore,
    required this.draftDao,
    required this.storageService,
  });

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final commercialNameController = TextEditingController();
  final commercialAccountController = TextEditingController();

  File? storeLicense;

  bool _isLoadingDraft = false;

  Timer? _draftTimer;

  @override
  void onInit() {
    super.onInit();
    _init();
  }

  Future<void> _init() async {
    await _loadDraft();
    nameController.addListener(_onFieldChanged);
    emailController.addListener(_onFieldChanged);
    commercialNameController.addListener(_onFieldChanged);
    commercialAccountController.addListener(_onFieldChanged);
  }

  @override
  void onClose() {
    if (_draftTimer?.isActive ?? false) {
      _draftTimer!.cancel();
      _saveDraftIfOffline(currentUserDraft);
    }

    nameController.removeListener(_onFieldChanged);
    emailController.removeListener(_onFieldChanged);
    commercialNameController.removeListener(_onFieldChanged);
    commercialAccountController.removeListener(_onFieldChanged);

    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    commercialNameController.dispose();
    commercialAccountController.dispose();
    super.onClose();
  }

  Future<void> signUp() async {
    if (status == StatusClass.isLoading) return;

    if (!formKey.currentState!.validate()) return;

    if (storeLicense == null) {
      AppSnackbar.error(AppStrings.pleaseUploadStoreLicense);
      return;
    }

    changeStatus(StatusClass.isLoading);

    if (!await checkInternet()) {
      await _saveDraftOffline();
      return;
    }

    final credential = await _createAccount();
    if (credential == null) return;
    final user = credential.user!;

    final licensePath = SupabaseStoragePaths.storeLicense(
      user.uid,
      storeLicense!.path,
    );

    final licenseUrl = await _uploadLicense(licensePath);
    if (licenseUrl == null) {
      await _rollbackAccount(user);
      return;
    }

    final saved = await _saveUser(user.uid, licenseUrl);

    if (!saved) {
      await storageService.deleteImage(
        bucket: AppConstants.storeLicensesBucket,
        path: licensePath,
      );
      await _rollbackAccount(user);
      return;
    }

    await draftDao.deleteDraft();

    await _clearLocalLicense();

    changeStatus(StatusClass.success);
    Get.back();
    AppSnackbar.success(AppStrings.signupSuccess);
  }

  Future<void> _loadDraft() async {
    _isLoadingDraft = true;

    final user = await draftDao.getDraft();

    if (user != null) {
      nameController.text = user.name;
      emailController.text = user.email;
      commercialNameController.text = user.commercialName;
      commercialAccountController.text = user.commercialAccount;

      if (user.storeLicense != null) {
        storeLicense = File(user.storeLicense!);
      }
    }

    _isLoadingDraft = false;

    update();
  }

  UserModel get currentUserDraft => UserModel(
    name: nameController.text.trim(),
    email: emailController.text.trim(),
    avatar: AppConstants.defaultAvatar,
    commercialName: commercialNameController.text.trim(),
    commercialAccount: commercialAccountController.text.trim(),
    storeLicense: storeLicense?.path,
  );

  Future<File> _persistImage(File image) async {
    final dir = await getApplicationDocumentsDirectory();
    final ext = p.extension(image.path);
    final name = SupabaseStoragePaths.storeLicenseName(ext);
    return image.copy('${dir.path}/$name');
  }

  Future<void> _saveDraftIfOffline([UserModel? draft]) async {
    if (_isLoadingDraft) return;

    final data = draft ?? currentUserDraft;

    final hasInternet = await checkInternet();

    if (hasInternet) return;

    await draftDao.saveDraft(data);
  }

  void _onFieldChanged() {
    _draftTimer?.cancel();

    _draftTimer = Timer(const Duration(seconds: 1), () => _saveDraftIfOffline);
  }

  Future<void> pickStoreLicense(ImageSource source) async {
    final image = await pickImage(source);

    if (image == null) return;

    await storeLicense?.delete(); // احذف الصورة القديمة (إن وجدت)
    storeLicense = await _persistImage(image);

    final hasInternet = await checkInternet();

    if (!hasInternet) {
      await draftDao.saveDraft(currentUserDraft);
    }

    update();
  }

  void showLicensePicker() {
    Get.bottomSheet(
      ImagePickerBottomSheet(
        onSelected: pickStoreLicense,
        title: AppStrings.uploadStoreLicense,
        subtitle: AppStrings.chooseHowYouWantToAddYourLicenseImage,
      ),
      backgroundColor: Colors.transparent,
    );
  }

  Future<void> _saveDraftOffline() async {
    await draftDao.saveDraft(currentUserDraft);
    changeStatus(StatusClass.init);
    AppSnackbar.success(AppStrings.dataSavedLocally);
  }

  Future<UserCredential?> _createAccount() async {
    final result = await authService.signUp(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );

    return result.fold(
      (failure) async {
        _handleFailure(failure.message);
        return null;
      },
      (credential) async {
        await credential.user?.updateDisplayName(nameController.text.trim());
        return credential;
      },
    );
  }

  Future<String?> _uploadLicense(String path) async {
    final result = await storageService.uploadImage(
      file: storeLicense!,
      bucket: AppConstants.storeLicensesBucket,
      path: path,
    );

    return result.fold((failure) {
      _handleFailure(failure.message);
      return null;
    }, (url) => url);
  }

  Future<bool> _saveUser(String uid, String licenseUrl) async {
    final user = UserModel(
      id: uid,
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      avatar: AppConstants.defaultAvatar,
      commercialName: commercialNameController.text.trim(),
      commercialAccount: commercialAccountController.text.trim(),
      storeLicense: licenseUrl,
    );

    final result = await firestore.setData(
      path: FirestorePaths.user(uid),
      data: user.toJson(),
    );

    return result.fold((failure) {
      _handleFailure(failure.message);
      return false;
    }, (_) => true);
  }

  void _handleFailure(String message) {
    changeStatus(StatusClass.getAnotherError(message: message));
    AppSnackbar.error(message);
    log(message);
  }

  Future<void> _rollbackAccount(User user) async {
    try {
      await user.delete();
    } catch (e) {
      log('Rollback failed: $e');
    }
  }

  Future<void> _clearLocalLicense() async {
    try {
      await storeLicense?.delete();
    } catch (e) {
      log('Failed to delete local license: $e');
    }
    storeLicense = null;
  }
}
