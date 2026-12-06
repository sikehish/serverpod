import 'package:sqlite_async/sqlite_async.dart';

/// Builds the factory used to initialize every SQLite connection in a pool.
///
/// The builder is invoked before the pool opens its connections. Use the
/// supplied `path` and `options` when constructing a factory to retain the
/// configured database location and pool settings. The returned factory
/// must be safe to transfer to background isolates.
///
/// For platform-specific initialization, use the corresponding
/// `sqlite_async` native or web factory. Do not put secrets in the database
/// path.
typedef SqliteOpenFactoryBuilder =
    SqliteOpenFactory Function(String path, SqliteOptions options);
