// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PlantAboutStruct extends BaseStruct {
  PlantAboutStruct({
    String? mainDescription,
    String? negative,
    List<PlantSectionsStruct>? about,
  })  : _mainDescription = mainDescription,
        _negative = negative,
        _about = about;

  // "mainDescription" field.
  String? _mainDescription;
  String get mainDescription => _mainDescription ?? '';
  set mainDescription(String? val) => _mainDescription = val;

  bool hasMainDescription() => _mainDescription != null;

  // "negative" field.
  String? _negative;
  String get negative => _negative ?? '';
  set negative(String? val) => _negative = val;

  bool hasNegative() => _negative != null;

  // "about" field.
  List<PlantSectionsStruct>? _about;
  List<PlantSectionsStruct> get about => _about ?? const [];
  set about(List<PlantSectionsStruct>? val) => _about = val;

  void updateAbout(Function(List<PlantSectionsStruct>) updateFn) {
    updateFn(_about ??= []);
  }

  bool hasAbout() => _about != null;

  static PlantAboutStruct fromMap(Map<String, dynamic> data) =>
      PlantAboutStruct(
        mainDescription: data['mainDescription'] as String?,
        negative: data['negative'] as String?,
        about: getStructList(
          data['about'],
          PlantSectionsStruct.fromMap,
        ),
      );

  static PlantAboutStruct? maybeFromMap(dynamic data) => data is Map
      ? PlantAboutStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'mainDescription': _mainDescription,
        'negative': _negative,
        'about': _about?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'mainDescription': serializeParam(
          _mainDescription,
          ParamType.String,
        ),
        'negative': serializeParam(
          _negative,
          ParamType.String,
        ),
        'about': serializeParam(
          _about,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static PlantAboutStruct fromSerializableMap(Map<String, dynamic> data) =>
      PlantAboutStruct(
        mainDescription: deserializeParam(
          data['mainDescription'],
          ParamType.String,
          false,
        ),
        negative: deserializeParam(
          data['negative'],
          ParamType.String,
          false,
        ),
        about: deserializeStructParam<PlantSectionsStruct>(
          data['about'],
          ParamType.DataStruct,
          true,
          structBuilder: PlantSectionsStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'PlantAboutStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is PlantAboutStruct &&
        mainDescription == other.mainDescription &&
        negative == other.negative &&
        listEquality.equals(about, other.about);
  }

  @override
  int get hashCode =>
      const ListEquality().hash([mainDescription, negative, about]);
}

PlantAboutStruct createPlantAboutStruct({
  String? mainDescription,
  String? negative,
}) =>
    PlantAboutStruct(
      mainDescription: mainDescription,
      negative: negative,
    );
