import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/app_database.dart';
import 'service_repository.dart';
import 'song_repository.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final songRepositoryProvider = Provider<SongRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return SongRepository(db.songDao);
});

final serviceRepositoryProvider = Provider<ServiceRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return ServiceRepository(db.serviceDao);
});
