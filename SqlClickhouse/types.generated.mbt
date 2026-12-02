// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for SqlClickhouse. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type ClickhouseClientBatchResult

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type ClickhouseClientConfig

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type ClickhouseClientJoinOut

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type ClickhouseClientMakeResult

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type ClickhouseClientOnDialectOrElseOut

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type ClickhouseClientOnDialectOut

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type ClickhouseClientOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type ClickhouseClientSettings

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type ClickhouseClientWithoutTransformsOut

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type InsertResult

///|
/// Read the `executed` field of `InsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@effect/sql-clickhouse/ClickhouseClient.ClickhouseClient.insertQuery` (`executed: boolean`).
pub fn InsertResult::executed(self : InsertResult) -> Bool {
  @ffi.ffi_to_bool(ffi_get_insert_result_executed(self))
}

///|
/// Read the `query_id` field of `InsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@effect/sql-clickhouse/ClickhouseClient.ClickhouseClient.insertQuery` (`query_id: string`).
pub fn InsertResult::query_id(self : InsertResult) -> String {
  ffi_get_insert_result_query_id(self)
}

///|
/// Read the `http_status_code` field of `InsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@effect/sql-clickhouse/ClickhouseClient.ClickhouseClient.insertQuery` (`http_status_code?: number | undefined`).
pub fn InsertResult::http_status_code(self : InsertResult) -> Double? {
  let _jo0 = ffi_get_insert_result_http_status_code(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `SqlClickhouse`.
#external
pub type MigratorOptions
