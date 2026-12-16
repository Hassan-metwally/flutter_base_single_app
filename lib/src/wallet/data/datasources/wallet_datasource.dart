import 'package:injectable/injectable.dart';

import '../../../../core/core.dart';
import '../../domain/usecase/get_wallet_history_use_case.dart';
import '../../domain/usecase/withdraw_balance_use_case.dart';

abstract class WalletDatasource {
  Future<Map<String, dynamic>> getWalletHistory(GetWalletHistoryParams params);
  Future<Map<String, dynamic>> withdrawBalance(WithdrawBalanceParams params);
  Future<Map<String, dynamic>> charageBalance(int amount);
  Future<Map<String, dynamic>> getBalance();
}

@Injectable(as: WalletDatasource)
class WalletDatasourceImpl extends WalletDatasource {
  final DioHelper dioHelper;

  WalletDatasourceImpl(this.dioHelper);

  @override
  Future<Map<String, dynamic>> getWalletHistory(GetWalletHistoryParams params) async {
    return await dioHelper.get(url: '/shared-api/v1/wallet/history', queryParameters: params.toMap());
  }

  @override
  Future<Map<String, dynamic>> withdrawBalance(WithdrawBalanceParams params) async {
    return await dioHelper.post(url: '/shared-api/v1/settlement-requests', body: params.toMap);
  }

  @override
  Future<Map<String, dynamic>> charageBalance(int amount) async {
    return await dioHelper.post(url: '/shared-api/v1/wallet/charge', body: {"amount": amount});
  }

  @override
  Future<Map<String, dynamic>> getBalance() async {
    return await dioHelper.get(url: '/shared-api/v1/wallet/balance');
  }
}
