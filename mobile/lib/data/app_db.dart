import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:uuid/uuid.dart';

part 'app_db.g.dart';

@DataClassName('DeviceRow')
class Device extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get deviceId => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AccountRow')
class Account extends Table {
  TextColumn get accountId => text()();
  TextColumn get email => text().nullable()();
  TextColumn get phone => text().nullable()();

  @override
  Set<Column> get primaryKey => {accountId};
}

@DataClassName('SettingsRow')
class Settings extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get language => text().nullable()();
  TextColumn get theme => text().withDefault(const Constant('light'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Device, Account, Settings])
class AppDb extends _$AppDb {
  AppDb([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'app'));

  @override
  int get schemaVersion => 1;

  Future<String> loadDeviceId() => transaction(() async {
    final saved = await select(device).getSingleOrNull();
    if (saved != null) return saved.deviceId;
    final id = const Uuid().v7();
    await into(device).insert(DeviceCompanion.insert(deviceId: id));
    return id;
  });

  Future<AccountRow?> loadAccount() => select(account).getSingleOrNull();

  Future<void> saveAccount(AccountRow row) => transaction(() async {
    await delete(account).go();
    await into(account).insert(row);
  });

  Future<void> clearAccount() => delete(account).go();

  Future<SettingsRow> loadSettings() async =>
      await select(settings).getSingleOrNull() ??
      await into(settings).insertReturning(const SettingsCompanion());

  Future<void> saveSettings(SettingsCompanion changes) =>
      update(settings).write(changes);
}
