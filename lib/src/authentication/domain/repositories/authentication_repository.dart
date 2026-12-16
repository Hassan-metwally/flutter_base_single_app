import '../../../../core/core.dart';
import '../entities/user_entity.dart';
import '../usecases/register_use_case.dart';
import '../usecases/can_update_phone_use_case.dart';
import '../usecases/login_use_case.dart';
import '../usecases/resend_otp_use_case.dart';
import '../usecases/verify_otp_use_case.dart';

abstract class AuthenticationRepository {
  DomainServiceType<UserEntity> login(LoginParams params);
  DomainServiceType<void> register(RegisterParams params);
  DomainServiceType<void> verifyOtp(VerifyOtpParams params);
  DomainServiceType<void> resendOtp(ResendOtpParams params);
  DomainServiceType<void> canUpdateMobile(CanUpdatePhoneParams params);
  DomainServiceType<void> logOut();
  DomainServiceType<void> deleteAccount();
  // DomainServiceType<void> resetPassword(ResetPasswordParams params);
  // DomainServiceType<void> forgotPassword(ForgotPasswordParams params);
  // DomainServiceType<void> updatePassword(UpdatePasswordParams params);
}
