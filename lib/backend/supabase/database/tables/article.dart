import '../database.dart';

class ArticleTable extends SupabaseTable<ArticleRow> {
  @override
  String get tableName => 'article';

  @override
  ArticleRow createRow(Map<String, dynamic> data) => ArticleRow(data);
}

class ArticleRow extends SupabaseDataRow {
  ArticleRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ArticleTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get image => getField<String>('image');
  set image(String? value) => setField<String>('image', value);

  String? get title => getField<String>('title');
  set title(String? value) => setField<String>('title', value);

  String? get description => getField<String>('description');
  set description(String? value) => setField<String>('description', value);

  List<dynamic> get sections => getListField<dynamic>('sections');
  set sections(List<dynamic>? value) =>
      setListField<dynamic>('sections', value);
}
