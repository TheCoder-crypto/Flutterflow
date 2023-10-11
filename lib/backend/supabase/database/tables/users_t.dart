import '../database.dart';

class UsersTTable extends SupabaseTable<UsersTRow> {
  @override
  String get tableName => 'UsersT';

  @override
  UsersTRow createRow(Map<String, dynamic> data) => UsersTRow(data);
}

class UsersTRow extends SupabaseDataRow {
  UsersTRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UsersTTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String get email => getField<String>('email')!;
  set email(String value) => setField<String>('email', value);
}
