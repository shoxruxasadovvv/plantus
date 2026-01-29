// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RemindersStruct extends BaseStruct {
  RemindersStruct({
    bool? reminder,
    RepeatType? repeat,
    RepeatStruct? customRepeat,
    DateTime? time,
    List<String>? plants,
  })  : _reminder = reminder,
        _repeat = repeat,
        _customRepeat = customRepeat,
        _time = time,
        _plants = plants;

  // "Reminder" field.
  bool? _reminder;
  bool get reminder => _reminder ?? true;
  set reminder(bool? val) => _reminder = val;

  bool hasReminder() => _reminder != null;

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

  // "Plants" field.
  List<String>? _plants;
  List<String> get plants => _plants ?? const [];
  set plants(List<String>? val) => _plants = val;

  void updatePlants(Function(List<String>) updateFn) {
    updateFn(_plants ??= []);
  }

  bool hasPlants() => _plants != null;

  static RemindersStruct fromMap(Map<String, dynamic> data) => RemindersStruct(
        reminder: data['Reminder'] as bool?,
        repeat: data['Repeat'] is RepeatType
            ? data['Repeat']
            : deserializeEnum<RepeatType>(data['Repeat']),
        customRepeat: data['CustomRepeat'] is RepeatStruct
            ? data['CustomRepeat']
            : RepeatStruct.maybeFromMap(data['CustomRepeat']),
        time: data['Time'] as DateTime?,
        plants: getDataList(data['Plants']),
      );

  static RemindersStruct? maybeFromMap(dynamic data) => data is Map
      ? RemindersStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Reminder': _reminder,
        'Repeat': _repeat?.serialize(),
        'CustomRepeat': _customRepeat?.toMap(),
        'Time': _time,
        'Plants': _plants,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Reminder': serializeParam(
          _reminder,
          ParamType.bool,
        ),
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
        'Plants': serializeParam(
          _plants,
          ParamType.String,
          isList: true,
        ),
      }.withoutNulls;

  static RemindersStruct fromSerializableMap(Map<String, dynamic> data) =>
      RemindersStruct(
        reminder: deserializeParam(
          data['Reminder'],
          ParamType.bool,
          false,
        ),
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
        plants: deserializeParam<String>(
          data['Plants'],
          ParamType.String,
          true,
        ),
      );

  @override
  String toString() => 'RemindersStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is RemindersStruct &&
        reminder == other.reminder &&
        repeat == other.repeat &&
        customRepeat == other.customRepeat &&
        time == other.time &&
        listEquality.equals(plants, other.plants);
  }

  @override
  int get hashCode =>
      const ListEquality().hash([reminder, repeat, customRepeat, time, plants]);
}

RemindersStruct createRemindersStruct({
  bool? reminder,
  RepeatType? repeat,
  RepeatStruct? customRepeat,
  DateTime? time,
}) =>
    RemindersStruct(
      reminder: reminder,
      repeat: repeat,
      customRepeat: customRepeat ?? RepeatStruct(),
      time: time,
    );
