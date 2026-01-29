// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CountriesStruct extends BaseStruct {
  CountriesStruct({
    String? name,
    String? code,
  })  : _name = name,
        _code = code;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "code" field.
  String? _code;
  String get code => _code ?? '';
  set code(String? val) => _code = val;

  bool hasCode() => _code != null;

  static CountriesStruct fromMap(Map<String, dynamic> data) => CountriesStruct(
        name: data['name'] as String?,
        code: data['code'] as String?,
      );

  static CountriesStruct? maybeFromMap(dynamic data) => data is Map
      ? CountriesStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'code': _code,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'code': serializeParam(
          _code,
          ParamType.String,
        ),
      }.withoutNulls;

  static CountriesStruct fromSerializableMap(Map<String, dynamic> data) =>
      CountriesStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        code: deserializeParam(
          data['code'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'CountriesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CountriesStruct && name == other.name && code == other.code;
  }

  @override
  int get hashCode => const ListEquality().hash([name, code]);
}

CountriesStruct createCountriesStruct({
  String? name,
  String? code,
}) =>
    CountriesStruct(
      name: name,
      code: code,
    );
