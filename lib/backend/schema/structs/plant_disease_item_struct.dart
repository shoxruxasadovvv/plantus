// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PlantDiseaseItemStruct extends BaseStruct {
  PlantDiseaseItemStruct({
    String? image,
    String? title,
    String? description,
    String? nagitive,
    String? fix,
  })  : _image = image,
        _title = title,
        _description = description,
        _nagitive = nagitive,
        _fix = fix;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "nagitive" field.
  String? _nagitive;
  String get nagitive => _nagitive ?? '';
  set nagitive(String? val) => _nagitive = val;

  bool hasNagitive() => _nagitive != null;

  // "fix" field.
  String? _fix;
  String get fix => _fix ?? '';
  set fix(String? val) => _fix = val;

  bool hasFix() => _fix != null;

  static PlantDiseaseItemStruct fromMap(Map<String, dynamic> data) =>
      PlantDiseaseItemStruct(
        image: data['image'] as String?,
        title: data['title'] as String?,
        description: data['description'] as String?,
        nagitive: data['nagitive'] as String?,
        fix: data['fix'] as String?,
      );

  static PlantDiseaseItemStruct? maybeFromMap(dynamic data) => data is Map
      ? PlantDiseaseItemStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'image': _image,
        'title': _title,
        'description': _description,
        'nagitive': _nagitive,
        'fix': _fix,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'nagitive': serializeParam(
          _nagitive,
          ParamType.String,
        ),
        'fix': serializeParam(
          _fix,
          ParamType.String,
        ),
      }.withoutNulls;

  static PlantDiseaseItemStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      PlantDiseaseItemStruct(
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        nagitive: deserializeParam(
          data['nagitive'],
          ParamType.String,
          false,
        ),
        fix: deserializeParam(
          data['fix'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'PlantDiseaseItemStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PlantDiseaseItemStruct &&
        image == other.image &&
        title == other.title &&
        description == other.description &&
        nagitive == other.nagitive &&
        fix == other.fix;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([image, title, description, nagitive, fix]);
}

PlantDiseaseItemStruct createPlantDiseaseItemStruct({
  String? image,
  String? title,
  String? description,
  String? nagitive,
  String? fix,
}) =>
    PlantDiseaseItemStruct(
      image: image,
      title: title,
      description: description,
      nagitive: nagitive,
      fix: fix,
    );
