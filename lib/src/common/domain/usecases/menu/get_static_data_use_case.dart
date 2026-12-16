import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/core.dart';
import '../../entities/menu/static_page_type_enum.dart';
import '../../repositories/menu_common_repository.dart';

@Injectable()
class GetStaticDataUseCase extends IUseCase<String, StaticPageTypeEnum> {
  final MenuCommonRepository _repository;

  GetStaticDataUseCase(this._repository);
  @override
  Future<Either<Failure, String>> call(StaticPageTypeEnum params) async {
    return await _repository.getStaticPageData(params);
  }
}
