// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PlantCarePlanStruct extends BaseStruct {
  PlantCarePlanStruct({
    PlantCarePlanItemStruct? watering,
    PlantCarePlanItemStruct? fertilize,
    PlantCarePlanItemStruct? repotting,
    PlantCarePlanItemStruct? pruning,
    PlantCarePlanItemStruct? humidity,
    PlantCarePlanItemStruct? soilcheck,
  })  : _watering = watering,
        _fertilize = fertilize,
        _repotting = repotting,
        _pruning = pruning,
        _humidity = humidity,
        _soilcheck = soilcheck;

  // "Watering" field.
  PlantCarePlanItemStruct? _watering;
  PlantCarePlanItemStruct get watering =>
      _watering ?? PlantCarePlanItemStruct();
  set watering(PlantCarePlanItemStruct? val) => _watering = val;

  void updateWatering(Function(PlantCarePlanItemStruct) updateFn) {
    updateFn(_watering ??= PlantCarePlanItemStruct());
  }

  bool hasWatering() => _watering != null;

  // "Fertilize" field.
  PlantCarePlanItemStruct? _fertilize;
  PlantCarePlanItemStruct get fertilize =>
      _fertilize ?? PlantCarePlanItemStruct();
  set fertilize(PlantCarePlanItemStruct? val) => _fertilize = val;

  void updateFertilize(Function(PlantCarePlanItemStruct) updateFn) {
    updateFn(_fertilize ??= PlantCarePlanItemStruct());
  }

  bool hasFertilize() => _fertilize != null;

  // "Repotting" field.
  PlantCarePlanItemStruct? _repotting;
  PlantCarePlanItemStruct get repotting =>
      _repotting ?? PlantCarePlanItemStruct();
  set repotting(PlantCarePlanItemStruct? val) => _repotting = val;

  void updateRepotting(Function(PlantCarePlanItemStruct) updateFn) {
    updateFn(_repotting ??= PlantCarePlanItemStruct());
  }

  bool hasRepotting() => _repotting != null;

  // "Pruning" field.
  PlantCarePlanItemStruct? _pruning;
  PlantCarePlanItemStruct get pruning => _pruning ?? PlantCarePlanItemStruct();
  set pruning(PlantCarePlanItemStruct? val) => _pruning = val;

  void updatePruning(Function(PlantCarePlanItemStruct) updateFn) {
    updateFn(_pruning ??= PlantCarePlanItemStruct());
  }

  bool hasPruning() => _pruning != null;

  // "Humidity" field.
  PlantCarePlanItemStruct? _humidity;
  PlantCarePlanItemStruct get humidity =>
      _humidity ?? PlantCarePlanItemStruct();
  set humidity(PlantCarePlanItemStruct? val) => _humidity = val;

  void updateHumidity(Function(PlantCarePlanItemStruct) updateFn) {
    updateFn(_humidity ??= PlantCarePlanItemStruct());
  }

  bool hasHumidity() => _humidity != null;

  // "Soilcheck" field.
  PlantCarePlanItemStruct? _soilcheck;
  PlantCarePlanItemStruct get soilcheck =>
      _soilcheck ?? PlantCarePlanItemStruct();
  set soilcheck(PlantCarePlanItemStruct? val) => _soilcheck = val;

  void updateSoilcheck(Function(PlantCarePlanItemStruct) updateFn) {
    updateFn(_soilcheck ??= PlantCarePlanItemStruct());
  }

  bool hasSoilcheck() => _soilcheck != null;

  static PlantCarePlanStruct fromMap(Map<String, dynamic> data) =>
      PlantCarePlanStruct(
        watering: data['Watering'] is PlantCarePlanItemStruct
            ? data['Watering']
            : PlantCarePlanItemStruct.maybeFromMap(data['Watering']),
        fertilize: data['Fertilize'] is PlantCarePlanItemStruct
            ? data['Fertilize']
            : PlantCarePlanItemStruct.maybeFromMap(data['Fertilize']),
        repotting: data['Repotting'] is PlantCarePlanItemStruct
            ? data['Repotting']
            : PlantCarePlanItemStruct.maybeFromMap(data['Repotting']),
        pruning: data['Pruning'] is PlantCarePlanItemStruct
            ? data['Pruning']
            : PlantCarePlanItemStruct.maybeFromMap(data['Pruning']),
        humidity: data['Humidity'] is PlantCarePlanItemStruct
            ? data['Humidity']
            : PlantCarePlanItemStruct.maybeFromMap(data['Humidity']),
        soilcheck: data['Soilcheck'] is PlantCarePlanItemStruct
            ? data['Soilcheck']
            : PlantCarePlanItemStruct.maybeFromMap(data['Soilcheck']),
      );

  static PlantCarePlanStruct? maybeFromMap(dynamic data) => data is Map
      ? PlantCarePlanStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Watering': _watering?.toMap(),
        'Fertilize': _fertilize?.toMap(),
        'Repotting': _repotting?.toMap(),
        'Pruning': _pruning?.toMap(),
        'Humidity': _humidity?.toMap(),
        'Soilcheck': _soilcheck?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Watering': serializeParam(
          _watering,
          ParamType.DataStruct,
        ),
        'Fertilize': serializeParam(
          _fertilize,
          ParamType.DataStruct,
        ),
        'Repotting': serializeParam(
          _repotting,
          ParamType.DataStruct,
        ),
        'Pruning': serializeParam(
          _pruning,
          ParamType.DataStruct,
        ),
        'Humidity': serializeParam(
          _humidity,
          ParamType.DataStruct,
        ),
        'Soilcheck': serializeParam(
          _soilcheck,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static PlantCarePlanStruct fromSerializableMap(Map<String, dynamic> data) =>
      PlantCarePlanStruct(
        watering: deserializeStructParam(
          data['Watering'],
          ParamType.DataStruct,
          false,
          structBuilder: PlantCarePlanItemStruct.fromSerializableMap,
        ),
        fertilize: deserializeStructParam(
          data['Fertilize'],
          ParamType.DataStruct,
          false,
          structBuilder: PlantCarePlanItemStruct.fromSerializableMap,
        ),
        repotting: deserializeStructParam(
          data['Repotting'],
          ParamType.DataStruct,
          false,
          structBuilder: PlantCarePlanItemStruct.fromSerializableMap,
        ),
        pruning: deserializeStructParam(
          data['Pruning'],
          ParamType.DataStruct,
          false,
          structBuilder: PlantCarePlanItemStruct.fromSerializableMap,
        ),
        humidity: deserializeStructParam(
          data['Humidity'],
          ParamType.DataStruct,
          false,
          structBuilder: PlantCarePlanItemStruct.fromSerializableMap,
        ),
        soilcheck: deserializeStructParam(
          data['Soilcheck'],
          ParamType.DataStruct,
          false,
          structBuilder: PlantCarePlanItemStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'PlantCarePlanStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PlantCarePlanStruct &&
        watering == other.watering &&
        fertilize == other.fertilize &&
        repotting == other.repotting &&
        pruning == other.pruning &&
        humidity == other.humidity &&
        soilcheck == other.soilcheck;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([watering, fertilize, repotting, pruning, humidity, soilcheck]);
}

PlantCarePlanStruct createPlantCarePlanStruct({
  PlantCarePlanItemStruct? watering,
  PlantCarePlanItemStruct? fertilize,
  PlantCarePlanItemStruct? repotting,
  PlantCarePlanItemStruct? pruning,
  PlantCarePlanItemStruct? humidity,
  PlantCarePlanItemStruct? soilcheck,
}) =>
    PlantCarePlanStruct(
      watering: watering ?? PlantCarePlanItemStruct(),
      fertilize: fertilize ?? PlantCarePlanItemStruct(),
      repotting: repotting ?? PlantCarePlanItemStruct(),
      pruning: pruning ?? PlantCarePlanItemStruct(),
      humidity: humidity ?? PlantCarePlanItemStruct(),
      soilcheck: soilcheck ?? PlantCarePlanItemStruct(),
    );
