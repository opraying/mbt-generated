// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for SqlSqliteNode. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type BackupMetadata

///|
/// Read the `totalPages` field of `BackupMetadata`.
///
/// - **Upstream**: `@effect/sql-sqlite-node/SqliteClient.BackupMetadata.totalPages`
/// - **TS Signature**: `totalPages: number`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-sqlite-node/SqliteClient#BackupMetadata
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/sqlite-node/src/SqliteClient.ts#L86
pub fn BackupMetadata::total_pages(self : BackupMetadata) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_backup_metadata_total_pages(self))
}

///|
/// Read the `remainingPages` field of `BackupMetadata`.
///
/// - **Upstream**: `@effect/sql-sqlite-node/SqliteClient.BackupMetadata.remainingPages`
/// - **TS Signature**: `remainingPages: number`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-sqlite-node/SqliteClient#BackupMetadata
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/sqlite-node/src/SqliteClient.ts#L87
pub fn BackupMetadata::remaining_pages(self : BackupMetadata) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_backup_metadata_remaining_pages(self))
}

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type MigratorOptions

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type SqliteClientBatchResult

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type SqliteClientConfig

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type SqliteClientJoinOut

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type SqliteClientMakeResult

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type SqliteClientOnDialectOrElseOut

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type SqliteClientOnDialectOut

///|
/// - **Extension**: Generated opaque handle for `SqlSqliteNode`.
#external
pub type SqliteClientWithoutTransformsOut
