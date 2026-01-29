// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class WeatherStruct extends BaseStruct {
  WeatherStruct({
    int? temp,
    String? location,
  })  : _temp = temp,
        _location = location;

  // "temp" field.
  int? _temp;
  int get temp => _temp ?? 0;
  set temp(int? val) => _temp = val;

  void incrementTemp(int amount) => temp = temp + amount;

  bool hasTemp() => _temp != null;

  // "location" field.
  String? _location;
  String get location => _location ?? '';
  set location(String? val) => _location = val;

  bool hasLocation() => _location != null;

  static WeatherStruct fromMap(Map<String, dynamic> data) => WeatherStruct(
        temp: castToType<int>(data['temp']),
        location: data['location'] as String?,
      );

  static WeatherStruct? maybeFromMap(dynamic data) =>
      data is Map ? WeatherStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'temp': _temp,
        'location': _location,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'temp': serializeParam(
          _temp,
          ParamType.int,
        ),
        'location': serializeParam(
          _location,
          ParamType.String,
        ),
      }.withoutNulls;

  static WeatherStruct fromSerializableMap(Map<String, dynamic> data) =>
      WeatherStruct(
        temp: deserializeParam(
          data['temp'],
          ParamType.int,
          false,
        ),
        location: deserializeParam(
          data['location'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'WeatherStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is WeatherStruct &&
        temp == other.temp &&
        location == other.location;
  }

  @override
  int get hashCode => const ListEquality().hash([temp, location]);
}

WeatherStruct createWeatherStruct({
  int? temp,
  String? location,
}) =>
    WeatherStruct(
      temp: temp,
      location: location,
    );
