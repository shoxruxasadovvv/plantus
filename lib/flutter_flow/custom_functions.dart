import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/auth/supabase_auth/auth_util.dart';

List<CountriesStruct> countries() {
  return [
    CountriesStruct(name: 'Afghanistan', code: 'AFG'),
    CountriesStruct(name: 'Åland Islands', code: 'ALA'),
    CountriesStruct(name: 'Albania', code: 'ALB'),
    CountriesStruct(name: 'Algeria', code: 'DZA'),
    CountriesStruct(name: 'American Samoa', code: 'ASM'),
    CountriesStruct(name: 'Andorra', code: 'AND'),
    CountriesStruct(name: 'Angola', code: 'AGO'),
    CountriesStruct(name: 'Anguilla', code: 'AIA'),
    CountriesStruct(name: 'Antarctica', code: 'ATA'),
    CountriesStruct(name: 'Antigua and Barbuda', code: 'ATG'),
    CountriesStruct(name: 'Argentina', code: 'ARG'),
    CountriesStruct(name: 'Armenia', code: 'ARM'),
    CountriesStruct(name: 'Aruba', code: 'ABW'),
    CountriesStruct(name: 'Australia', code: 'AUS'),
    CountriesStruct(name: 'Austria', code: 'AUT'),
    CountriesStruct(name: 'Azerbaijan', code: 'AZE'),
    CountriesStruct(name: 'Bahamas', code: 'BHS'),
    CountriesStruct(name: 'Bahrain', code: 'BHR'),
    CountriesStruct(name: 'Bangladesh', code: 'BGD'),
    CountriesStruct(name: 'Barbados', code: 'BRB'),
    CountriesStruct(name: 'Belarus', code: 'BLR'),
    CountriesStruct(name: 'Belgium', code: 'BEL'),
    CountriesStruct(name: 'Belize', code: 'BLZ'),
    CountriesStruct(name: 'Benin', code: 'BEN'),
    CountriesStruct(name: 'Bermuda', code: 'BMU'),
    CountriesStruct(name: 'Bhutan', code: 'BTN'),
    CountriesStruct(name: 'Bolivia', code: 'BOL'),
    CountriesStruct(name: 'Bosnia and Herzegovina', code: 'BIH'),
    CountriesStruct(name: 'Botswana', code: 'BWA'),
    CountriesStruct(name: 'Brazil', code: 'BRA'),
    CountriesStruct(name: 'Brunei Darussalam', code: 'BRN'),
    CountriesStruct(name: 'Bulgaria', code: 'BGR'),
    CountriesStruct(name: 'Burkina Faso', code: 'BFA'),
    CountriesStruct(name: 'Burundi', code: 'BDI'),
    CountriesStruct(name: 'Cambodia', code: 'KHM'),
    CountriesStruct(name: 'Cameroon', code: 'CMR'),
    CountriesStruct(name: 'Canada', code: 'CAN'),
    CountriesStruct(name: 'Cape Verde', code: 'CPV'),
    CountriesStruct(name: 'Cayman Islands', code: 'CYM'),
    CountriesStruct(name: 'Central African Republic', code: 'CAF'),
    CountriesStruct(name: 'Chad', code: 'TCD'),
    CountriesStruct(name: 'Chile', code: 'CHL'),
    CountriesStruct(name: 'China', code: 'CHN'),
    CountriesStruct(name: 'Colombia', code: 'COL'),
    CountriesStruct(name: 'Comoros', code: 'COM'),
    CountriesStruct(name: 'Congo', code: 'COG'),
    CountriesStruct(name: 'Congo, Democratic Republic of the', code: 'COD'),
    CountriesStruct(name: 'Costa Rica', code: 'CRI'),
    CountriesStruct(name: 'Croatia', code: 'HRV'),
    CountriesStruct(name: 'Cuba', code: 'CUB'),
    CountriesStruct(name: 'Cyprus', code: 'CYP'),
    CountriesStruct(name: 'Czech Republic', code: 'CZE'),
    CountriesStruct(name: 'Denmark', code: 'DNK'),
    CountriesStruct(name: 'Dominican Republic', code: 'DOM'),
    CountriesStruct(name: 'Ecuador', code: 'ECU'),
    CountriesStruct(name: 'Egypt', code: 'EGY'),
    CountriesStruct(name: 'El Salvador', code: 'SLV'),
    CountriesStruct(name: 'Estonia', code: 'EST'),
    CountriesStruct(name: 'Ethiopia', code: 'ETH'),
    CountriesStruct(name: 'Finland', code: 'FIN'),
    CountriesStruct(name: 'France', code: 'FRA'),
    CountriesStruct(name: 'Georgia', code: 'GEO'),
    CountriesStruct(name: 'Germany', code: 'DEU'),
    CountriesStruct(name: 'Ghana', code: 'GHA'),
    CountriesStruct(name: 'Greece', code: 'GRC'),
    CountriesStruct(name: 'Hungary', code: 'HUN'),
    CountriesStruct(name: 'Iceland', code: 'ISL'),
    CountriesStruct(name: 'India', code: 'IND'),
    CountriesStruct(name: 'Indonesia', code: 'IDN'),
    CountriesStruct(name: 'Iran', code: 'IRN'),
    CountriesStruct(name: 'Iraq', code: 'IRQ'),
    CountriesStruct(name: 'Ireland', code: 'IRL'),
    CountriesStruct(name: 'Israel', code: 'ISR'),
    CountriesStruct(name: 'Italy', code: 'ITA'),
    CountriesStruct(name: 'Japan', code: 'JPN'),
    CountriesStruct(name: 'Kazakhstan', code: 'KAZ'),
    CountriesStruct(name: 'Kenya', code: 'KEN'),
    CountriesStruct(name: 'Kyrgyzstan', code: 'KGZ'),
    CountriesStruct(name: 'Latvia', code: 'LVA'),
    CountriesStruct(name: 'Lithuania', code: 'LTU'),
    CountriesStruct(name: 'Luxembourg', code: 'LUX'),
    CountriesStruct(name: 'Malaysia', code: 'MYS'),
    CountriesStruct(name: 'Maldives', code: 'MDV'),
    CountriesStruct(name: 'Mexico', code: 'MEX'),
    CountriesStruct(name: 'Mongolia', code: 'MNG'),
    CountriesStruct(name: 'Morocco', code: 'MAR'),
    CountriesStruct(name: 'Netherlands', code: 'NLD'),
    CountriesStruct(name: 'New Zealand', code: 'NZL'),
    CountriesStruct(name: 'Norway', code: 'NOR'),
    CountriesStruct(name: 'Pakistan', code: 'PAK'),
    CountriesStruct(name: 'Philippines', code: 'PHL'),
    CountriesStruct(name: 'Poland', code: 'POL'),
    CountriesStruct(name: 'Portugal', code: 'PRT'),
    CountriesStruct(name: 'Qatar', code: 'QAT'),
    CountriesStruct(name: 'Romania', code: 'ROU'),
    CountriesStruct(name: 'Russian Federation', code: 'RUS'),
    CountriesStruct(name: 'Saudi Arabia', code: 'SAU'),
    CountriesStruct(name: 'Singapore', code: 'SGP'),
    CountriesStruct(name: 'South Africa', code: 'ZAF'),
    CountriesStruct(name: 'South Korea', code: 'KOR'),
    CountriesStruct(name: 'Spain', code: 'ESP'),
    CountriesStruct(name: 'Sweden', code: 'SWE'),
    CountriesStruct(name: 'Switzerland', code: 'CHE'),
    CountriesStruct(name: 'Thailand', code: 'THA'),
    CountriesStruct(name: 'Turkey', code: 'TUR'),
    CountriesStruct(name: 'Ukraine', code: 'UKR'),
    CountriesStruct(name: 'United Arab Emirates', code: 'ARE'),
    CountriesStruct(name: 'United Kingdom', code: 'GBR'),
    CountriesStruct(name: 'United States', code: 'USA'),
    CountriesStruct(name: 'Uruguay', code: 'URY'),
    CountriesStruct(name: 'Uzbekistan', code: 'UZB'),
    CountriesStruct(name: 'Vietnam', code: 'VNM'),
    CountriesStruct(name: 'Zambia', code: 'ZMB'),
    CountriesStruct(name: 'Zimbabwe', code: 'ZWE'),
  ];
}

