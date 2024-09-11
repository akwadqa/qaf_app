import 'package:equatable/equatable.dart';

class VersionData extends Equatable{
  final String androidApiVersion;
  final String iosApiVersion;
  final int mandatoryToUpdate;
  final String appUpdateMessage;

  const VersionData({
    required this.androidApiVersion,
      required this.iosApiVersion,
      required this.mandatoryToUpdate,
      required this.appUpdateMessage
  });

  VersionData copyWith({  String? androidApiVersion,
    String? iosApiVersion,
    int? mandatoryToUpdate,
    String? appUpdateMessage,
  }) => VersionData(  androidApiVersion: androidApiVersion ?? this.androidApiVersion,
    iosApiVersion: iosApiVersion ?? this.iosApiVersion,
    mandatoryToUpdate: mandatoryToUpdate ?? this.mandatoryToUpdate,
    appUpdateMessage: appUpdateMessage ?? this.appUpdateMessage,
  );

  @override
  List<Object?> get props => [
    androidApiVersion,
    iosApiVersion,
    mandatoryToUpdate,
    appUpdateMessage
  ];

}