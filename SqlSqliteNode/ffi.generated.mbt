// Generated FFI declarations by scripts/gen-effect.mjs for SqlSqliteNode. Do not edit.

///|
extern "js" fn ffi_svc_sqlite_client_backup(
  self_ : SqliteClient,
  destination : String,
) -> @ffi.Js =
  #| (self_, destination) => self_.backup(destination)

///|
extern "js" fn ffi_svc_sqlite_client_load_extension(
  self_ : SqliteClient,
  path : String,
) -> @ffi.Js =
  #| (self_, path) => self_.loadExtension(path)

///|
extern "js" fn ffi_svc_sqlite_client_unsafe_(
  self_ : SqliteClient,
  sql : String,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sql, params) => self_.unsafe(sql, params)

///|
extern "js" fn ffi_svc_sqlite_client_literal(
  self_ : SqliteClient,
  sql : String,
) -> @ffi.Js =
  #| (self_, sql) => self_.literal(sql)

///|
extern "js" fn ffi_svc_sqlite_client_in_(
  self_ : SqliteClient,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.in(value)

///|
extern "js" fn ffi_svc_sqlite_client_insert(
  self_ : SqliteClient,
  value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value) => self_.insert(value)

///|
extern "js" fn ffi_svc_sqlite_client_update(
  self_ : SqliteClient,
  value : @ffi.Js,
  omit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, value, omit) => self_.update(value, omit)

///|
extern "js" fn ffi_svc_sqlite_client_and_(
  self_ : SqliteClient,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.and(clauses)

///|
extern "js" fn ffi_svc_sqlite_client_or_(
  self_ : SqliteClient,
  clauses : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clauses) => self_.or(clauses)

///|
extern "js" fn ffi_svc_sqlite_client_csv(
  self_ : SqliteClient,
  values : @ffi.Js,
) -> @ffi.Js =
  #| (self_, values) => self_.csv(values)

///|
extern "js" fn ffi_svc_sqlite_client_join(
  self_ : SqliteClient,
  literal : String,
  add_parens : @ffi.Js,
  fallback : @ffi.Js,
) -> @ffi.Js =
  #| (self_, literal, addParens, fallback) => self_.join(literal, addParens, fallback)

///|
extern "js" fn ffi_opts_sqlite_client_options(
  sqlite : () -> @ffi.Js,
  pg : () -> @ffi.Js,
  mysql : () -> @ffi.Js,
  mssql : () -> @ffi.Js,
  clickhouse : () -> @ffi.Js,
) -> @ffi.Js =
  #| (sqlite, pg, mysql, mssql, clickhouse) => {
  #|   const _o = {};
  #|   if (sqlite !== undefined) _o["sqlite"] = sqlite;
  #|   if (pg !== undefined) _o["pg"] = pg;
  #|   if (mysql !== undefined) _o["mysql"] = mysql;
  #|   if (mssql !== undefined) _o["mssql"] = mssql;
  #|   if (clickhouse !== undefined) _o["clickhouse"] = clickhouse;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_sqlite_client_on_dialect(
  self_ : SqliteClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialect(options)

///|
extern "js" fn ffi_opts_sqlite_client_options_2(
  or_else : () -> @ffi.Js,
  sqlite : @ffi.Js,
  pg : @ffi.Js,
  mysql : @ffi.Js,
  mssql : @ffi.Js,
  clickhouse : @ffi.Js,
) -> @ffi.Js =
  #| (orElse, sqlite, pg, mysql, mssql, clickhouse) => {
  #|   const _o = {};
  #|   if (orElse !== undefined) _o["orElse"] = orElse;
  #|   if (sqlite !== undefined) _o["sqlite"] = sqlite;
  #|   if (pg !== undefined) _o["pg"] = pg;
  #|   if (mysql !== undefined) _o["mysql"] = mysql;
  #|   if (mssql !== undefined) _o["mssql"] = mssql;
  #|   if (clickhouse !== undefined) _o["clickhouse"] = clickhouse;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_sqlite_client_on_dialect_or_else(
  self_ : SqliteClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.onDialectOrElse(options)

///|
extern "js" fn ffi_svc_sqlite_client_without_transforms(
  self_ : SqliteClient,
) -> @ffi.Js =
  #| (self_) => self_.withoutTransforms()

///|
extern "js" fn ffi_svc_sqlite_client_with_transaction(
  self_ : SqliteClient,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_self) => self_.withTransaction(arg_self)

///|
fn _gen_try_decode_union_4e7d7578(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SqlError" | "MigrationError" | "ResultLengthMismatch" => {
      let _e : Error = @Sql.SqlError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_sqlite_client_after_commit(
  self_ : SqliteClient,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.afterCommit(effect)

///|
extern "js" fn ffi_svc_sqlite_client_batch(
  self_ : SqliteClient,
  statements : @ffi.Js,
) -> @ffi.Js =
  #| (self_, statements) => self_.batch(statements)

///|
extern "js" fn ffi_svc_sqlite_client_reactive(
  self_ : SqliteClient,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactive(keys, effect)

///|
extern "js" fn ffi_svc_sqlite_client_reactive_mailbox(
  self_ : SqliteClient,
  keys : @ffi.Js,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, keys, effect) => self_.reactiveMailbox(keys, effect)

///|
extern "js" fn ffi_opts_sqlite_client_options_3(
  filename : @ffi.Js,
  readonly_ : @ffi.Js,
  prepare_cache_size : @ffi.Js,
  prepare_cache_ttl : @ffi.Js,
  disable_wal : @ffi.Js,
  busy_timeout : @ffi.Js,
  span_attributes : @ffi.Js,
  transform_result_names : @ffi.Js,
  transform_query_names : @ffi.Js,
) -> @ffi.Js =
  #| (filename, opt_readonly, prepareCacheSize, prepareCacheTTL, disableWAL, busyTimeout, spanAttributes, transformResultNames, transformQueryNames) => {
  #|   const _o = {};
  #|   if (filename !== undefined) _o["filename"] = filename;
  #|   if (opt_readonly !== undefined) _o["readonly"] = opt_readonly;
  #|   if (prepareCacheSize !== undefined) _o["prepareCacheSize"] = prepareCacheSize;
  #|   if (prepareCacheTTL !== undefined) _o["prepareCacheTTL"] = prepareCacheTTL;
  #|   if (disableWAL !== undefined) _o["disableWAL"] = disableWAL;
  #|   if (busyTimeout !== undefined) _o["busyTimeout"] = busyTimeout;
  #|   if (spanAttributes !== undefined) _o["spanAttributes"] = spanAttributes;
  #|   if (transformResultNames !== undefined) _o["transformResultNames"] = transformResultNames;
  #|   if (transformQueryNames !== undefined) _o["transformQueryNames"] = transformQueryNames;
  #|   return _o;
  #| }

///|
#module("@effect/sql-sqlite-node/SqliteClient")
extern "js" fn ffi_sqlite_client_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/sql-sqlite-node/SqliteClient")
extern "js" fn ffi_sqlite_client_layer_config(
  config : SqliteClientConfig,
) -> @ffi.Js = "layerConfig"

///|
fn _gen_try_decode_union_b4a5b449(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ConfigError" => {
      let _e : Error = @Config.ConfigError::from_raw(_raw)
      Some(_e)
    }
    "SqlError" | "MigrationError" | "ResultLengthMismatch" => {
      let _e : Error = @Sql.SqlError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@effect/sql-sqlite-node/SqliteClient")
extern "js" fn ffi_sqlite_client_layer(config : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("@effect/sql-sqlite-node/SqliteMigrator")
extern "js" fn ffi_sqlite_migrator_run(options : MigratorOptions) -> @ffi.Js = "run"

///|
#module("@effect/sql-sqlite-node/SqliteMigrator")
extern "js" fn ffi_sqlite_migrator_layer(options : MigratorOptions) -> @ffi.Js = "layer"

///|
#module("@effect/sql-sqlite-node/SqliteMigrator")
extern "js" fn ffi_sqlite_migrator_from_babel_glob(
  migrations : @ffi.Js,
) -> @ffi.Js = "fromBabelGlob"

///|
#module("@effect/sql-sqlite-node/SqliteMigrator")
extern "js" fn ffi_sqlite_migrator_from_record(migrations : @ffi.Js) -> @ffi.Js = "fromRecord"

///|
#module("@effect/sql-sqlite-node/SqliteMigrator")
extern "js" fn ffi_sqlite_migrator_from_file_system(
  directory : String,
) -> @ffi.Js = "fromFileSystem"

///|
extern "js" fn ffi_get_backup_metadata_total_pages(
  self_ : BackupMetadata,
) -> @ffi.Js =
  #| (self_) => self_.totalPages

///|
extern "js" fn ffi_get_backup_metadata_remaining_pages(
  self_ : BackupMetadata,
) -> @ffi.Js =
  #| (self_) => self_.remainingPages
