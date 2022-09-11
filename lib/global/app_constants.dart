abstract class AppConstants{
  static const String appTitle = 'QAF';
  static const String hostUrl = 'https://erp.qaf.qa';
  static const String baseUrl = '$hostUrl/api/method/akwad.api';
  static const int dioTimeout = 120000;
  static const String baseCurrencySymbol = 'QAR';

  ///Images
  static const String imagesPrefix = 'assets/images';
  static const String logo = '$imagesPrefix/logo.png';
  static const String buildings = '$imagesPrefix/buildings.svg';
  static const String bill = '$imagesPrefix/bill.svg';
  static const String attachment = '$imagesPrefix/attachment.png';

  ///Styles
  static const String stylesPrefix = 'assets/styles';
  static const String lightCurvedStyle = '$stylesPrefix/light_curved_style.svg';
  static const String pinkCurvedStyle = '$stylesPrefix/pink_curved_style.svg';


  ///Keys
  static const String employeeKey = 'employee_key';
  static const String eventKey = 'event_key';

  ///Numeric Values
  static const double blurRadius = 6;

  ///Fonts families
  static const String sFProText = 'SF Pro Text';

  ///Messages
  static const String successRegistrationMessage = 'You request has been submitted. It is pending activation. Contact QAF to activate.';
}