List<CountriesStruct> searchCountries(String? query) {
  final allCountries = [
    CountriesStruct(name: 'Afghanistan', code: 'AFG'),
    CountriesStruct(name: 'Åland Islands', code: 'ALA'),
    CountriesStruct(name: 'Albania', code: 'ALB'),
    CountriesStruct(name: 'Algeria', code: 'DZA'),
    CountriesStruct(name: 'American Samoa', code: 'ASM'),
    CountriesStruct(name: 'Andorra', code: 'AND'),
    CountriesStruct(name: 'Angola', code: 'AGO'),
    CountriesStruct(name: 'Anguilla', code: 'AIA'),
    CountriesStruct(name: 'Antarctica', code: 'ATA'),
    CountriesStruct(name: 'Antigua and Barbuda', code: 'ATG'),
    CountriesStruct(name: 'Argentina', code: 'ARG'),
    CountriesStruct(name: 'Armenia', code: 'ARM'),
    CountriesStruct(name: 'Aruba', code: 'ABW'),
    CountriesStruct(name: 'Australia', code: 'AUS'),
    CountriesStruct(name: 'Austria', code: 'AUT'),
    CountriesStruct(name: 'Azerbaijan', code: 'AZE'),
    CountriesStruct(name: 'Bahamas', code: 'BHS'),
    CountriesStruct(name: 'Bahrain', code: 'BHR'),
    CountriesStruct(name: 'Bangladesh', code: 'BGD'),
    CountriesStruct(name: 'Barbados', code: 'BRB'),
    CountriesStruct(name: 'Belarus', code: 'BLR'),
    CountriesStruct(name: 'Belgium', code: 'BEL'),
    CountriesStruct(name: 'Belize', code: 'BLZ'),
    CountriesStruct(name: 'Benin', code: 'BEN'),
    CountriesStruct(name: 'Bermuda', code: 'BMU'),
    CountriesStruct(name: 'Bhutan', code: 'BTN'),
    CountriesStruct(name: 'Bolivia', code: 'BOL'),
    CountriesStruct(name: 'Bosnia and Herzegovina', code: 'BIH'),
    CountriesStruct(name: 'Botswana', code: 'BWA'),
    CountriesStruct(name: 'Brazil', code: 'BRA'),
    CountriesStruct(name: 'Brunei Darussalam', code: 'BRN'),
    CountriesStruct(name: 'Bulgaria', code: 'BGR'),
    CountriesStruct(name: 'Burkina Faso', code: 'BFA'),
    CountriesStruct(name: 'Burundi', code: 'BDI'),
    CountriesStruct(name: 'Cambodia', code: 'KHM'),
    CountriesStruct(name: 'Cameroon', code: 'CMR'),
    CountriesStruct(name: 'Canada', code: 'CAN'),
    CountriesStruct(name: 'Cape Verde', code: 'CPV'),
    CountriesStruct(name: 'Cayman Islands', code: 'CYM'),
    CountriesStruct(name: 'Central African Republic', code: 'CAF'),
    CountriesStruct(name: 'Chad', code: 'TCD'),
    CountriesStruct(name: 'Chile', code: 'CHL'),
    CountriesStruct(name: 'China', code: 'CHN'),
    CountriesStruct(name: 'Colombia', code: 'COL'),
    CountriesStruct(name: 'Comoros', code: 'COM'),
    CountriesStruct(name: 'Congo', code: 'COG'),
    CountriesStruct(name: 'Congo, Democratic Republic of the', code: 'COD'),
    CountriesStruct(name: 'Costa Rica', code: 'CRI'),
    CountriesStruct(name: 'Croatia', code: 'HRV'),
    CountriesStruct(name: 'Cuba', code: 'CUB'),
    CountriesStruct(name: 'Cyprus', code: 'CYP'),
    CountriesStruct(name: 'Czech Republic', code: 'CZE'),
    CountriesStruct(name: 'Denmark', code: 'DNK'),
    CountriesStruct(name: 'Dominican Republic', code: 'DOM'),
    CountriesStruct(name: 'Ecuador', code: 'ECU'),
    CountriesStruct(name: 'Egypt', code: 'EGY'),
    CountriesStruct(name: 'El Salvador', code: 'SLV'),
    CountriesStruct(name: 'Estonia', code: 'EST'),
    CountriesStruct(name: 'Ethiopia', code: 'ETH'),
    CountriesStruct(name: 'Finland', code: 'FIN'),
    CountriesStruct(name: 'France', code: 'FRA'),
    CountriesStruct(name: 'Georgia', code: 'GEO'),
    CountriesStruct(name: 'Germany', code: 'DEU'),
    CountriesStruct(name: 'Ghana', code: 'GHA'),
    CountriesStruct(name: 'Greece', code: 'GRC'),
    CountriesStruct(name: 'Hungary', code: 'HUN'),
    CountriesStruct(name: 'Iceland', code: 'ISL'),
    CountriesStruct(name: 'India', code: 'IND'),
    CountriesStruct(name: 'Indonesia', code: 'IDN'),
    CountriesStruct(name: 'Iran', code: 'IRN'),
    CountriesStruct(name: 'Iraq', code: 'IRQ'),
    CountriesStruct(name: 'Ireland', code: 'IRL'),
    CountriesStruct(name: 'Israel', code: 'ISR'),
    CountriesStruct(name: 'Italy', code: 'ITA'),
    CountriesStruct(name: 'Japan', code: 'JPN'),
    CountriesStruct(name: 'Kazakhstan', code: 'KAZ'),
    CountriesStruct(name: 'Kenya', code: 'KEN'),
    CountriesStruct(name: 'Kyrgyzstan', code: 'KGZ'),
    CountriesStruct(name: 'Latvia', code: 'LVA'),
    CountriesStruct(name: 'Lithuania', code: 'LTU'),
    CountriesStruct(name: 'Luxembourg', code: 'LUX'),
    CountriesStruct(name: 'Malaysia', code: 'MYS'),
    CountriesStruct(name: 'Maldives', code: 'MDV'),
    CountriesStruct(name: 'Mexico', code: 'MEX'),
    CountriesStruct(name: 'Mongolia', code: 'MNG'),
    CountriesStruct(name: 'Morocco', code: 'MAR'),
    CountriesStruct(name: 'Netherlands', code: 'NLD'),
    CountriesStruct(name: 'New Zealand', code: 'NZL'),
    CountriesStruct(name: 'Norway', code: 'NOR'),
    CountriesStruct(name: 'Pakistan', code: 'PAK'),
    CountriesStruct(name: 'Philippines', code: 'PHL'),
    CountriesStruct(name: 'Poland', code: 'POL'),
    CountriesStruct(name: 'Portugal', code: 'PRT'),
    CountriesStruct(name: 'Qatar', code: 'QAT'),
    CountriesStruct(name: 'Romania', code: 'ROU'),
    CountriesStruct(name: 'Russian Federation', code: 'RUS'),
    CountriesStruct(name: 'Saudi Arabia', code: 'SAU'),
    CountriesStruct(name: 'Singapore', code: 'SGP'),
    CountriesStruct(name: 'South Africa', code: 'ZAF'),
    CountriesStruct(name: 'South Korea', code: 'KOR'),
    CountriesStruct(name: 'Spain', code: 'ESP'),
    CountriesStruct(name: 'Sweden', code: 'SWE'),
    CountriesStruct(name: 'Switzerland', code: 'CHE'),
    CountriesStruct(name: 'Thailand', code: 'THA'),
    CountriesStruct(name: 'Turkey', code: 'TUR'),
    CountriesStruct(name: 'Ukraine', code: 'UKR'),
    CountriesStruct(name: 'United Arab Emirates', code: 'ARE'),
    CountriesStruct(name: 'United Kingdom', code: 'GBR'),
    CountriesStruct(name: 'United States', code: 'USA'),
    CountriesStruct(name: 'Uruguay', code: 'URY'),
    CountriesStruct(name: 'Uzbekistan', code: 'UZB'),
    CountriesStruct(name: 'Vietnam', code: 'VNM'),
    CountriesStruct(name: 'Zambia', code: 'ZMB'),
    CountriesStruct(name: 'Zimbabwe', code: 'ZWE'),
  ];

  // Agar query bo'sh bo'lsa - barcha countries
  if (query == null || query.isEmpty) {
    return allCountries;
  }

  // Search qilish
  final searchQuery = query.toLowerCase().trim();

  return allCountries.where((country) {
    final name = country.name.toLowerCase();
    final code = country.code.toLowerCase();

    return name.contains(searchQuery) || code.contains(searchQuery);
  }).toList();
}

