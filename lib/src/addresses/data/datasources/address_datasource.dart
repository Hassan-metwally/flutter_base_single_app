import 'package:injectable/injectable.dart';

import '../../../../core/core.dart';
import '../../domain/params/address_params.dart';
import '../../domain/usecases/delete_location_use_case.dart';
import '../../domain/usecases/get_addresses_use_case.dart';

abstract class AddressDatasource {
  Future<Map<String, dynamic>> addLocation(AddressParams params);
  Future<dynamic> deleteLocation(DeleteLocationParams params);
  Future<Map<String, dynamic>> getAddresses(GetAddressesParams params);
  Future<Map<String, dynamic>> updateAdressInAdressList(AddressParams params);
}

@Injectable(as: AddressDatasource)
class AddressDatasourceImpl extends AddressDatasource {
  final DioHelper _dioHelper;

  AddressDatasourceImpl(this._dioHelper);

  @override
  Future<Map<String, dynamic>> addLocation(AddressParams params) async {
    return await _dioHelper.post(url: ApiConstants.addToApiUrlPath('addresses'), body: params.toMap());
  }

  @override
  Future<dynamic> deleteLocation(DeleteLocationParams params) async {
    return await _dioHelper.delete(url: ApiConstants.addToApiUrlPath('addresses/${params.id}'));
  }

  @override
  Future<Map<String, dynamic>> getAddresses(GetAddressesParams params) async {
    return await _dioHelper.get(url: ApiConstants.addToApiUrlPath('addresses'), queryParameters: params.toMap());
  }

  @override
  Future<Map<String, dynamic>> updateAdressInAdressList(AddressParams params) async {
    return await _dioHelper.post(url: ApiConstants.addToApiUrlPath('addresses/${params.id}'), body: params.toMap());
  }
}
