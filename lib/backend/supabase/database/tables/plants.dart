import '../database.dart';

class PlantsTable extends SupabaseTable<PlantsRow> {
  @override
  String get tableName => 'plants';

  @override
  PlantsRow createRow(Map<String, dynamic> data) => PlantsRow(data);
}

class PlantsRow extends SupabaseDataRow {
  PlantsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PlantsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get description => getField<String>('description');
  set description(String? value) => setField<String>('description', value);

  List<String> get labels => getListField<String>('labels');
  set labels(List<String>? value) => setListField<String>('labels', value);

  List<String> get images => getListField<String>('images');
  set images(List<String>? value) => setListField<String>('images', value);

  dynamic get overview => getField<dynamic>('overview');
  set overview(dynamic value) => setField<dynamic>('overview', value);

  dynamic get careplan => getField<dynamic>('careplan');
  set careplan(dynamic value) => setField<dynamic>('careplan', value);

  List<dynamic> get disease => getListField<dynamic>('disease');
  set disease(List<dynamic>? value) => setListField<dynamic>('disease', value);
}
