// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PlantSectionsStruct extends BaseStruct {
  PlantSectionsStruct({
    String? title,
    List<String>? list,
  })  : _title = title,
        _list = list;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "list" field.
  List<String>? _list;
  List<String> get list => _list ?? const [];
  set list(List<String>? val) => _list = val;

  void updateList(Function(List<String>) updateFn) {
    updateFn(_list ??= []);
  }

  bool hasList() => _list != null;

  static PlantSectionsStruct fromMap(Map<String, dynamic> data) =>
      PlantSectionsStruct(
        title: data['title'] as String?,
        list: getDataList(data['list']),
      );

  static PlantSectionsStruct? maybeFromMap(dynamic data) => data is Map
      ? PlantSectionsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'title': _title,
        'list': _list,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'list': serializeParam(
          _list,
          ParamType.String,
          isList: true,
        ),
      }.withoutNulls;

  static PlantSectionsStruct fromSerializableMap(Map<String, dynamic> data) =>
      PlantSectionsStruct(
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        list: deserializeParam<String>(
          data['list'],
          ParamType.String,
          true,
        ),
      );

  @override
  String toString() => 'PlantSectionsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is PlantSectionsStruct &&
        title == other.title &&
        listEquality.equals(list, other.list);
  }

  @override
  int get hashCode => const ListEquality().hash([title, list]);
}

PlantSectionsStruct createPlantSectionsStruct({
  String? title,
}) =>
    PlantSectionsStruct(
      title: title,
    );
