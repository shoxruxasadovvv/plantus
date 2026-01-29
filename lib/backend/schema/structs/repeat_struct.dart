// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RepeatStruct extends BaseStruct {
  RepeatStruct({
    int? value,
    TimeType? type,
  })  : _value = value,
        _type = type;

  // "Value" field.
  int? _value;
  int get value => _value ?? 1;
  set value(int? val) => _value = val;

  void incrementValue(int amount) => value = value + amount;

  bool hasValue() => _value != null;

  // "Type" field.
  TimeType? _type;
  TimeType get type => _type ?? TimeType.day;
  set type(TimeType? val) => _type = val;

  bool hasType() => _type != null;

  static RepeatStruct fromMap(Map<String, dynamic> data) => RepeatStruct(
        value: castToType<int>(data['Value']),
        type: data['Type'] is TimeType
            ? data['Type']
            : deserializeEnum<TimeType>(data['Type']),
      );

  static RepeatStruct? maybeFromMap(dynamic data) =>
      data is Map ? RepeatStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'Value': _value,
        'Type': _type?.serialize(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Value': serializeParam(
          _value,
          ParamType.int,
        ),
        'Type': serializeParam(
          _type,
          ParamType.Enum,
        ),
      }.withoutNulls;

  static RepeatStruct fromSerializableMap(Map<String, dynamic> data) =>
      RepeatStruct(
        value: deserializeParam(
          data['Value'],
          ParamType.int,
          false,
        ),
        type: deserializeParam<TimeType>(
          data['Type'],
          ParamType.Enum,
          false,
        ),
      );

  @override
  String toString() => 'RepeatStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is RepeatStruct && value == other.value && type == other.type;
  }

  @override
  int get hashCode => const ListEquality().hash([value, type]);
}

RepeatStruct createRepeatStruct({
  int? value,
  TimeType? type,
}) =>
    RepeatStruct(
      value: value,
      type: type,
    );
