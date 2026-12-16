import '../../../authentication/data/models/api_user_model.dart';
import '../../domain/entities/menu/static_page_type_enum.dart';
import '../../domain/usecases/menu/send_contact_us_message_use_case.dart';
import 'menu_common_datasource.dart';

// @Injectable(as: MenuCommonDatasource)
class MenuCommonMockDatasource extends MenuCommonDatasource {
  static const _mockDelay = Duration(milliseconds: 400);

  @override
  Future<String> getStaticPageData(StaticPageTypeEnum type) async {
    await Future<void>.delayed(_mockDelay);
    return switch (type) {
      StaticPageTypeEnum.aboutUs =>
        '<h1>About Us</h1><p>This is mock about us content for local development.</p>',
      StaticPageTypeEnum.termsAndConditions =>
        '<h1>Terms & Conditions</h1><p>This is mock terms and conditions content.</p>',
      StaticPageTypeEnum.privacyPolicy =>
        '<h1>Privacy Policy</h1><p>This is mock privacy policy content.</p>',
    };
  }

  @override
  Future<Map<String, dynamic>> getContactUsData() async {
    await Future<void>.delayed(_mockDelay);
    return {
      'email': 'support@example.com',
      'x_link': 'https://x.com/example',
      'tiktok_link': 'https://tiktok.com/@example',
      'instagram_link': 'https://instagram.com/example',
      'facebook_link': 'https://facebook.com/example',
      'snapchat_link': 'https://snapchat.com/add/example',
      'youtube_link': 'https://youtube.com/@example',
      'app_provider': 'https://apps.apple.com/app/example',
      'play_provider': 'https://play.google.com/store/apps/details?id=com.example',
      'contact_numbers': ['+966501234567', '+966509876543'],
      'whatsapp_number': ['+966501234567'],
    };
  }

  @override
  Future<void> sendContactUsMessage(SendContactUsMessageParams params) async {
    await Future<void>.delayed(_mockDelay);
  }

  @override
  Future<ApiUserModel> toggleNotificationEnable() async {
    await Future<void>.delayed(_mockDelay);
    return const ApiUserModel(
      id: 1,
      name: 'Mock User',
      mobile: '501234567',
      avatar: null,
      isVerified: true,
    );
  }
}