DateTime zeroTime() {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
}

double latLon(
  bool returnLat,
  LatLng latlon,
) {
  if (returnLat) {
    return latlon.latitude;
  } else {
    return latlon.longitude;
  }
}

List<dynamic> newMessage(
  MessagesStruct newMessages,
  List<dynamic> messages,
) {
  return [
    ...messages,
    {
      'message': newMessages.message ?? '',
      'whom': newMessages.whom?.name ?? 'user',
      'created': newMessages.created?.toIso8601String() ??
          DateTime.now().toIso8601String(),
      'photo': newMessages.photo,
      'hasPhoto': newMessages.hasPhoto ?? false,
    }
  ];
}

dynamic toJsonOverview(PlantOverviewStruct overview) {
  Map<String, dynamic> convertPlantAbout(PlantAboutStruct? about) {
    if (about == null) return {};

    return {
      'negative': about.negative,
      'about': about.about
          .map((section) => {
                'title': section.title,
                'list': section.list,
              })
          .toList(),
    };
  }

  return {
    'WateringNeeds': convertPlantAbout(overview.wateringNeeds),
    'Fertilizing': convertPlantAbout(overview.fertilizing),
    'LightRequirement': convertPlantAbout(overview.lightRequirement),
    'Humidity': convertPlantAbout(overview.humidity),
    'TemperatureRange': convertPlantAbout(overview.temperatureRange),
    'SoilType': convertPlantAbout(overview.soilType),
    'PotDrainage': convertPlantAbout(overview.potDrainage),
    'PruningNeeds': convertPlantAbout(overview.pruningNeeds),
  };
}

