import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../domain/entities/norification_entity.dart';
import '../../domain/usecases/get_notifications_use_case.dart';
import '../../domain/usecases/read_notification_usecase.dart';
import '../models/api_notification_model.dart';
import 'notification_data_source.dart';

// @Injectable(as: NotificationDataSource)
class NotificationMockDataSource implements NotificationDataSource {
  static const _mockDelay = Duration(milliseconds: 400);

  List<ApiNotificationModel> get _mockNotifications => [
        ApiNotificationModel(
          id: '1',
          title: 'Order Confirmed',
          body: 'Your order #12345 has been confirmed and is being prepared.',
          isRead: false,
          createdAt: DateTime.now().subtract(const Duration(minutes: 10)).toIso8601String(),
          notificationType: NotificationType.productOrder.json,
          redirectionId: 12345,
          type: NotificationType.productOrder,
        ),
        ApiNotificationModel(
          id: '2',
          title: 'Wallet Updated',
          body: 'You received a refund of 50.00 SAR.',
          isRead: false,
          createdAt: DateTime.now().subtract(const Duration(hours: 2)).toIso8601String(),
          notificationType: NotificationType.wallet.json,
          redirectionId: 1,
          type: NotificationType.wallet,
        ),
        ApiNotificationModel(
          id: '3',
          title: 'New Message',
          body: 'You have a new message from Support Agent.',
          isRead: true,
          createdAt: DateTime.now().subtract(const Duration(days: 1)).toIso8601String(),
          notificationType: NotificationType.chat.json,
          redirectionId: 2,
          type: NotificationType.chat,
        ),
        ApiNotificationModel(
          id: '4',
          title: 'Admin Notice',
          body: 'Scheduled maintenance tonight from 2 AM to 4 AM.',
          isRead: true,
          createdAt: DateTime.now().subtract(const Duration(days: 3)).toIso8601String(),
          notificationType: NotificationType.adminNotification.json,
          redirectionId: 0,
          type: NotificationType.adminNotification,
        ),
      ];

  @override
  Future<ApiPaginatedData<ApiNotificationModel>> getNotifications(GetNotificationsParams params) async {
    await Future<void>.delayed(_mockDelay);
    final items = _mockNotifications;
    return ApiPaginatedData(
      items: items,
      pageInfo: PageInfo(
        currentPage: params.page ?? 1,
        countPerPage: items.length,
        totalPages: 1,
        lastPage: 1,
        totalItemsCount: items.length,
      ),
    );
  }

  @override
  Future<Unit> markAllNotificationAsRead() async {
    await Future<void>.delayed(_mockDelay);
    return unit;
  }

  @override
  Future<int> getUnreadNotificationsCount() async {
    await Future<void>.delayed(_mockDelay);
    return _mockNotifications.where((n) => n.isRead == false).length;
  }

  @override
  Future<Unit> readNotification(ReadNotificationParams params) async {
    await Future<void>.delayed(_mockDelay);
    return unit;
  }
}
