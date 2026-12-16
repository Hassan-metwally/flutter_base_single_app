import '../../../../core/core.dart';
import '../../../common/domain/entities/invoice_entity.dart';
import '../entities/balance_entity.dart';
import '../entities/transaction_entity.dart';
import '../usecase/get_wallet_history_use_case.dart';
import '../usecase/withdraw_balance_use_case.dart';

abstract class WalletRepository {
  DomainServiceType<PaginatedData<TransactionEntity>> getWalletHistory(GetWalletHistoryParams params);
  DomainServiceType<BalanceEntity> getBalance();
  DomainServiceType<void> withdrawBalance(WithdrawBalanceParams params);
  DomainServiceType<InvoiceEntity> charageBalance(int amount);
}