dynamic toJsonCareplan(PlantCarePlanStruct careplan) {
  Map<String, dynamic> convertCarePlanItem(PlantCarePlanItemStruct? item) {
    if (item == null) return {};

    Map<String, dynamic> result = {};

    if (item.repeat != null) {
      result['Repeat'] = item.repeat.toString().split('.').last;
    }

    if (item.time != null) {
      result['Time'] = item.time!.millisecondsSinceEpoch;
    }

    if (item.customRepeat != null) {
      Map<String, dynamic> customRepeatMap = {};

      if (item.customRepeat!.value != null) {
        customRepeatMap['value'] = item.customRepeat!.value;
      }

      if (item.customRepeat!.type != null) {
        customRepeatMap['type'] =
            item.customRepeat!.type.toString().split('.').last;
      }

      if (customRepeatMap.isNotEmpty) {
        result['CustomRepeat'] = customRepeatMap;
      }
    }

    return result;
  }

  return {
    'Watering': convertCarePlanItem(careplan.watering),
    'Fertilize': convertCarePlanItem(careplan.fertilize),
    'Repotting': convertCarePlanItem(careplan.repotting),
    'Pruning': convertCarePlanItem(careplan.pruning),
    'Humidity': convertCarePlanItem(careplan.humidity),
    'Soilcheck': convertCarePlanItem(careplan.soilcheck),
  };
}

List<dynamic> toJsonDisease(List<PlantDiseaseItemStruct> disease) {
  if (disease.isEmpty) return [];

  List<dynamic> result = [];

  disease.forEach((item) {
    result.add({
      'image': item.image,
      'title': item.title,
      'description': item.description,
      'nagitive': item.nagitive,
      'fix': item.fix,
    });
  });

  return result;
}

