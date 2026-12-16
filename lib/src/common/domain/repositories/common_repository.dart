import '../../../../core/core.dart';
import '../entities/city_entity.dart';
import '../entities/common_entity.dart';

abstract class CommonRepository {
  DomainServiceType<AppLanguageEnum> changeLanguage(AppLanguageEnum lang);
  DomainServiceType<List<CityEntity>> getCities();
  DomainServiceType<List<CommonEntity>> getServices();
  DomainServiceType<List<CommonEntity>> getBanks();
}
