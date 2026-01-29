// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PlantInformationStruct extends BaseStruct {
  PlantInformationStruct({
    String? name,
    String? description,
    List<String>? labels,
    PlantOverviewStruct? overview,
    PlantCarePlanStruct? careplan,
    List<String>? images,
    List<PlantDiseaseItemStruct>? disease,
  })  : _name = name,
        _description = description,
        _labels = labels,
        _overview = overview,
        _careplan = careplan,
        _images = images,
        _disease = disease;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "labels" field.
  List<String>? _labels;
  List<String> get labels => _labels ?? const [];
  set labels(List<String>? val) => _labels = val;

  void updateLabels(Function(List<String>) updateFn) {
    updateFn(_labels ??= []);
  }

  bool hasLabels() => _labels != null;

  // "overview" field.
  PlantOverviewStruct? _overview;
  PlantOverviewStruct get overview => _overview ?? PlantOverviewStruct();
  set overview(PlantOverviewStruct? val) => _overview = val;

  void updateOverview(Function(PlantOverviewStruct) updateFn) {
    updateFn(_overview ??= PlantOverviewStruct());
  }

  bool hasOverview() => _overview != null;

  // "careplan" field.
  PlantCarePlanStruct? _careplan;
  PlantCarePlanStruct get careplan => _careplan ?? PlantCarePlanStruct();
  set careplan(PlantCarePlanStruct? val) => _careplan = val;

  void updateCareplan(Function(PlantCarePlanStruct) updateFn) {
    updateFn(_careplan ??= PlantCarePlanStruct());
  }

  bool hasCareplan() => _careplan != null;

  // "images" field.
  List<String>? _images;
  List<String> get images => _images ?? const [];
  set images(List<String>? val) => _images = val;

  void updateImages(Function(List<String>) updateFn) {
    updateFn(_images ??= []);
  }

  bool hasImages() => _images != null;

  // "disease" field.
  List<PlantDiseaseItemStruct>? _disease;
  List<PlantDiseaseItemStruct> get disease => _disease ?? const [];
  set disease(List<PlantDiseaseItemStruct>? val) => _disease = val;

  void updateDisease(Function(List<PlantDiseaseItemStruct>) updateFn) {
    updateFn(_disease ??= []);
  }

  bool hasDisease() => _disease != null;

  static PlantInformationStruct fromMap(Map<String, dynamic> data) =>
      PlantInformationStruct(
        name: data['name'] as String?,
        description: data['description'] as String?,
        labels: getDataList(data['labels']),
        overview: data['overview'] is PlantOverviewStruct
            ? data['overview']
            : PlantOverviewStruct.maybeFromMap(data['overview']),
        careplan: data['careplan'] is PlantCarePlanStruct
            ? data['careplan']
            : PlantCarePlanStruct.maybeFromMap(data['careplan']),
        images: getDataList(data['images']),
        disease: getStructList(
          data['disease'],
          PlantDiseaseItemStruct.fromMap,
        ),
      );

  static PlantInformationStruct? maybeFromMap(dynamic data) => data is Map
      ? PlantInformationStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'description': _description,
        'labels': _labels,
        'overview': _overview?.toMap(),
        'careplan': _careplan?.toMap(),
        'images': _images,
        'disease': _disease?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'labels': serializeParam(
          _labels,
          ParamType.String,
          isList: true,
        ),
        'overview': serializeParam(
          _overview,
          ParamType.DataStruct,
        ),
        'careplan': serializeParam(
          _careplan,
          ParamType.DataStruct,
        ),
        'images': serializeParam(
          _images,
          ParamType.String,
          isList: true,
        ),
        'disease': serializeParam(
          _disease,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static PlantInformationStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      PlantInformationStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        labels: deserializeParam<String>(
          data['labels'],
          ParamType.String,
          true,
        ),
        overview: deserializeStructParam(
          data['overview'],
          ParamType.DataStruct,
          false,
          structBuilder: PlantOverviewStruct.fromSerializableMap,
        ),
        careplan: deserializeStructParam(
          data['careplan'],
          ParamType.DataStruct,
          false,
          structBuilder: PlantCarePlanStruct.fromSerializableMap,
        ),
        images: deserializeParam<String>(
          data['images'],
          ParamType.String,
          true,
        ),
        disease: deserializeStructParam<PlantDiseaseItemStruct>(
          data['disease'],
          ParamType.DataStruct,
          true,
          structBuilder: PlantDiseaseItemStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'PlantInformationStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is PlantInformationStruct &&
        name == other.name &&
        description == other.description &&
        listEquality.equals(labels, other.labels) &&
        overview == other.overview &&
        careplan == other.careplan &&
        listEquality.equals(images, other.images) &&
        listEquality.equals(disease, other.disease);
  }

  @override
  int get hashCode => const ListEquality()
      .hash([name, description, labels, overview, careplan, images, disease]);
}

PlantInformationStruct createPlantInformationStruct({
  String? name,
  String? description,
  PlantOverviewStruct? overview,
  PlantCarePlanStruct? careplan,
}) =>
    PlantInformationStruct(
      name: name,
      description: description,
      overview: overview ?? PlantOverviewStruct(),
      careplan: careplan ?? PlantCarePlanStruct(),
    );
