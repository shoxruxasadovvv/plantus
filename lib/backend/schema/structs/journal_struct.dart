// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class JournalStruct extends BaseStruct {
  JournalStruct({
    String? task,
    int? time,
    JournalStatus? status,
  })  : _task = task,
        _time = time,
        _status = status;

  // "Task" field.
  String? _task;
  String get task => _task ?? '';
  set task(String? val) => _task = val;

  bool hasTask() => _task != null;

  // "Time" field.
  int? _time;
  int get time => _time ?? 0;
  set time(int? val) => _time = val;

  void incrementTime(int amount) => time = time + amount;

  bool hasTime() => _time != null;

  // "Status" field.
  JournalStatus? _status;
  JournalStatus? get status => _status;
  set status(JournalStatus? val) => _status = val;

  bool hasStatus() => _status != null;

  static JournalStruct fromMap(Map<String, dynamic> data) => JournalStruct(
        task: data['Task'] as String?,
        time: castToType<int>(data['Time']),
        status: data['Status'] is JournalStatus
            ? data['Status']
            : deserializeEnum<JournalStatus>(data['Status']),
      );

  static JournalStruct? maybeFromMap(dynamic data) =>
      data is Map ? JournalStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'Task': _task,
        'Time': _time,
        'Status': _status?.serialize(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Task': serializeParam(
          _task,
          ParamType.String,
        ),
        'Time': serializeParam(
          _time,
          ParamType.int,
        ),
        'Status': serializeParam(
          _status,
          ParamType.Enum,
        ),
      }.withoutNulls;

  static JournalStruct fromSerializableMap(Map<String, dynamic> data) =>
      JournalStruct(
        task: deserializeParam(
          data['Task'],
          ParamType.String,
          false,
        ),
        time: deserializeParam(
          data['Time'],
          ParamType.int,
          false,
        ),
        status: deserializeParam<JournalStatus>(
          data['Status'],
          ParamType.Enum,
          false,
        ),
      );

  @override
  String toString() => 'JournalStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is JournalStruct &&
        task == other.task &&
        time == other.time &&
        status == other.status;
  }

  @override
  int get hashCode => const ListEquality().hash([task, time, status]);
}

JournalStruct createJournalStruct({
  String? task,
  int? time,
  JournalStatus? status,
}) =>
    JournalStruct(
      task: task,
      time: time,
      status: status,
    );
