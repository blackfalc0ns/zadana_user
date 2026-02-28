// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get error_no_internet_connection => 'لا يوجد اتصال بالإنترنت';

  @override
  String get error_no_internet_connection_desc =>
      'يرجى التحقق من اتصالك بالإنترنت والمحاولة مرة أخرى';

  @override
  String get error_connection_timeout => 'انتهت مهلة الاتصال';

  @override
  String get error_connection_timeout_desc =>
      'استغرق الاتصال وقتاً طويلاً. يرجى المحاولة مرة أخرى';

  @override
  String get error_receive_timeout => 'انتهت مهلة الاستقبال';

  @override
  String get error_receive_timeout_desc =>
      'استغرق الخادم وقتاً طويلاً للرد. يرجى المحاولة مرة أخرى';

  @override
  String get error_send_timeout => 'انتهت مهلة الإرسال';

  @override
  String get error_send_timeout_desc =>
      'فشل في إرسال البيانات إلى الخادم. يرجى المحاولة مرة أخرى';

  @override
  String get error_server_error => 'خطأ في الخادم';

  @override
  String get error_server_error_desc =>
      'حدث خطأ في الخادم. يرجى المحاولة لاحقاً';

  @override
  String get error_internal_server_error => 'خطأ داخلي في الخادم';

  @override
  String get error_internal_server_error_desc =>
      'واجه الخادم خطأ داخلي. يرجى المحاولة لاحقاً';

  @override
  String get error_bad_gateway => 'بوابة سيئة';

  @override
  String get error_bad_gateway_desc =>
      'تلقى الخادم استجابة غير صالحة. يرجى المحاولة لاحقاً';

  @override
  String get error_service_unavailable => 'الخدمة غير متاحة';

  @override
  String get error_service_unavailable_desc =>
      'الخدمة غير متاحة مؤقتاً. يرجى المحاولة لاحقاً';

  @override
  String get error_gateway_timeout => 'انتهت مهلة البوابة';

  @override
  String get error_gateway_timeout_desc =>
      'انتهت مهلة البوابة. يرجى المحاولة لاحقاً';

  @override
  String get error_bad_request => 'طلب خاطئ';

  @override
  String get error_bad_request_desc =>
      'يحتوي الطلب على بيانات غير صالحة. يرجى التحقق من المدخلات';

  @override
  String get error_unauthorized => 'غير مصرح للوصول';

  @override
  String get error_unauthorized_desc =>
      'أنت غير مصرح للوصول إلى هذا المورد. يرجى تسجيل الدخول مرة أخرى';

  @override
  String get error_forbidden => 'الوصول مرفوض';

  @override
  String get error_forbidden_desc => 'ليس لديك إذن للوصول إلى هذا المورد';

  @override
  String get error_not_found => 'غير موجود';

  @override
  String get error_not_found_desc => 'المورد المطلوب غير موجود';

  @override
  String get error_method_not_allowed => 'الطريقة غير مسموحة';

  @override
  String get error_method_not_allowed_desc =>
      'هذه الطريقة غير مسموحة لهذا المورد';

  @override
  String get error_not_acceptable => 'غير مقبول';

  @override
  String get error_not_acceptable_desc => 'الطلب غير مقبول';

  @override
  String get error_request_timeout => 'انتهت مهلة الطلب';

  @override
  String get error_request_timeout_desc =>
      'انتهت مهلة الطلب. يرجى المحاولة مرة أخرى';

  @override
  String get error_conflict => 'تعارض';

  @override
  String get error_conflict_desc => 'يوجد تعارض مع الحالة الحالية للمورد';

  @override
  String get error_gone => 'المورد غير متاح';

  @override
  String get error_gone_desc => 'المورد المطلوب لم يعد متاحاً';

  @override
  String get error_length_required => 'الطول مطلوب';

  @override
  String get error_length_required_desc => 'يجب أن يحدد الطلب طول المحتوى';

  @override
  String get error_precondition_failed => 'فشل الشرط المسبق';

  @override
  String get error_precondition_failed_desc => 'فشل شرط مسبق واحد أو أكثر';

  @override
  String get error_payload_too_large => 'الحمولة كبيرة جداً';

  @override
  String get error_payload_too_large_desc => 'حمولة الطلب كبيرة جداً';

  @override
  String get error_uri_too_long => 'الرابط طويل جداً';

  @override
  String get error_uri_too_long_desc => 'رابط الطلب طويل جداً';

  @override
  String get error_unsupported_media_type => 'نوع الوسائط غير مدعوم';

  @override
  String get error_unsupported_media_type_desc => 'نوع الوسائط غير مدعوم';

  @override
  String get error_range_not_satisfiable => 'النطاق غير قابل للتحقيق';

  @override
  String get error_range_not_satisfiable_desc => 'لا يمكن تحقيق النطاق المطلوب';

  @override
  String get error_expectation_failed => 'فشل التوقع';

  @override
  String get error_expectation_failed_desc =>
      'لا يمكن تلبية التوقع المحدد في حقل رأس الطلب';

  @override
  String get error_too_many_requests => 'طلبات كثيرة جداً';

  @override
  String get error_too_many_requests_desc =>
      'لقد أرسلت طلبات كثيرة جداً. يرجى المحاولة لاحقاً';

  @override
  String get error_unknown => 'خطأ غير معروف';

  @override
  String get error_unknown_desc => 'حدث خطأ غير معروف. يرجى المحاولة مرة أخرى';

  @override
  String get error_cancelled => 'تم إلغاء الطلب';

  @override
  String get error_cancelled_desc => 'تم إلغاء الطلب';

  @override
  String get error_other => 'حدث خطأ';

  @override
  String get error_other_desc => 'حدث خطأ. يرجى المحاولة مرة أخرى';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get contact_support => 'اتصل بدعم';

  @override
  String get check_connection => 'تحقق من اتصالك بالإنترنت';

  @override
  String get map_page_title => 'ما هو عنوانك؟';

  @override
  String get map_page_search_hint => 'أدخل عنوانك';

  @override
  String get map_page_select_button => 'يختار';

  @override
  String get map_page_location_selected => 'تم تحديد الموقع!';

  @override
  String get map_page_ok_button => 'موافق';

  @override
  String get map_page_edit_button => 'تعديل';

  @override
  String get map_page_accept_button => 'قبول';

  @override
  String get map_page_address_message =>
      'سنستخدم هذا العنوان لتوصيل الطلبات، لذا تأكد من أنه صحيح';

  @override
  String get map_page_start_typing => 'ابدأ الكتابة للبحث عن المواقع';

  @override
  String get map_page_no_locations_found => 'لم يتم العثور على مواقع';

  @override
  String get map_page_refresh => 'تحديث';

  @override
  String get map_page_error_button => 'حدث خطأ';

  @override
  String get start_page_title => 'منتجات طازجة\nوجودة ممتازة';

  @override
  String get start_page_subtitle => 'تسوق ممتع';

  @override
  String get start_page_button => 'ابدأ الآن';

  @override
  String get router_login_screen => 'شاشة تسجيل الدخول';

  @override
  String get router_register_screen => 'شاشة التسجيل';

  @override
  String get router_home_screen => 'الشاشة الرئيسية';

  @override
  String get router_vendor_detail => 'تفاصيل البائع';

  @override
  String get router_product_detail => 'تفاصيل المنتج';

  @override
  String get router_cart_screen => 'شاشة السلة';

  @override
  String get router_checkout_screen => 'شاشة الدفع';

  @override
  String get router_search_screen => 'شاشة البحث';

  @override
  String get home_delivery_address => 'عنوان التوصيل';

  @override
  String get home_notification_count => '10';

  @override
  String get nav_favorite_page => 'صفحة المفضلة';

  @override
  String get nav_orders_page => 'صفحة الطلبات';

  @override
  String get nav_cart_page => 'صفحة السلة';

  @override
  String get nav_settings_page => 'صفحة الإعدادات';

  @override
  String get nav_page_not_found => 'الصفحة غير موجودة';

  @override
  String get search_hint => 'ابحث عن منتج...';

  @override
  String get categories_title => 'الفئات';

  @override
  String get see_all => 'عرض الكل';

  @override
  String get category_all => 'الكل';

  @override
  String get category_veggie => 'خضروات';

  @override
  String get category_meat => 'لحوم';

  @override
  String get category_fruits => 'فواكه';

  @override
  String get category_fish => 'أسماك';

  @override
  String get dialog_cancel => 'إلغاء';

  @override
  String get dialog_confirm => 'تأكيد';

  @override
  String get page_not_found_title => 'صفحة غير موجودة';

  @override
  String get page_not_found_message => 'الصفحة المطلوبة غير موجودة';

  @override
  String get nav_home => 'الرئيسية';

  @override
  String get nav_favorite => 'المفضلة';

  @override
  String get nav_orders => 'الطلبات';

  @override
  String get nav_cart => 'السلة';

  @override
  String get nav_settings => 'الإعدادات';
}
