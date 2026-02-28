// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get error_no_internet_connection => 'No internet connection';

  @override
  String get error_no_internet_connection_desc =>
      'Please check your internet connection and try again';

  @override
  String get error_connection_timeout => 'Connection timeout';

  @override
  String get error_connection_timeout_desc =>
      'The connection took too long to establish. Please try again';

  @override
  String get error_receive_timeout => 'Receive timeout';

  @override
  String get error_receive_timeout_desc =>
      'The server took too long to respond. Please try again';

  @override
  String get error_send_timeout => 'Send timeout';

  @override
  String get error_send_timeout_desc =>
      'Failed to send data to the server. Please try again';

  @override
  String get error_server_error => 'Server error';

  @override
  String get error_server_error_desc =>
      'Something went wrong on the server. Please try again later';

  @override
  String get error_internal_server_error => 'Internal server error';

  @override
  String get error_internal_server_error_desc =>
      'The server encountered an internal error. Please try again later';

  @override
  String get error_bad_gateway => 'Bad gateway';

  @override
  String get error_bad_gateway_desc =>
      'The server received an invalid response. Please try again later';

  @override
  String get error_service_unavailable => 'Service unavailable';

  @override
  String get error_service_unavailable_desc =>
      'The service is temporarily unavailable. Please try again later';

  @override
  String get error_gateway_timeout => 'Gateway timeout';

  @override
  String get error_gateway_timeout_desc =>
      'The gateway timed out. Please try again later';

  @override
  String get error_bad_request => 'Bad request';

  @override
  String get error_bad_request_desc =>
      'The request contains invalid data. Please check your input';

  @override
  String get error_unauthorized => 'Unauthorized';

  @override
  String get error_unauthorized_desc =>
      'You are not authorized to access this resource. Please login again';

  @override
  String get error_forbidden => 'Access denied';

  @override
  String get error_forbidden_desc =>
      'You don\'t have permission to access this resource';

  @override
  String get error_not_found => 'Not found';

  @override
  String get error_not_found_desc => 'The requested resource was not found';

  @override
  String get error_method_not_allowed => 'Method not allowed';

  @override
  String get error_method_not_allowed_desc =>
      'This method is not allowed for this resource';

  @override
  String get error_not_acceptable => 'Not acceptable';

  @override
  String get error_not_acceptable_desc => 'The request is not acceptable';

  @override
  String get error_request_timeout => 'Request timeout';

  @override
  String get error_request_timeout_desc =>
      'The request timed out. Please try again';

  @override
  String get error_conflict => 'Conflict';

  @override
  String get error_conflict_desc =>
      'There is a conflict with the current state of the resource';

  @override
  String get error_gone => 'Resource gone';

  @override
  String get error_gone_desc => 'The requested resource is no longer available';

  @override
  String get error_length_required => 'Length required';

  @override
  String get error_length_required_desc =>
      'The request must specify the content length';

  @override
  String get error_precondition_failed => 'Precondition failed';

  @override
  String get error_precondition_failed_desc =>
      'One or more preconditions failed';

  @override
  String get error_payload_too_large => 'Payload too large';

  @override
  String get error_payload_too_large_desc => 'The request payload is too large';

  @override
  String get error_uri_too_long => 'URI too long';

  @override
  String get error_uri_too_long_desc => 'The request URI is too long';

  @override
  String get error_unsupported_media_type => 'Unsupported media type';

  @override
  String get error_unsupported_media_type_desc =>
      'The media type is not supported';

  @override
  String get error_range_not_satisfiable => 'Range not satisfiable';

  @override
  String get error_range_not_satisfiable_desc =>
      'The requested range cannot be satisfied';

  @override
  String get error_expectation_failed => 'Expectation failed';

  @override
  String get error_expectation_failed_desc =>
      'The expectation given in the request header field could not be met';

  @override
  String get error_too_many_requests => 'Too many requests';

  @override
  String get error_too_many_requests_desc =>
      'You have sent too many requests. Please try again later';

  @override
  String get error_unknown => 'Unknown error';

  @override
  String get error_unknown_desc =>
      'An unknown error occurred. Please try again';

  @override
  String get error_cancelled => 'Request cancelled';

  @override
  String get error_cancelled_desc => 'The request was cancelled';

  @override
  String get error_other => 'Error occurred';

  @override
  String get error_other_desc => 'An error occurred. Please try again';

  @override
  String get retry => 'Retry';

  @override
  String get contact_support => 'Contact Support';

  @override
  String get check_connection => 'Check your internet connection';

  @override
  String get map_page_title => 'What is your address?';

  @override
  String get map_page_search_hint => 'Enter your address';

  @override
  String get map_page_select_button => 'Select';

  @override
  String get map_page_location_selected => 'Location selected!';

  @override
  String get map_page_ok_button => 'OK';

  @override
  String get map_page_edit_button => 'Edit';

  @override
  String get map_page_accept_button => 'Accept';

  @override
  String get map_page_address_message =>
      'We will use this address for order delivery, so make sure it is correct';

  @override
  String get map_page_start_typing => 'Start typing to search for locations';

  @override
  String get map_page_no_locations_found => 'No locations found';

  @override
  String get map_page_refresh => 'Refresh';

  @override
  String get map_page_error_button => 'Error occurred';

  @override
  String get start_page_title => 'Fresh Products\nExcellent Quality';

  @override
  String get start_page_subtitle => 'Enjoy Shopping';

  @override
  String get start_page_button => 'Get Started Now';

  @override
  String get router_login_screen => 'Login Screen';

  @override
  String get router_register_screen => 'Register Screen';

  @override
  String get router_home_screen => 'Home Screen';

  @override
  String get router_vendor_detail => 'Vendor Detail';

  @override
  String get router_product_detail => 'Product Detail';

  @override
  String get router_cart_screen => 'Cart Screen';

  @override
  String get router_checkout_screen => 'Checkout Screen';

  @override
  String get router_search_screen => 'Search Screen';

  @override
  String get home_delivery_address => 'Delivery Address';

  @override
  String get home_notification_count => '10';

  @override
  String get nav_favorite_page => 'Favorite Page';

  @override
  String get nav_orders_page => 'Orders Page';

  @override
  String get nav_cart_page => 'Cart Page';

  @override
  String get nav_settings_page => 'Settings Page';

  @override
  String get nav_page_not_found => 'Page Not Found';

  @override
  String get search_hint => 'Search product...';

  @override
  String get categories_title => 'Categories';

  @override
  String get see_all => 'See All';

  @override
  String get category_all => 'All';

  @override
  String get category_veggie => 'Veggie';

  @override
  String get category_meat => 'Meat';

  @override
  String get category_fruits => 'Fruits';

  @override
  String get category_fish => 'Fish';

  @override
  String get dialog_cancel => 'Cancel';

  @override
  String get dialog_confirm => 'Confirm';

  @override
  String get page_not_found_title => 'Page Not Found';

  @override
  String get page_not_found_message => 'The requested page was not found';

  @override
  String get nav_home => 'Home';

  @override
  String get nav_favorite => 'Favorite';

  @override
  String get nav_orders => 'Orders';

  @override
  String get nav_cart => 'Cart';

  @override
  String get nav_settings => 'Settings';
}
