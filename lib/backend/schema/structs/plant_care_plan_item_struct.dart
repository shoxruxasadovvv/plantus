// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PlantCarePlanItemStruct extends BaseStruct {
  PlantCarePlanItemStruct({
    RepeatType? repeat,
    RepeatStruct? customRepeat,
    DateTime? time,
  })  : _repeat = repeat,
        _customRepeat = customRepeat,
        _time = time;

  // "Repeat" field.
  RepeatType? _repeat;
  RepeatType get repeat => _repeat ?? RepeatType.Everyday;
  set repeat(RepeatType? val) => _repeat = val;

  bool hasRepeat() => _repeat != null;

  // "CustomRepeat" field.
  RepeatStruct? _customRepeat;
  RepeatStruct get customRepeat => _customRepeat ?? RepeatStruct();
  set customRepeat(RepeatStruct? val) => _customRepeat = val;

  void updateCustomRepeat(Function(RepeatStruct) updateFn) {
    updateFn(_customRepeat ??= RepeatStruct());
  }

  bool hasCustomRepeat() => _customRepeat != null;

  // "Time" field.
  DateTime? _time;
  DateTime get time =>
      _time ?? DateTime.fromMicrosecondsSinceEpoch(1767207600000000);
  set time(DateTime? val) => _time = val;

  bool hasTime() => _time != null;

  static PlantCarePlanItemStruct fromMap(Map<String, dynamic> data) =>
      PlantCarePlanItemStruct(
        repeat: data['Repeat'] is RepeatType
            ? data['Repeat']
            : deserializeEnum<RepeatType>(data['Repeat']),
        customRepeat: data['CustomRepeat'] is RepeatStruct
            ? data['CustomRepeat']
            : RepeatStruct.maybeFromMap(data['CustomRepeat']),
        time: data['Time'] as DateTime?,
      );

  static PlantCarePlanItemStruct? maybeFromMap(dynamic data) => data is Map
      ? PlantCarePlanItemStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Repeat': _repeat?.serialize(),
        'CustomRepeat': _customRepeat?.toMap(),
        'Time': _time,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Repeat': serializeParam(
          _repeat,
          ParamType.Enum,
        ),
        'CustomRepeat': serializeParam(
          _customRepeat,
          ParamType.DataStruct,
        ),
        'Time': serializeParam(
          _time,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static PlantCarePlanItemStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      PlantCarePlanItemStruct(
        repeat: deserializeParam<RepeatType>(
          data['Repeat'],
          ParamType.Enum,
          false,
        ),
        customRepeat: deserializeStructParam(
          data['CustomRepeat'],
          ParamType.DataStruct,
          false,
          structBuilder: RepeatStruct.fromSerializableMap,
        ),
        time: deserializeParam(
          data['Time'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'PlantCarePlanItemStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PlantCarePlanItemStruct &&
        repeat == other.repeat &&
        customRepeat == other.customRepeat &&
        time == other.time;
  }

  @override
  int get hashCode => const ListEquality().hash([repeat, customRepeat, time]);
}

PlantCarePlanItemStruct createPlantCarePlanItemStruct({
  RepeatType? repeat,
  RepeatStruct? customRepeat,
  DateTime? time,
}) =>
    PlantCarePlanItemStruct(
      repeat: repeat,
      customRepeat: customRepeat ?? RepeatStruct(),
      time: time,
    );
