import '../../../../core/core.dart';
import '../../../chat/data/models/api_chat_message_model.dart';
import '../../../chat/data/models/api_message_author.dart';
import '../../domain/usecases/get_chats_inbox_usecase.dart';
import '../models/api_chats_inbox_model.dart';
import 'chats_inbox_datasource.dart';

// @Injectable(as: ChatsInboxDatasource)
class ChatsInboxMockDatasource extends ChatsInboxDatasource {
  static const _mockDelay = Duration(milliseconds: 400);

  List<ApiChatInboxModel> get _mockItems {
    final now = DateTime.now();
    return [
      ApiChatInboxModel(
        id: 1,
        type: 'order',
        orderId: '12345',
        unreadCount: 2,
        user: const ApiMessageAuthor(
          id: 10,
          name: 'Support Agent',
          avatar: 'https://i.pravatar.cc/150?u=10',
          type: 'provider',
        ),
        lastMessageEntity: ApiChatMessageModel(
          id: 101,
          type: 'text',
          messageText: 'Your order is on the way.',
          messageType: 'text',
          isRead: false,
          author: const ApiMessageAuthor(
            id: 10,
            name: 'Support Agent',
            avatar: 'https://i.pravatar.cc/150?u=10',
            type: 'provider',
          ),
          createdAt: now.subtract(const Duration(minutes: 5)),
        ),
        messages: const [],
      ),
      ApiChatInboxModel(
        id: 2,
        type: 'help',
        orderId: '12346',
        unreadCount: 0,
        user: const ApiMessageAuthor(
          id: 11,
          name: 'John Doe',
          avatar: 'https://i.pravatar.cc/150?u=11',
          type: 'client',
        ),
        lastMessageEntity: ApiChatMessageModel(
          id: 102,
          type: 'text',
          messageText: 'Thanks for your help!',
          messageType: 'text',
          isRead: true,
          author: const ApiMessageAuthor(
            id: 11,
            name: 'John Doe',
            avatar: 'https://i.pravatar.cc/150?u=11',
            type: 'client',
          ),
          createdAt: now.subtract(const Duration(hours: 2)),
        ),
        messages: const [],
      ),
      ApiChatInboxModel(
        id: 3,
        type: 'order',
        orderId: '12347',
        unreadCount: 1,
        user: const ApiMessageAuthor(
          id: 12,
          name: 'Delivery Partner',
          avatar: 'https://i.pravatar.cc/150?u=12',
          type: 'provider',
        ),
        lastMessageEntity: ApiChatMessageModel(
          id: 103,
          type: 'text',
          messageText: 'I am at the gate.',
          messageType: 'text',
          isRead: false,
          author: const ApiMessageAuthor(
            id: 12,
            name: 'Delivery Partner',
            avatar: 'https://i.pravatar.cc/150?u=12',
            type: 'provider',
          ),
          createdAt: now.subtract(const Duration(days: 1)),
        ),
        messages: const [],
      ),
    ];
  }

  @override
  Future<ApiPaginatedData<ApiChatInboxModel>> getChatsInbox(GetChatLogsParams params) async {
    await Future<void>.delayed(_mockDelay);
    final items = _mockItems;
    return ApiPaginatedData(
      items: items,
      pageInfo: PageInfo(
        currentPage: params.page,
        countPerPage: items.length,
        totalPages: 1,
        lastPage: 1,
        totalItemsCount: items.length,
      ),
    );
  }
}
