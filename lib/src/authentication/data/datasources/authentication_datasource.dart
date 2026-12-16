import 'package:injectable/injectable.dart';

import '../../../../core/core.dart';
import '../../domain/usecases/register_use_case.dart';
import '../../domain/usecases/can_update_phone_use_case.dart';
import '../../domain/usecases/login_use_case.dart';
import '../../domain/usecases/resend_otp_use_case.dart';
import '../../domain/usecases/verify_otp_use_case.dart';

abstract class AuthenticationDatasource {
  Future<Map<String, dynamic>> login(LoginParams params);
  Future<Map<String, dynamic>> register(RegisterParams params);
  Future<Map<String, dynamic>> verifyOtp(VerifyOtpParams params);
  Future<Map<String, dynamic>> resendOtp(ResendOtpParams params);
  Future<Map<String, dynamic>> logOut();
  Future<dynamic> deleteAccount();
  Future<Map<String, dynamic>> canUpdateMobile(CanUpdatePhoneParams params);
}

@Injectable(as: AuthenticationDatasource)
class AuthenticationDatasourceImpl extends AuthenticationDatasource {
  final DioHelper _apiHelper;

  AuthenticationDatasourceImpl(this._apiHelper);

  @override
  Future<Map<String, dynamic>> login(LoginParams params) async {
    return await _apiHelper.post(url: ApiConstants.addToApiUrlPath("auth/login"), body: await params.toMap);
  }

  @override
  Future<Map<String, dynamic>> register(RegisterParams params) async {
    return await _apiHelper.post(url: ApiConstants.addToApiUrlPath("auth/register"), body: await params.toMap);
  }

  @override
  Future<Map<String, dynamic>> verifyOtp(VerifyOtpParams params) async {
    return await _apiHelper.post(url: ApiConstants.addToApiUrlPath("auth/verify-otp"), body: await params.toMap);
  }

  @override
  Future<Map<String, dynamic>> resendOtp(ResendOtpParams params) async {
    return await _apiHelper.post(url: ApiConstants.addToApiUrlPath("auth/resend-otp"), body: await params.toMap);
  }

  @override
  Future<Map<String, dynamic>> logOut() async {
    return await _apiHelper.post(url: ApiConstants.addToApiUrlPath("auth/logout"));
  }

  @override
  Future<dynamic> deleteAccount() async {
    return await _apiHelper.delete(url: ApiConstants.addToApiUrlPath("profile"));
  }

  @override
  Future<Map<String, dynamic>> canUpdateMobile(CanUpdatePhoneParams params) async {
    return await _apiHelper.post(url: ApiConstants.addToApiUrlPath("profile/change-phone"), body: params.toMap);
  }
}