List<dynamic> firstNewMessage(MessagesStruct newMessage) {
  return [
    {
      'message': newMessage.message,
      'whom': newMessage.whom?.name, // Enum to string
      'created': newMessage.created?.toIso8601String(),
      'photo': newMessage.photo,
      'hasPhoto': newMessage.hasPhoto,
    }
  ];
}

List<MessagesStruct> jsonParseMessages(List<dynamic> json) {
  return json.map((item) {
    final map = item as Map<String, dynamic>;

    return MessagesStruct(
      message: map['message'] as String? ?? '',
      whom: (map['whom'] as String?)?.toLowerCase() == 'ai'
          ? MessageType.ai
          : MessageType.user,
      created: map['created'] != null
          ? DateTime.parse(map['created'] as String)
          : DateTime.now(),
      photo: map['photo'] as String?,
      hasPhoto: map['hasPhoto'] as bool? ?? false,
    );
  }).toList();
}

List<ArticleItemStruct> parseArticle(List<dynamic> json) {
  try {
    if (json.isEmpty) return [];

    return json
        .map((item) {
          try {
            if (item is String) {
              item = jsonDecode(item);
            }

            return ArticleItemStruct(
              title: item['title'] as String?,
              description: item['description'] as String?,
            );
          } catch (e) {
            print('Error parsing article item: $e');
            return null;
          }
        })
        .whereType<ArticleItemStruct>()
        .toList();
  } catch (e) {
    print('Error parsing Article: $e');
    return [];
  }
}

PlantOverviewStruct? parsePlantOverview(dynamic json) {
  try {
    if (json == null) return null;

    final data = json is String ? jsonDecode(json) : json;

    // Helper function to parse PlantAbout
    PlantAboutStruct? parseAbout(dynamic aboutJson) {
      if (aboutJson == null) return null;

      return PlantAboutStruct(
        negative: aboutJson['negative'] as String?,
        about: (aboutJson['about'] as List<dynamic>?)
            ?.map((item) => PlantSectionsStruct(
                  title: item['title'] as String?,
                  list: (item['list'] as List<dynamic>?)
                      ?.map((e) => e as String)
                      .toList(),
                ))
            .toList(),
      );
    }

    return PlantOverviewStruct(
      wateringNeeds: parseAbout(data['WateringNeeds']),
      fertilizing: parseAbout(data['Fertilizing']),
      lightRequirement: parseAbout(data['LightRequirement']),
      humidity: parseAbout(data['Humidity']),
      temperatureRange: parseAbout(data['TemperatureRange']),
      soilType: parseAbout(data['SoilType']),
      potDrainage: parseAbout(data['PotDrainage']),
      pruningNeeds: parseAbout(data['PruningNeeds']),
    );
  } catch (e) {
    print('Error parsing PlantOverview: $e');
    return null;
  }
}

PlantCarePlanStruct? parsePlantCarePlan(dynamic json) {
  try {
    if (json == null) return null;

    final data = json is String ? jsonDecode(json) : json;

    PlantCarePlanItemStruct? parseCarePlanItem(dynamic itemJson) {
      if (itemJson == null) return null;

      // Parse Repeat enum (PascalCase priority)
      RepeatType? repeatEnum;
      final repeatStr = (itemJson['Repeat'] ?? itemJson['repeat']) as String?;
      if (repeatStr != null) {
        switch (repeatStr) {
          case 'Everyday':
            repeatEnum = RepeatType.Everyday;
            break;
          case 'Everyweek':
            repeatEnum = RepeatType.Everyweek;
            break;
          case 'Everymonth':
            repeatEnum = RepeatType.Everymonth;
            break;
          case 'NotSet':
            repeatEnum = RepeatType.NotSet;
            break;
          case 'Custom':
            repeatEnum = RepeatType.Custom;
            break;
          default:
            repeatEnum = RepeatType.NotSet;
        }
      }

      // Parse CustomRepeat (PascalCase priority)
      RepeatStruct? customRepeat;
      final customData = itemJson['CustomRepeat'] ?? itemJson['customRepeat'];
      if (customData != null && customData is Map) {
        TimeType? timeType;
        final typeStr = (customData['Type'] ?? customData['type']) as String?;
        if (typeStr != null) {
          switch (typeStr.toLowerCase()) {
            case 'day':
              timeType = TimeType.day;
              break;
            case 'week':
              timeType = TimeType.week;
              break;
            case 'month':
              timeType = TimeType.month;
              break;
            case 'year':
              timeType = TimeType.year;
              break;
            default:
              timeType = TimeType.day;
          }
        }

        final value = (customData['Value'] ?? customData['value']) as num?;

        if (value != null && timeType != null) {
          customRepeat = RepeatStruct(
            value: value.toInt(),
            type: timeType,
          );
        }
      }

      // Parse Time (PascalCase priority, milliseconds)
      DateTime? timeValue;
      final timeData = itemJson['Time'] ?? itemJson['time'];
      if (timeData != null) {
        if (timeData is int) {
          timeValue = DateTime.fromMillisecondsSinceEpoch(timeData);
        } else if (timeData is String) {
          timeValue = DateTime.tryParse(timeData);
        }
      }

      return PlantCarePlanItemStruct(
        repeat: repeatEnum ?? RepeatType.NotSet,
        customRepeat: customRepeat,
        time: timeValue,
      );
    }

    return PlantCarePlanStruct(
      watering: parseCarePlanItem(data['Watering'] ?? data['watering']),
      fertilize: parseCarePlanItem(data['Fertilize'] ?? data['fertilize']),
      repotting: parseCarePlanItem(data['Repotting'] ?? data['repotting']),
      pruning: parseCarePlanItem(data['Pruning'] ?? data['pruning']),
      humidity: parseCarePlanItem(data['Humidity'] ?? data['humidity']),
      soilcheck: parseCarePlanItem(data['Soilcheck'] ?? data['soilcheck']),
    );
  } catch (e) {
    debugPrint('Error parsing PlantCarePlan: $e');
    return null;
  }
}

