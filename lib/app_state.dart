import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _isFirstStep = prefs.getBool('ff_isFirstStep') ?? _isFirstStep;
    });
    _safeInit(() {
      _chatCreated = prefs.getBool('ff_chatCreated') ?? _chatCreated;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_UserCollection')) {
        try {
          final serializedData = prefs.getString('ff_UserCollection') ?? '{}';
          _UserCollection =
              UsersStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      if (prefs.containsKey('ff_Location')) {
        try {
          final serializedData = prefs.getString('ff_Location') ?? '{}';
          _Location =
              CountriesStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _Temperature = prefs.containsKey('ff_Temperature')
          ? deserializeEnum<TemperatureUnits>(prefs.getString('ff_Temperature'))
          : _Temperature;
    });
    _safeInit(() {
      _Language = prefs.containsKey('ff_Language')
          ? deserializeEnum<Languages>(prefs.getString('ff_Language'))
          : _Language;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_WateringReminder')) {
        try {
          final serializedData = prefs.getString('ff_WateringReminder') ?? '{}';
          _WateringReminder =
              RemindersStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      if (prefs.containsKey('ff_FertilizingReminder')) {
        try {
          final serializedData =
              prefs.getString('ff_FertilizingReminder') ?? '{}';
          _FertilizingReminder =
              RemindersStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      if (prefs.containsKey('ff_RepottingReminder')) {
        try {
          final serializedData =
              prefs.getString('ff_RepottingReminder') ?? '{}';
          _RepottingReminder =
              RemindersStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _Notifications = prefs.getBool('ff_Notifications') ?? _Notifications;
    });
    _safeInit(() {
      _Vibration = prefs.getBool('ff_Vibration') ?? _Vibration;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_Weather')) {
        try {
          final serializedData = prefs.getString('ff_Weather') ?? '{}';
          _Weather =
              WeatherStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _isInited = false;
  bool get isInited => _isInited;
  set isInited(bool value) {
    _isInited = value;
  }

  bool _isFirstStep = true;
  bool get isFirstStep => _isFirstStep;
  set isFirstStep(bool value) {
    _isFirstStep = value;
    prefs.setBool('ff_isFirstStep', value);
  }

  bool _chatCreated = false;
  bool get chatCreated => _chatCreated;
  set chatCreated(bool value) {
    _chatCreated = value;
    prefs.setBool('ff_chatCreated', value);
  }

  bool _chatScrollToEnd = false;
  bool get chatScrollToEnd => _chatScrollToEnd;
  set chatScrollToEnd(bool value) {
    _chatScrollToEnd = value;
  }

  UsersStruct _UserCollection = UsersStruct();
  UsersStruct get UserCollection => _UserCollection;
  set UserCollection(UsersStruct value) {
    _UserCollection = value;
    prefs.setString('ff_UserCollection', value.serialize());
  }

  void updateUserCollectionStruct(Function(UsersStruct) updateFn) {
    updateFn(_UserCollection);
    prefs.setString('ff_UserCollection', _UserCollection.serialize());
  }

  CountriesStruct _Location = CountriesStruct.fromSerializableMap(
      jsonDecode('{\"name\":\"United States\",\"code\":\"USA\"}'));
  CountriesStruct get Location => _Location;
  set Location(CountriesStruct value) {
    _Location = value;
    prefs.setString('ff_Location', value.serialize());
  }

  void updateLocationStruct(Function(CountriesStruct) updateFn) {
    updateFn(_Location);
    prefs.setString('ff_Location', _Location.serialize());
  }

  TemperatureUnits? _Temperature = TemperatureUnits.metric;
  TemperatureUnits? get Temperature => _Temperature;
  set Temperature(TemperatureUnits? value) {
    _Temperature = value;
    value != null
        ? prefs.setString('ff_Temperature', value.serialize())
        : prefs.remove('ff_Temperature');
  }

  Languages? _Language = Languages.English;
  Languages? get Language => _Language;
  set Language(Languages? value) {
    _Language = value;
    value != null
        ? prefs.setString('ff_Language', value.serialize())
        : prefs.remove('ff_Language');
  }

  RemindersStruct _WateringReminder = RemindersStruct.fromSerializableMap(
      jsonDecode(
          '{\"Reminder\":\"true\",\"Repeat\":\"Everyday\",\"CustomRepeat\":\"{\\\"Value\\\":\\\"1\\\",\\\"Type\\\":\\\"day\\\"}\",\"Time\":\"1767207600000\",\"Plants\":\"[]\"}'));
  RemindersStruct get WateringReminder => _WateringReminder;
  set WateringReminder(RemindersStruct value) {
    _WateringReminder = value;
    prefs.setString('ff_WateringReminder', value.serialize());
  }

  void updateWateringReminderStruct(Function(RemindersStruct) updateFn) {
    updateFn(_WateringReminder);
    prefs.setString('ff_WateringReminder', _WateringReminder.serialize());
  }

  RemindersStruct _FertilizingReminder = RemindersStruct.fromSerializableMap(
      jsonDecode(
          '{\"Reminder\":\"true\",\"Repeat\":\"Everyday\",\"CustomRepeat\":\"{\\\"Value\\\":\\\"1\\\",\\\"Type\\\":\\\"day\\\"}\",\"Time\":\"1767207600000\",\"Plants\":\"[]\"}'));
  RemindersStruct get FertilizingReminder => _FertilizingReminder;
  set FertilizingReminder(RemindersStruct value) {
    _FertilizingReminder = value;
    prefs.setString('ff_FertilizingReminder', value.serialize());
  }

  void updateFertilizingReminderStruct(Function(RemindersStruct) updateFn) {
    updateFn(_FertilizingReminder);
    prefs.setString('ff_FertilizingReminder', _FertilizingReminder.serialize());
  }

  RemindersStruct _RepottingReminder = RemindersStruct.fromSerializableMap(
      jsonDecode(
          '{\"Reminder\":\"true\",\"Repeat\":\"Everyday\",\"CustomRepeat\":\"{\\\"Value\\\":\\\"1\\\",\\\"Type\\\":\\\"day\\\"}\",\"Time\":\"1767207600000\",\"Plants\":\"[]\"}'));
  RemindersStruct get RepottingReminder => _RepottingReminder;
  set RepottingReminder(RemindersStruct value) {
    _RepottingReminder = value;
    prefs.setString('ff_RepottingReminder', value.serialize());
  }

  void updateRepottingReminderStruct(Function(RemindersStruct) updateFn) {
    updateFn(_RepottingReminder);
    prefs.setString('ff_RepottingReminder', _RepottingReminder.serialize());
  }

  int _SelectedSegment = 1;
  int get SelectedSegment => _SelectedSegment;
  set SelectedSegment(int value) {
    _SelectedSegment = value;
  }

  bool _Notifications = true;
  bool get Notifications => _Notifications;
  set Notifications(bool value) {
    _Notifications = value;
    prefs.setBool('ff_Notifications', value);
  }

  bool _Vibration = true;
  bool get Vibration => _Vibration;
  set Vibration(bool value) {
    _Vibration = value;
    prefs.setBool('ff_Vibration', value);
  }

  WeatherStruct _Weather = WeatherStruct.fromSerializableMap(
      jsonDecode('{\"temp\":\"0\",\"location\":\"Globe\"}'));
  WeatherStruct get Weather => _Weather;
  set Weather(WeatherStruct value) {
    _Weather = value;
    prefs.setString('ff_Weather', value.serialize());
  }

  void updateWeatherStruct(Function(WeatherStruct) updateFn) {
    updateFn(_Weather);
    prefs.setString('ff_Weather', _Weather.serialize());
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
