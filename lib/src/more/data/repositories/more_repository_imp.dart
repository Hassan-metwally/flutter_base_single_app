import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/core.dart';
import '../../../common/data/models/users/api_client_model.dart';
import '../../../common/domain/entities/users/client_entity.dart';
import '../../domain/repositories/client_more_repository.dart';
import '../../domain/usecases/update_profile_use_case.dart';
import '../datasources/more_datasource.dart';

@Injectable(as: MoreRepository)
class MoreRepositoryImp implements MoreRepository {
  final MoreDatasource _dataSource;
  final SecureStorageRepository _secureStorage;

  const MoreRepositoryImp(this._dataSource, this._secureStorage);
  @override
  DomainServiceType<ClientEntity> getProfileData() async {
    return await failureCollect<ClientEntity>(() async {
      final result = await _dataSource.getProfileData();
      final data = ApiClientModel.fromJson(result['data']['user']);
      return Right(data.map);
    });
  }

  @override
  DomainServiceType<ClientEntity> updateProfileData(UpdateProfileParams params) async {
    return await failureCollect<ClientEntity>(() async {
      final result = await _dataSource.updateProfileData(params);
      final ClientEntity data = ApiClientModel.fromJson(result['data']['user']).map;
      await _secureStorage.setCachedUser(data.mapToCacheEntity);
      return Right(data);
    });
  }
}