List<PlantDiseaseItemStruct> parsePlantDiseases(List<dynamic> json) {
  try {
    if (json.isEmpty) return [];

    return json
        .map((item) {
          try {
            return PlantDiseaseItemStruct(
              image: item['image'] as String?,
              title: item['title'] as String?,
              description: item['description'] as String?,
              nagitive: item['nagitive'] as String?,
              fix: item['fix'] as String?,
            );
          } catch (e) {
            print('Error parsing disease item: $e');
            return null;
          }
        })
        .whereType<PlantDiseaseItemStruct>()
        .toList();
  } catch (e) {
    print('Error parsing PlantDiseases: $e');
    return [];
  }
}

List<JournalStruct> parseJournals(List<dynamic> json) {
  try {
    if (json == null || json.isEmpty) return [];

    return json
        .map((item) {
          try {
            if (item is String) {
              item = jsonDecode(item);
            }

            // Parse status with safe fallback
            JournalStatus? status;
            if (item['Status'] != null) {
              try {
                status = JournalStatus.values.firstWhere(
                  (e) =>
                      e.name.toLowerCase() ==
                      item['Status'].toString().toLowerCase(),
                );
              } catch (e) {
                // If no match found, leave status as null
                status = null;
              }
            }

            return JournalStruct(
              task: item['Task'] as String?,
              time: item['Time'] as int?,
              status: status,
            );
          } catch (e) {
            print('Error parsing journal item: $e');
            return null;
          }
        })
        .whereType<JournalStruct>()
        .toList();
  } catch (e) {
    print('Error parsing Journals: $e');
    return [];
  }
}

List<dynamic> emptyJsonList() {
  return [];
}

dynamic emptyJson() {
  return {};
}

String stringfyLatLon(LatLng latlng) {
  return '${latlng.latitude},${latlng.longitude}';
}

dynamic updateCarePlanItem(
  dynamic existingCarePlanJson,
  CarePlanType carePlanType,
  PlantCarePlanItemStruct newItem,
) {
  // Clone existing care plan
  Map<String, dynamic> clone = existingCarePlanJson is Map
      ? Map<String, dynamic>.from(existingCarePlanJson)
      : {};

  // Get key name
  String key = carePlanType.toString().split('.').last;

  // Create new item with null checks
  Map<String, dynamic> itemData = {};

  if (newItem.repeat != null) {
    itemData['Repeat'] = newItem.repeat.toString().split('.').last;
  }

  if (newItem.time != null) {
    itemData['Time'] = newItem.time!.millisecondsSinceEpoch;
  }

  if (newItem.customRepeat != null) {
    Map<String, dynamic> customRepeatMap = {};

    if (newItem.customRepeat!.value != null) {
      customRepeatMap['Value'] = newItem.customRepeat!.value;
    }

    if (newItem.customRepeat!.type != null) {
      customRepeatMap['Type'] =
          newItem.customRepeat!.type.toString().split('.').last;
    }

    if (customRepeatMap.isNotEmpty) {
      itemData['CustomRepeat'] = customRepeatMap;
    }
  }

  // Update clone
  clone[key] = itemData;

  return clone;
}

DateTime millisToDateTime(int milliseconds) {
  return DateTime.fromMillisecondsSinceEpoch(milliseconds);
}

