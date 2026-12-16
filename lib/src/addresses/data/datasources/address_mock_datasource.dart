import '../../domain/params/address_params.dart';
import '../../domain/usecases/delete_location_use_case.dart';
import '../../domain/usecases/get_addresses_use_case.dart';
import 'address_datasource.dart';

// @Injectable(as: AddressDatasource)
class AddressMockDatasource extends AddressDatasource {
  static const _mockDelay = Duration(milliseconds: 400);

  Map<String, dynamic> _mockAddress({
    int id = 1,
    String building = 'Building 12',
    String district = 'Al Olaya',
    String lat = '24.7136',
    String lng = '46.6753',
    String address = 'King Fahd Road, Riyadh',
  }) =>
      {
        'id': id,
        'building': building,
        'district': district,
        'lat': lat,
        'lng': lng,
        'address': address,
        'city': {'id': 1, 'name': 'Riyadh'},
      };

  List<Map<String, dynamic>> get _mockAddresses => [
        _mockAddress(),
        _mockAddress(
          id: 2,
          building: 'Villa 5',
          district: 'Al Rawdah',
          lat: '21.5433',
          lng: '39.1728',
          address: 'Prince Sultan Street, Jeddah',
        ),
        _mockAddress(
          id: 3,
          building: 'Apartment 8',
          district: 'Al Corniche',
          lat: '26.4207',
          lng: '50.0888',
          address: 'Gulf Road, Dammam',
        ),
      ];

  @override
  Future<Map<String, dynamic>> addLocation(AddressParams params) async {
    await Future<void>.delayed(_mockDelay);
    return {
      'message': 'Address added successfully',
      'data': {
        'address': _mockAddress(
          id: DateTime.now().millisecondsSinceEpoch,
          building: params.building.text,
          district: params.district.text,
          lat: params.lat.toString(),
          lng: params.lng.toString(),
          address: params.address,
        ),
      },
    };
  }

  @override
  Future<dynamic> deleteLocation(DeleteLocationParams params) async {
    await Future<void>.delayed(_mockDelay);
    return {'message': 'Address deleted successfully'};
  }

  @override
  Future<Map<String, dynamic>> getAddresses(GetAddressesParams params) async {
    await Future<void>.delayed(_mockDelay);
    final items = _mockAddresses;
    return {
      'data': {
        'data': items,
        'meta': {
          'current_page': params.page,
          'per_page': items.length,
          'last_page': 1,
          'total': items.length,
          'to': 1,
        },
      },
    };
  }

  @override
  Future<Map<String, dynamic>> updateAdressInAdressList(AddressParams params) async {
    await Future<void>.delayed(_mockDelay);
    return {
      'message': 'Address updated successfully',
      'data': {
        'address': _mockAddress(
          id: params.id ?? 1,
          building: params.building.text,
          district: params.district.text,
          lat: params.lat.toString(),
          lng: params.lng.toString(),
          address: params.address,
        ),
      },
    };
  }
}
