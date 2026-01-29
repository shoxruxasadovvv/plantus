import 'package:collection/collection.dart';

enum Navigation {
  Home,
  Plants,
  Assistant,
  Profile,
}

enum ProPlan {
  Monthly,
  Annual,
}

enum ButtonRadius {
  First,
  Simple,
  Last,
  Optional,
}

enum TemperatureUnits {
  metric,
  imperial,
}

enum RepeatType {
  Everyday,
  Everyweek,
  Everymonth,
  NotSet,
  Custom,
}

enum TimeType {
  day,
  week,
  month,
  year,
}

enum Languages {
  English,
  Russian,
  Spain,
  Turkish,
  German,
  Chinese,
  Korean,
  Arabic,
}

enum FeadbackType {
  verygood,
  good,
  average,
  bad,
  verybad,
}

enum RemindType {
  Weatering,
  Fertilizing,
  Repotting,
}

enum ScannerMode {
  Identify,
  Diagnose,
  Multiple,
}

enum OverviewPages {
  Overview,
  Care,
  Diseases,
  Journal,
}

enum JournalStatus {
  Done,
  Skipped,
}

enum MessageType {
  ai,
  user,
}

enum CarePlanType {
  Watering,
  Fertilize,
  Repotting,
  Pruning,
  Humidity,
  Soilcheck,
}

extension FFEnumExtensions<T extends Enum> on T {
  String serialize() => name;
}

extension FFEnumListExtensions<T extends Enum> on Iterable<T> {
  T? deserialize(String? value) =>
      firstWhereOrNull((e) => e.serialize() == value);
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (Navigation):
      return Navigation.values.deserialize(value) as T?;
    case (ProPlan):
      return ProPlan.values.deserialize(value) as T?;
    case (ButtonRadius):
      return ButtonRadius.values.deserialize(value) as T?;
    case (TemperatureUnits):
      return TemperatureUnits.values.deserialize(value) as T?;
    case (RepeatType):
      return RepeatType.values.deserialize(value) as T?;
    case (TimeType):
      return TimeType.values.deserialize(value) as T?;
    case (Languages):
      return Languages.values.deserialize(value) as T?;
    case (FeadbackType):
      return FeadbackType.values.deserialize(value) as T?;
    case (RemindType):
      return RemindType.values.deserialize(value) as T?;
    case (ScannerMode):
      return ScannerMode.values.deserialize(value) as T?;
    case (OverviewPages):
      return OverviewPages.values.deserialize(value) as T?;
    case (JournalStatus):
      return JournalStatus.values.deserialize(value) as T?;
    case (MessageType):
      return MessageType.values.deserialize(value) as T?;
    case (CarePlanType):
      return CarePlanType.values.deserialize(value) as T?;
    default:
      return null;
  }
}
