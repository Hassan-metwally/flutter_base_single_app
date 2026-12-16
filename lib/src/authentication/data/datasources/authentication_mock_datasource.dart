import '../../domain/usecases/can_update_phone_use_case.dart';
import '../../domain/usecases/login_use_case.dart';
import '../../domain/usecases/register_use_case.dart';
import '../../domain/usecases/resend_otp_use_case.dart';
import '../../domain/usecases/verify_otp_use_case.dart';
import 'authentication_datasource.dart';

// @Injectable(as: AuthenticationDatasource)
class AuthenticationMockDatasource extends AuthenticationDatasource {
  static const _mockDelay = Duration(milliseconds: 400);

  Map<String, dynamic> get _mockUser => {
        'id': 1,
        'name': 'Mock User',
        'phone': '501234567',
        'avatar': null,
        'is_verified': true,
      };

  Map<String, dynamic> get _mockLoggedUserData => {
        'token': 'mock_access_token',
        'user': _mockUser,
      };

  @override
  Future<Map<String, dynamic>> login(LoginParams params) async {
    await Future<void>.delayed(_mockDelay);
    return {
      'message': 'OTP sent successfully',
      'data': _mockLoggedUserData,
    };
  }

  @override
  Future<Map<String, dynamic>> register(RegisterParams params) async {
    await Future<void>.delayed(_mockDelay);
    return {
      'message': 'Registered successfully',
      'data': null,
    };
  }

  @override
  Future<Map<String, dynamic>> verifyOtp(VerifyOtpParams params) async {
    await Future<void>.delayed(_mockDelay);
    return {
      'message': 'OTP verified successfully',
      'data': _mockLoggedUserData,
    };
  }

  @override
  Future<Map<String, dynamic>> resendOtp(ResendOtpParams params) async {
    await Future<void>.delayed(_mockDelay);
    return {
      'message': 'OTP resent successfully',
      'data': null,
    };
  }

  @override
  Future<Map<String, dynamic>> logOut() async {
    await Future<void>.delayed(_mockDelay);
    return {
      'message': 'Logged out successfully',
      'data': null,
    };
  }

  @override
  Future<dynamic> deleteAccount() async {
    await Future<void>.delayed(_mockDelay);
    return {
      'message': 'Account deleted successfully',
      'data': null,
    };
  }

  @override
  Future<Map<String, dynamic>> canUpdateMobile(CanUpdatePhoneParams params) async {
    await Future<void>.delayed(_mockDelay);
    return {
      'message': 'OTP sent successfully',
      'data': null,
    };
  }
}
