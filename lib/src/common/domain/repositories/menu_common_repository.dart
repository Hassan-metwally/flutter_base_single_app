import '../../../../core/core.dart';
import '../entities/menu/contact_us_entity.dart';
import '../entities/menu/static_page_type_enum.dart';
import '../usecases/menu/send_contact_us_message_use_case.dart';

abstract class MenuCommonRepository {
  DomainServiceType<String> getStaticPageData(StaticPageTypeEnum type);
  DomainServiceType<ContactUsEntity> getContactUsData();
  // DomainServiceType<List<FaqEntity>> getFaqList();
  DomainServiceType<void> sendContactUsMessage(SendContactUsMessageParams params);
  DomainServiceType<void> toggleNotificationEnable();
}
