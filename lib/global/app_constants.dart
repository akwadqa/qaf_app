abstract class AppConstants{
  static const String appTitle = 'QAF';
  static const String baseUrl = 'https://erp.qaf.qa/api/method/akwad.api';
  static const int dioTimeout = 120000;

  ///Images
  static const String imagesPrefix = 'assets/images';
  static const String logo = '$imagesPrefix/logo.png';
  static const String buildings = '$imagesPrefix/buildings.svg';
  static const String bill = '$imagesPrefix/bill.svg';
  static const String receipt = '$imagesPrefix/receipt.png';

  ///Styles
  static const String stylesPrefix = 'assets/styles';
  static const String lightCurvedStyle = '$stylesPrefix/light_curved_style.svg';
  static const String pinkCurvedStyle = '$stylesPrefix/pink_curved_style.svg';


  ///Keys
  static const String employeeKey = 'employee_key';
  static const String eventKey = 'event_key';
  static const String currencyKey = 'currency_key';

  ///Numeric Values
  static const double blurRadius = 6;

  ///Fonts families
  static const String sFProText = 'SF Pro Text';
  static const String fFShamelFamily = 'FF Shamel Family Sans One Book';
}