import '../database.dart';

class CarsTable extends SupabaseTable<CarsRow> {
  @override
  String get tableName => 'Cars';

  @override
  CarsRow createRow(Map<String, dynamic> data) => CarsRow(data);
}

class CarsRow extends SupabaseDataRow {
  CarsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CarsTable();

  String get id2 => getField<String>('ID2')!;
  set id2(String value) => setField<String>('ID2', value);

  DateTime? get createdAt => getField<DateTime>('CreatedAt');
  set createdAt(DateTime? value) => setField<DateTime>('CreatedAt', value);

  String get firstName1 => getField<String>('FirstName1')!;
  set firstName1(String value) => setField<String>('FirstName1', value);

  String get lastName1 => getField<String>('LastName1')!;
  set lastName1(String value) => setField<String>('LastName1', value);

  String get brand => getField<String>('Brand')!;
  set brand(String value) => setField<String>('Brand', value);

  String get type => getField<String>('Type')!;
  set type(String value) => setField<String>('Type', value);

  String get model => getField<String>('Model')!;
  set model(String value) => setField<String>('Model', value);

  String get year => getField<String>('Year')!;
  set year(String value) => setField<String>('Year', value);

  String get numberKM => getField<String>('NumberKM')!;
  set numberKM(String value) => setField<String>('NumberKM', value);

  String get photos => getField<String>('Photos')!;
  set photos(String value) => setField<String>('Photos', value);
}
