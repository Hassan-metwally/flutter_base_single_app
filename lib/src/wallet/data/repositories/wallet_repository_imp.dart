import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/core.dart';
import '../../../common/data/models/api_invoice_model.dart';
import '../../../common/domain/entities/invoice_entity.dart';
import '../../domain/entities/balance_entity.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/wallet_repository.dart';
import '../../domain/usecase/get_wallet_history_use_case.dart';
import '../../domain/usecase/withdraw_balance_use_case.dart';
import '../datasources/wallet_datasource.dart';
import '../models/api_balance_model.dart';
import '../models/api_transaction_model.dart';

@Injectable(as: WalletRepository)
class WalletRepositoryImp implements WalletRepository {
  final WalletDatasource _dataSource;

  const WalletRepositoryImp(this._dataSource);

  @override
  DomainServiceType<PaginatedData<TransactionEntity>> getWalletHistory(GetWalletHistoryParams params) async {
    return await failureCollect(() async {
      final result = await _dataSource.getWalletHistory(params);
      final data = ApiPaginatedData.fromJson(result, getData: (data) => data.map((e) => ApiTransactionModel.fromJson(e)).toList());
      return Right(data.map((e) => e.map));
    });
  }

  @override
  DomainServiceType<void> withdrawBalance(WithdrawBalanceParams params) async {
    return await failureCollect(() async {
      await _dataSource.withdrawBalance(params);
      return const Right(null);
    });
  }

  @override
  DomainServiceType<InvoiceEntity> charageBalance(int amount) async {
    return await failureCollect(() async {
      final response = await _dataSource.charageBalance(amount);
      final invoice = ApiInvoiceModel.fromJson(response["data"]);
      return Right(invoice.map);
    });
  }

  @override
  DomainServiceType<BalanceEntity> getBalance() async {
    return await failureCollect(() async {
      final response = await _dataSource.getBalance();
      final balance = ApiBalanceModel.fromJson(response["data"]);
      return Right(balance.map);
    });
  }
}