List<GardenRow> reinders(List<GardenRow> gardens) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);

  List<GardenRow> dueGardens = [];

  for (var garden in gardens) {
    // customCarePlan JSON object bo'lsa
    final carePlan = garden.customcareplan;
    if (carePlan == null) continue;

    bool hasDueTask = false;

    // Har bir task turini tekshirish
    final taskTypes = [
      'Watering',
      'Fertilize',
      'Repotting',
      'Pruning',
      'Humidity',
      'Soilcheck'
    ];

    for (var taskType in taskTypes) {
      if (carePlan[taskType] != null) {
        final careData = carePlan[taskType];

        final timeValue = careData['Time'];
        if (timeValue == null) continue;

        final lastCareDate =
            DateTime.fromMillisecondsSinceEpoch(timeValue as int);
        final lastCareDay =
            DateTime(lastCareDate.year, lastCareDate.month, lastCareDate.day);

        final repeat = careData['Repeat'] as String?;

        bool isDueToday = false;

        if (repeat == 'Everyday') {
          isDueToday = today.isAfter(lastCareDay);
        } else if (repeat == 'Everyweek') {
          final daysDifference = today.difference(lastCareDay).inDays;
          isDueToday = daysDifference >= 7;
        } else if (repeat == 'Everymonth') {
          final monthsDifference = (today.year - lastCareDay.year) * 12 +
              (today.month - lastCareDay.month);
          isDueToday = monthsDifference >= 1;
        } else if (repeat == 'Custom') {
          final customRepeat =
              careData['CustomRepeat'] as Map<String, dynamic>?;
          if (customRepeat != null) {
            final value = customRepeat['Value'] as int?;
            final type = customRepeat['Type'] as String?;

            if (value != null && type != null) {
              if (type == 'day') {
                final daysDifference = today.difference(lastCareDay).inDays;
                isDueToday = daysDifference >= value;
              } else if (type == 'week') {
                final daysDifference = today.difference(lastCareDay).inDays;
                isDueToday = daysDifference >= (value * 7);
              } else if (type == 'month') {
                final monthsDifference = (today.year - lastCareDay.year) * 12 +
                    (today.month - lastCareDay.month);
                isDueToday = monthsDifference >= value;
              } else if (type == 'year') {
                final yearsDifference = today.year - lastCareDay.year;
                isDueToday = yearsDifference >= value;
              }
            }
          }
        }

        if (isDueToday) {
          hasDueTask = true;
          break; // Kamida bitta task due bo'lsa, bu garden kerak
        }
      }
    }

    if (hasDueTask) {
      dueGardens.add(garden);
    }
  }

  return dueGardens;
}

bool hasTaskDueToday(
  GardenRow garden,
  CarePlanType careType,
) {
  if (garden.customcareplan == null) return false;

  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);

  // Get care data based on care type
  dynamic careData;

  switch (careType) {
    case CarePlanType.Watering:
      careData = garden.customcareplan['Watering'];
      break;
    case CarePlanType.Fertilize:
      careData = garden.customcareplan['Fertilize'];
      break;
    case CarePlanType.Repotting:
      careData = garden.customcareplan['Repotting'];
      break;
    case CarePlanType.Pruning:
      careData = garden.customcareplan['Pruning'];
      break;
    case CarePlanType.Humidity:
      careData = garden.customcareplan['Humidity'];
      break;
    case CarePlanType.Soilcheck:
      careData = garden.customcareplan['Soilcheck'];
      break;
    default:
      return false;
  }

  if (careData == null) return false;

  final timeValue = careData['Time'];
  if (timeValue == null) return false;

  final lastCareDate = DateTime.fromMillisecondsSinceEpoch(timeValue as int);
  final lastCareDay =
      DateTime(lastCareDate.year, lastCareDate.month, lastCareDate.day);

  final repeat = careData['Repeat'] as String?;

  if (repeat == 'Everyday') {
    return today.isAfter(lastCareDay);
  } else if (repeat == 'Everyweek') {
    final daysDifference = today.difference(lastCareDay).inDays;
    return daysDifference >= 7;
  } else if (repeat == 'Everymonth') {
    final monthsDifference = (today.year - lastCareDay.year) * 12 +
        (today.month - lastCareDay.month);
    return monthsDifference >= 1;
  } else if (repeat == 'Custom') {
    final customRepeat = careData['CustomRepeat'] as Map<String, dynamic>?;
    if (customRepeat != null) {
      final value = customRepeat['Value'] as int?;
      final type = customRepeat['Type'] as String?;

      if (value != null && type != null) {
        if (type == 'day') {
          final daysDifference = today.difference(lastCareDay).inDays;
          return daysDifference >= value;
        } else if (type == 'week') {
          final daysDifference = today.difference(lastCareDay).inDays;
          return daysDifference >= (value * 7);
        } else if (type == 'month') {
          final monthsDifference = (today.year - lastCareDay.year) * 12 +
              (today.month - lastCareDay.month);
          return monthsDifference >= value;
        } else if (type == 'year') {
          final yearsDifference = today.year - lastCareDay.year;
          return yearsDifference >= value;
        }
      }
    }
  }

  return false;
}

bool isTaskCompletedToday(
  GardenRow garden,
  CarePlanType careType,
) {
  if (garden.journals == null || garden.journals!.isEmpty) return false;

  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);

  // Check each journal entry
  for (var journal in garden.journals!) {
    final task = journal['Task'] as String?;
    final timeValue = journal['Time'];

    if (task == null || timeValue == null) continue;

    // Check if task matches the care type
    if (task == careType.name) {
      final journalDate = DateTime.fromMillisecondsSinceEpoch(timeValue as int);
      final journalDay =
          DateTime(journalDate.year, journalDate.month, journalDate.day);

      // Check if the journal entry is from today
      if (journalDay.isAtSameMomentAs(today)) {
        return true;
      }
    }
  }

  return false;
}

