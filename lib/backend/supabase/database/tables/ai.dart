import '../database.dart';

class AiTable extends SupabaseTable<AiRow> {
  @override
  String get tableName => 'ai';

  @override
  AiRow createRow(Map<String, dynamic> data) => AiRow(data);
}

class AiRow extends SupabaseDataRow {
  AiRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AiTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String get user => getField<String>('user')!;
  set user(String value) => setField<String>('user', value);

  List<dynamic> get messages => getListField<dynamic>('messages');
  set messages(List<dynamic>? value) =>
      setListField<dynamic>('messages', value);
}
