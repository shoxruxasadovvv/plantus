// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PlantOverviewStruct extends BaseStruct {
  PlantOverviewStruct({
    PlantAboutStruct? wateringNeeds,
    PlantAboutStruct? fertilizing,
    PlantAboutStruct? lightRequirement,
    PlantAboutStruct? humidity,
    PlantAboutStruct? temperatureRange,
    PlantAboutStruct? soilType,
    PlantAboutStruct? potDrainage,
    PlantAboutStruct? pruningNeeds,
  })  : _wateringNeeds = wateringNeeds,
        _fertilizing = fertilizing,
        _lightRequirement = lightRequirement,
        _humidity = humidity,
        _temperatureRange = temperatureRange,
        _soilType = soilType,
        _potDrainage = potDrainage,
        _pruningNeeds = pruningNeeds;

  // "WateringNeeds" field.
  PlantAboutStruct? _wateringNeeds;
  PlantAboutStruct get wateringNeeds => _wateringNeeds ?? PlantAboutStruct();
  set wateringNeeds(PlantAboutStruct? val) => _wateringNeeds = val;

  void updateWateringNeeds(Function(PlantAboutStruct) updateFn) {
    updateFn(_wateringNeeds ??= PlantAboutStruct());
  }

  bool hasWateringNeeds() => _wateringNeeds != null;

  // "Fertilizing" field.
  PlantAboutStruct? _fertilizing;
  PlantAboutStruct get fertilizing => _fertilizing ?? PlantAboutStruct();
  set fertilizing(PlantAboutStruct? val) => _fertilizing = val;

  void updateFertilizing(Function(PlantAboutStruct) updateFn) {
    updateFn(_fertilizing ??= PlantAboutStruct());
  }

  bool hasFertilizing() => _fertilizing != null;

  // "LightRequirement" field.
  PlantAboutStruct? _lightRequirement;
  PlantAboutStruct get lightRequirement =>
      _lightRequirement ?? PlantAboutStruct();
  set lightRequirement(PlantAboutStruct? val) => _lightRequirement = val;

  void updateLightRequirement(Function(PlantAboutStruct) updateFn) {
    updateFn(_lightRequirement ??= PlantAboutStruct());
  }

  bool hasLightRequirement() => _lightRequirement != null;

  // "Humidity" field.
  PlantAboutStruct? _humidity;
  PlantAboutStruct get humidity => _humidity ?? PlantAboutStruct();
  set humidity(PlantAboutStruct? val) => _humidity = val;

  void updateHumidity(Function(PlantAboutStruct) updateFn) {
    updateFn(_humidity ??= PlantAboutStruct());
  }

  bool hasHumidity() => _humidity != null;

  // "TemperatureRange" field.
  PlantAboutStruct? _temperatureRange;
  PlantAboutStruct get temperatureRange =>
      _temperatureRange ?? PlantAboutStruct();
  set temperatureRange(PlantAboutStruct? val) => _temperatureRange = val;

  void updateTemperatureRange(Function(PlantAboutStruct) updateFn) {
    updateFn(_temperatureRange ??= PlantAboutStruct());
  }

  bool hasTemperatureRange() => _temperatureRange != null;

  // "SoilType" field.
  PlantAboutStruct? _soilType;
  PlantAboutStruct get soilType => _soilType ?? PlantAboutStruct();
  set soilType(PlantAboutStruct? val) => _soilType = val;

  void updateSoilType(Function(PlantAboutStruct) updateFn) {
    updateFn(_soilType ??= PlantAboutStruct());
  }

  bool hasSoilType() => _soilType != null;

  // "PotDrainage" field.
  PlantAboutStruct? _potDrainage;
  PlantAboutStruct get potDrainage => _potDrainage ?? PlantAboutStruct();
  set potDrainage(PlantAboutStruct? val) => _potDrainage = val;

  void updatePotDrainage(Function(PlantAboutStruct) updateFn) {
    updateFn(_potDrainage ??= PlantAboutStruct());
  }

  bool hasPotDrainage() => _potDrainage != null;

  // "PruningNeeds" field.
  PlantAboutStruct? _pruningNeeds;
  PlantAboutStruct get pruningNeeds => _pruningNeeds ?? PlantAboutStruct();
  set pruningNeeds(PlantAboutStruct? val) => _pruningNeeds = val;

  void updatePruningNeeds(Function(PlantAboutStruct) updateFn) {
    updateFn(_pruningNeeds ??= PlantAboutStruct());
  }

  bool hasPruningNeeds() => _pruningNeeds != null;

  static PlantOverviewStruct fromMap(Map<String, dynamic> data) =>
      PlantOverviewStruct(
        wateringNeeds: data['WateringNeeds'] is PlantAboutStruct
            ? data['WateringNeeds']
            : PlantAboutStruct.maybeFromMap(data['WateringNeeds']),
        fertilizing: data['Fertilizing'] is PlantAboutStruct
            ? data['Fertilizing']
            : PlantAboutStruct.maybeFromMap(data['Fertilizing']),
        lightRequirement: data['LightRequirement'] is PlantAboutStruct
            ? data['LightRequirement']
            : PlantAboutStruct.maybeFromMap(data['LightRequirement']),
        humidity: data['Humidity'] is PlantAboutStruct
            ? data['Humidity']
            : PlantAboutStruct.maybeFromMap(data['Humidity']),
        temperatureRange: data['TemperatureRange'] is PlantAboutStruct
            ? data['TemperatureRange']
            : PlantAboutStruct.maybeFromMap(data['TemperatureRange']),
        soilType: data['SoilType'] is PlantAboutStruct
            ? data['SoilType']
            : PlantAboutStruct.maybeFromMap(data['SoilType']),
        potDrainage: data['PotDrainage'] is PlantAboutStruct
            ? data['PotDrainage']
            : PlantAboutStruct.maybeFromMap(data['PotDrainage']),
        pruningNeeds: data['PruningNeeds'] is PlantAboutStruct
            ? data['PruningNeeds']
            : PlantAboutStruct.maybeFromMap(data['PruningNeeds']),
      );

  static PlantOverviewStruct? maybeFromMap(dynamic data) => data is Map
      ? PlantOverviewStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'WateringNeeds': _wateringNeeds?.toMap(),
        'Fertilizing': _fertilizing?.toMap(),
        'LightRequirement': _lightRequirement?.toMap(),
        'Humidity': _humidity?.toMap(),
        'TemperatureRange': _temperatureRange?.toMap(),
        'SoilType': _soilType?.toMap(),
        'PotDrainage': _potDrainage?.toMap(),
        'PruningNeeds': _pruningNeeds?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'WateringNeeds': serializeParam(
          _wateringNeeds,
          ParamType.DataStruct,
        ),
        'Fertilizing': serializeParam(
          _fertilizing,
          ParamType.DataStruct,
        ),
        'LightRequirement': serializeParam(
          _lightRequirement,
          ParamType.DataStruct,
        ),
        'Humidity': serializeParam(
          _humidity,
          ParamType.DataStruct,
        ),
        'TemperatureRange': serializeParam(
          _temperatureRange,
          ParamType.DataStruct,
        ),
        'SoilType': serializeParam(
          _soilType,
          ParamType.DataStruct,
        ),
        'PotDrainage': serializeParam(
          _potDrainage,
          ParamType.DataStruct,
        ),
        'PruningNeeds': serializeParam(
          _pruningNeeds,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static PlantOverviewStruct fromSerializableMap(Map<String, dynamic> data) =>
      PlantOverviewStruct(
        wateringNeeds: deserializeStructParam(
          data['WateringNeeds'],
          ParamType.DataStruct,
          false,
          structBuilder: PlantAboutStruct.fromSerializableMap,
        ),
        fertilizing: deserializeStructParam(
          data['Fertilizing'],
          ParamType.DataStruct,
          false,
          structBuilder: PlantAboutStruct.fromSerializableMap,
        ),
        lightRequirement: deserializeStructParam(
          data['LightRequirement'],
          ParamType.DataStruct,
          false,
          structBuilder: PlantAboutStruct.fromSerializableMap,
        ),
        humidity: deserializeStructParam(
          data['Humidity'],
          ParamType.DataStruct,
          false,
          structBuilder: PlantAboutStruct.fromSerializableMap,
        ),
        temperatureRange: deserializeStructParam(
          data['TemperatureRange'],
          ParamType.DataStruct,
          false,
          structBuilder: PlantAboutStruct.fromSerializableMap,
        ),
        soilType: deserializeStructParam(
          data['SoilType'],
          ParamType.DataStruct,
          false,
          structBuilder: PlantAboutStruct.fromSerializableMap,
        ),
        potDrainage: deserializeStructParam(
          data['PotDrainage'],
          ParamType.DataStruct,
          false,
          structBuilder: PlantAboutStruct.fromSerializableMap,
        ),
        pruningNeeds: deserializeStructParam(
          data['PruningNeeds'],
          ParamType.DataStruct,
          false,
          structBuilder: PlantAboutStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'PlantOverviewStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PlantOverviewStruct &&
        wateringNeeds == other.wateringNeeds &&
        fertilizing == other.fertilizing &&
        lightRequirement == other.lightRequirement &&
        humidity == other.humidity &&
        temperatureRange == other.temperatureRange &&
        soilType == other.soilType &&
        potDrainage == other.potDrainage &&
        pruningNeeds == other.pruningNeeds;
  }

  @override
  int get hashCode => const ListEquality().hash([
        wateringNeeds,
        fertilizing,
        lightRequirement,
        humidity,
        temperatureRange,
        soilType,
        potDrainage,
        pruningNeeds
      ]);
}

PlantOverviewStruct createPlantOverviewStruct({
  PlantAboutStruct? wateringNeeds,
  PlantAboutStruct? fertilizing,
  PlantAboutStruct? lightRequirement,
  PlantAboutStruct? humidity,
  PlantAboutStruct? temperatureRange,
  PlantAboutStruct? soilType,
  PlantAboutStruct? potDrainage,
  PlantAboutStruct? pruningNeeds,
}) =>
    PlantOverviewStruct(
      wateringNeeds: wateringNeeds ?? PlantAboutStruct(),
      fertilizing: fertilizing ?? PlantAboutStruct(),
      lightRequirement: lightRequirement ?? PlantAboutStruct(),
      humidity: humidity ?? PlantAboutStruct(),
      temperatureRange: temperatureRange ?? PlantAboutStruct(),
      soilType: soilType ?? PlantAboutStruct(),
      potDrainage: potDrainage ?? PlantAboutStruct(),
      pruningNeeds: pruningNeeds ?? PlantAboutStruct(),
    );
