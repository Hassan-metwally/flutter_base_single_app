import 'package:injectable/injectable.dart';

import '../../../../core/core.dart';
import '../../domain/usecases/update_profile_use_case.dart';

abstract class MoreDatasource {
  Future<Map<String, dynamic>> getProfileData();
  Future<Map<String, dynamic>> updateProfileData(UpdateProfileParams params);
}

@Injectable(as: MoreDatasource)
class MoreDatasourceImpl extends MoreDatasource {
  final DioHelper _apiHelper;

  MoreDatasourceImpl(this._apiHelper);

  @override
  Future<Map<String, dynamic>> getProfileData() async {
    return await _apiHelper.get(url: ApiConstants.addToApiUrlPath("profile"));
  }

  @override
  Future<Map<String, dynamic>> updateProfileData(UpdateProfileParams params) async {
    return await _apiHelper.post(url: ApiConstants.addToApiUrlPath("profile"), body: params.toMap);
  }
}
