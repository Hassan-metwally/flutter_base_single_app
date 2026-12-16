import '../../../../core/core.dart';
import '../../../common/domain/entities/users/client_entity.dart';
import '../usecases/update_profile_use_case.dart';

abstract class MoreRepository {
  DomainServiceType<ClientEntity> getProfileData();
  DomainServiceType<ClientEntity> updateProfileData(UpdateProfileParams params);
}
