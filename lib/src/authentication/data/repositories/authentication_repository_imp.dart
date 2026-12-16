import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/core.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/authentication_repository.dart';
import '../../domain/usecases/register_use_case.dart';
import '../../domain/usecases/can_update_phone_use_case.dart';
import '../../domain/usecases/login_use_case.dart';
import '../../domain/usecases/resend_otp_use_case.dart';
import '../../domain/usecases/verify_otp_use_case.dart';
import '../datasources/authentication_datasource.dart';
import '../models/api_authentication_response.dart';
import '../models/api_user_model.dart';

@Injectable(as: AuthenticationRepository)
class AuthenticationRepositoryImp implements AuthenticationRepository {
  final AuthenticationDatasource _dataSource;
  final SecureStorageRepository _secureStorageRepository;

  const AuthenticationRepositoryImp(this._dataSource, this._secureStorageRepository);

  @override
  DomainServiceType<UserEntity> login(LoginParams params) async {
    return await failureCollect(() async {
      final response = await _dataSource.login(params);
      final user = ApiLoggedUserResponse.fromJson(response['data']);
      return Right(user.user.map);
    });
  }

  @override
  DomainServiceType<void> register(RegisterParams params) async {
    return await failureCollect(() async {
      await _dataSource.register(params);
      return const Right(null);
    });
  }

  @override
  DomainServiceType<void> verifyOtp(VerifyOtpParams params) async {
    return await failureCollect<void>(() async {
      switch (params.verifyCase) {
        case OtpScreenCaseEnum.register:
        case OtpScreenCaseEnum.login:
          final result = await _dataSource.verifyOtp(params);
          final UserEntity user = ApiUserModel.fromJson(result['data']['user']).map;
          await _secureStorageRepository.setCachedUser(user.mapToCacheEntity);
          final token = ApiLoggedUserResponse.fromJson(result['data']);
          await _secureStorageRepository.setToken(token.getAsValidTokenModel);
          break;
        case OtpScreenCaseEnum.changePhone:
          final result = await _dataSource.verifyOtp(params);
          await _secureStorageRepository.deleteToken();
          await _secureStorageRepository.deleteCachedUser();
          final userAndToken = ApiLoggedUserResponse.fromJson(result['data']);
          await _secureStorageRepository.setToken(userAndToken.getAsValidTokenModel);
          await _secureStorageRepository.setCachedUser(userAndToken.user.map.mapToCacheEntity);
          break;
      }
      return const Right(null);
    });
  }

  @override
  DomainServiceType<void> resendOtp(ResendOtpParams params) async {
    return await failureCollect<void>(() async {
      await _dataSource.resendOtp(params);
      return const Right(null);
    });
  }

  @override
  DomainServiceType<void> logOut() async {
    return await failureCollect<void>(() async {
      await _dataSource.logOut();
      await _secureStorageRepository.deleteAllCache();
      return const Right(null);
    });
  }

  @override
  Future<Either<Failure, void>> deleteAccount() async {
    return await failureCollect<void>(() async {
      await _dataSource.deleteAccount();
      await _secureStorageRepository.deleteAllCache();
      return const Right(null);
    });
  }

  @override
  DomainServiceType<void> canUpdateMobile(CanUpdatePhoneParams params) async {
    return await failureCollect<void>(() async {
      await _dataSource.canUpdateMobile(params);
      return const Right(null);
    });
  }

  /// Common Services
  ///

  // @override
  // DomainServiceType<void> forgotPassword(ForgotPasswordParams params) async {
  //   return await failureCollect<void>(() async {
  //     final result = await _apiHelper.post(url: "auth/forget-password", body: params.toMap);
  //     final tokenValue = result["data"]["access_token"];
  //     final token = TokenModel.forSingleSession(token: tokenValue);
  //     await _secureStorageRepository.setToken(token);
  //     return const Right(null);
  //   });
  // }

  // @override
  // DomainServiceType<void> resetPassword(ResetPasswordParams params) async {
  //   return await failureCollect<void>(() async {
  //     await _apiHelper.post(url: "auth/reset-password", body: params.toMap);
  //     await _secureStorageRepository.deleteAllCache();
  //     return const Right(null);
  //   });
  // }

  // @override
  // DomainServiceType<void> updatePassword(UpdatePasswordParams params) async {
  //   return await failureCollect<void>(() async {
  //     await _apiHelper.post(url: "auth/change-password", body: params.toMap);
  //     await _secureStorageRepository.deleteAllCache();
  //     return const Right(null);
  //   });
  // }
}
