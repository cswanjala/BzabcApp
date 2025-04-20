import 'package:bzabcflutter/app/data/remote/auth_remote_data_source/auth_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/auth_remote_data_source/auth_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/remote/user_remote_data_source/user_remote_data_source.dart';
import 'package:bzabcflutter/app/data/remote/user_remote_data_source/user_remote_data_source_impl.dart';
import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository.dart';
import 'package:bzabcflutter/app/data/repository/auth_repository/auth_repository_impl.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository.dart';
import 'package:bzabcflutter/app/data/repository/user_repository/user_repository_impl.dart';
import 'package:bzabcflutter/app/modules/qr_code_scanner/controllers/qr_code_scanner_controller.dart';
import 'package:get/get.dart';

class QrCodeScannerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QrCodeScannerController>(
      () => QrCodeScannerController(),
      // tag: (LoginController).toString(),
    );
    Get.lazyPut<UserRemoteDataSource>(
      () => UserRemoteDataSourceImpl(),
      tag: (UserRemoteDataSource).toString(),
    );

    Get.lazyPut<UserRepository>(
      () => UserRepositoryImpl(),
      tag: (UserRepository).toString(),
    );

    Get.lazyPut<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(),
      tag: (AuthRemoteDataSource).toString(),
    );

    Get.lazyPut<AuthRepository>(
      () => AuthRepositoryImpl(),
      tag: (AuthRepository).toString(),
    );
  }
}
