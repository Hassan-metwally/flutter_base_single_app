import '../../domain/entities/chat_information_entity.dart';
import '../../domain/entities/chat_page_input.dart';
import '../../domain/entities/chat_user_type_enum.dart';
import '../../domain/entities/message_auther.dart';
import '../../domain/use_cases/get_chat_messages_use_case.dart';
import '../../domain/use_cases/send_chat_message_use_case.dart';
import '../models/api_chat_message_model.dart';
import '../models/api_message_author.dart';
import 'chat_data_source.dart';

// @Injectable(as: ChatDataSource)
class ChatMockDataSource implements ChatDataSource {
  static const _mockDelay = Duration(milliseconds: 400);

  static const _currentUser = ApiMessageAuthor(
    id: 1,
    name: 'Mock User',
    avatar: 'https://i.pravatar.cc/150?u=1',
    type: 'client',
  );

  static const _otherUser = ApiMessageAuthor(
    id: 2,
    name: 'Support Agent',
    avatar: 'https://i.pravatar.cc/150?u=2',
    type: 'provider',
  );

  List<ApiChatMessageModel> get _mockMessages {
    final now = DateTime.now();
    return [
      ApiChatMessageModel(
        id: 1,
        type: 'text',
        messageText: 'Hello! How can I help you today?',
        messageType: 'text',
        isRead: true,
        author: _otherUser,
        createdAt: now.subtract(const Duration(minutes: 30)),
      ),
      ApiChatMessageModel(
        id: 2,
        type: 'text',
        messageText: 'I have a question about my order.',
        messageType: 'text',
        isRead: true,
        author: _currentUser,
        createdAt: now.subtract(const Duration(minutes: 25)),
      ),
      ApiChatMessageModel(
        id: 3,
        type: 'text',
        messageText: 'Sure, could you share your order number?',
        messageType: 'text',
        isRead: true,
        author: _otherUser,
        createdAt: now.subtract(const Duration(minutes: 20)),
      ),
      ApiChatMessageModel(
        id: 4,
        type: 'text',
        messageText: 'It is #12345.',
        messageType: 'text',
        isRead: false,
        author: _currentUser,
        createdAt: now.subtract(const Duration(minutes: 15)),
      ),
    ];
  }

  @override
  Future<IChatDetailsEntity> getChatInformation(IChatPageInput params) async {
    await Future<void>.delayed(_mockDelay);
    return ClientChatDetailsEntity(
      id: params.chatId ?? params.orderId,
      currentUser: MessageAuthor(
        id: _currentUser.id ?? 0,
        name: _currentUser.name ?? '',
        avatar: _currentUser.avatar ?? '',
        type: ChatUserTypeEnum.fromJson(_currentUser.type),
      ),
      otherUser: MessageAuthor(
        id: _otherUser.id ?? 0,
        name: _otherUser.name ?? '',
        avatar: _otherUser.avatar ?? '',
        type: ChatUserTypeEnum.fromJson(_otherUser.type),
      ),
    );
  }

  @override
  Future<List<ApiChatMessageModel>> getMessages(GetChatMessagesParams params) async {
    await Future<void>.delayed(_mockDelay);
    return _mockMessages;
  }

  @override
  Future<ApiChatMessageModel> sendMessage(SendChatMessageParams params) async {
    await Future<void>.delayed(_mockDelay);
    return ApiChatMessageModel(
      id: DateTime.now().millisecondsSinceEpoch,
      type: params.messageType.jsonValue,
      messageText: params.message,
      attachments: params.media,
      messageType: params.messageType.jsonValue,
      isRead: false,
      author: _currentUser,
      createdAt: DateTime.now(),
    );
  }

  @override
  Future<void> setMessagesAsRead(int orderId) async {
    await Future<void>.delayed(_mockDelay);
  }
}
