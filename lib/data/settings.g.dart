// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Settings _$SettingsFromJson(Map<String, dynamic> json) => _Settings(
  isDarkMode: json['isDarkMode'] as bool,
  isNotification: json['isNotification'] as bool,
  lastUpdated: DateTime.parse(json['lastUpdated'] as String),
);

Map<String, dynamic> _$SettingsToJson(_Settings instance) => <String, dynamic>{
  'isDarkMode': instance.isDarkMode,
  'isNotification': instance.isNotification,
  'lastUpdated': instance.lastUpdated.toIso8601String(),
};