String getTaskCompletionStatus(GardenRow garden) {
  if (garden.customcareplan == null) return '0 of 0';

  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);

  int totalTasksDueToday = 0;
  int completedTasksToday = 0;

  // All care types to check
  final careTypes = [
    CarePlanType.Watering,
    CarePlanType.Fertilize,
    CarePlanType.Repotting,
    CarePlanType.Pruning,
    CarePlanType.Humidity,
    CarePlanType.Soilcheck,
  ];

  for (var careType in careTypes) {
    // Get care data based on care type
    dynamic careData;

    switch (careType) {
      case CarePlanType.Watering:
        careData = garden.customcareplan['Watering'];
        break;
      case CarePlanType.Fertilize:
        careData = garden.customcareplan['Fertilize'];
        break;
      case CarePlanType.Repotting:
        careData = garden.customcareplan['Repotting'];
        break;
      case CarePlanType.Pruning:
        careData = garden.customcareplan['Pruning'];
        break;
      case CarePlanType.Humidity:
        careData = garden.customcareplan['Humidity'];
        break;
      case CarePlanType.Soilcheck:
        careData = garden.customcareplan['Soilcheck'];
        break;
    }

    if (careData == null) continue;

    // Check if this task is due today
    final timeValue = careData['Time'];
    if (timeValue == null) continue;

    final lastCareDate = DateTime.fromMillisecondsSinceEpoch(timeValue as int);
    final lastCareDay =
        DateTime(lastCareDate.year, lastCareDate.month, lastCareDate.day);

    final repeat = careData['Repeat'] as String?;
    bool isDueToday = false;

    if (repeat == 'Everyday') {
      isDueToday = today.isAfter(lastCareDay);
    } else if (repeat == 'Everyweek') {
      final daysDifference = today.difference(lastCareDay).inDays;
      isDueToday = daysDifference >= 7;
    } else if (repeat == 'Everymonth') {
      final monthsDifference = (today.year - lastCareDay.year) * 12 +
          (today.month - lastCareDay.month);
      isDueToday = monthsDifference >= 1;
    } else if (repeat == 'Custom') {
      final customRepeat = careData['CustomRepeat'] as Map<String, dynamic>?;
      if (customRepeat != null) {
        final value = customRepeat['Value'] as int?;
        final type = customRepeat['Type'] as String?;

        if (value != null && type != null) {
          if (type == 'day') {
            final daysDifference = today.difference(lastCareDay).inDays;
            isDueToday = daysDifference >= value;
          } else if (type == 'week') {
            final daysDifference = today.difference(lastCareDay).inDays;
            isDueToday = daysDifference >= (value * 7);
          } else if (type == 'month') {
            final monthsDifference = (today.year - lastCareDay.year) * 12 +
                (today.month - lastCareDay.month);
            isDueToday = monthsDifference >= value;
          } else if (type == 'year') {
            final yearsDifference = today.year - lastCareDay.year;
            isDueToday = yearsDifference >= value;
          }
        }
      }
    }

    if (isDueToday) {
      totalTasksDueToday++;

      // Check if this task is completed in journals today
      if (garden.journals != null) {
        for (var journal in garden.journals!) {
          final task = journal['Task'] as String?;
          final journalTime = journal['Time'];

          if (task == careType.name && journalTime != null) {
            final journalDate =
                DateTime.fromMillisecondsSinceEpoch(journalTime as int);
            final journalDay =
                DateTime(journalDate.year, journalDate.month, journalDate.day);

            if (journalDay.isAtSameMomentAs(today)) {
              completedTasksToday++;
              break; // Task completed, no need to check other journals
            }
          }
        }
      }
    }
  }

  return '$completedTasksToday of $totalTasksDueToday';
}

List<dynamic> addToJournal(
  List<dynamic> jsonList,
  CarePlanType type,
) {
  // Create new journal entry
  Map<String, dynamic> newEntry = {
    'Task': type.name, // Enum name (Watering, Fertilize, etc.)
    'Time': DateTime.now().millisecondsSinceEpoch,
    'Status': 'Done', // JournalStatus.Done
  };

  // Add to the beginning of the list
  List<dynamic> updatedList = [newEntry, ...jsonList];

  return updatedList;
}

CountriesStruct getCurrentLocation(
  dynamic locationJson,
  List<CountriesStruct> countries,
) {
  final globe = CountriesStruct(
    name: 'Globe',
    code: 'GLOBE',
  );

  if (locationJson == null || locationJson['results'] == null) {
    return globe;
  }

  final results = locationJson['results'] as List;

  for (final result in results) {
    final addressComponents = result['address_components'];
    if (addressComponents == null) continue;

    for (final component in addressComponents) {
      final types = component['types'];
      if (types == null) continue;

      if (types.contains('country')) {
        final countryName = component['long_name']?.toString().toLowerCase();

        if (countryName == null) continue;

        for (final country in countries) {
          if (country.name.toLowerCase() == countryName) {
            return country;
          }
        }
      }
    }
  }

  return globe;
}

List<int> removeId(
  List<int> array,
  int value,
) {
  return array.where((e) => e != value).toList();
}

List<int> addId(
  List<int> array,
  int value,
) {
  return [
    value,
    ...array.where((e) => e != value),
  ];
}
