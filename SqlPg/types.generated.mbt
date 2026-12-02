// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for SqlPg. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type AuthError

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type BatchStatement

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type CodecError

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type Column

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type EncodeError

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type FieldReader

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type FrontendMessage

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type MigratorOptions

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type Parameter

///|
/// Read the `oid` field of `Parameter`.
///
/// - **Upstream**: `@effect/sql-pg/PgTypes.Parameter.oid`
/// - **TS Signature**: `oid: number`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-pg/PgTypes#Parameter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/pg/src/PgTypes.ts#L2155
pub fn Parameter::oid(self : Parameter) -> Double {
  ffi_get_parameter_oid(self)
}

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type ParseError

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type Parser

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgAuthScramContinueOutOk

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgAuthScramInitOutOk

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientAcquire

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientBatchResult

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientConfig

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientJoinOut

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientMakeClientResult

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientMakeResult

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientOnDialectOrElseOut

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientOnDialectOut

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientOptions

///|
/// Construct a `PgClientOptions` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `PgClientOptions`.
pub fn PgClientOptions::make(
  url? : @Providers.Redacted[String],
  host? : String,
  port? : Double,
  path? : String,
  database? : String,
  username? : String,
  connect_timeout? : @Effect.Duration,
  keep_alive? : @Effect.Duration,
  application_name? : String,
  startup_parameters? : Json,
  startup_options? : String,
  span_attributes? : Map[String, Json],
  transform_result_names? : (String) -> String,
  transform_query_names? : (String) -> String,
  transform_json? : Bool,
  types? : @Chat.Registry,
  multiplex? : Bool,
  multiplex_concurrency? : Double,
  prepare? : Bool,
  prepared_statement_cache_size? : Double,
  max_message_size? : Double,
  on_acquire? : @Effect.Effect[Unit, @Effect.NoError, @Schema.Unknown],
  acquire_for_stream? : Bool,
) -> PgClientOptions {
  ffi_make_pg_client_options(
    match url {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match host {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match port {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match path {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match database {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match username {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match connect_timeout {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match keep_alive {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match application_name {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match startup_parameters {
      Some(_ov) => @ffi.ffi_json_to_js(_ov)
      None => @ffi.ffi_undefined()
    },
    match startup_options {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match span_attributes {
      Some(_ov) =>
        @ffi.ffi_map_to_record(_ov, fn(_mv0) { @ffi.ffi_json_to_js(_mv0) })
      None => @ffi.ffi_undefined()
    },
    match transform_result_names {
      Some(_cb) =>
        @ffi.js(fn(_fx : @ffi.Js) -> @ffi.Js { @ffi.js(_cb(_fx.cast())) })
      None => @ffi.ffi_undefined()
    },
    match transform_query_names {
      Some(_cb) =>
        @ffi.js(fn(_fx : @ffi.Js) -> @ffi.Js { @ffi.js(_cb(_fx.cast())) })
      None => @ffi.ffi_undefined()
    },
    match transform_json {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match types {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match multiplex {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match multiplex_concurrency {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match prepare {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match prepared_statement_cache_size {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match max_message_size {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match on_acquire {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match acquire_for_stream {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Construct a `PgClientOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn PgClientOptions::from_json(json : Json) -> PgClientOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgClientWithoutTransformsOut

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgPoolConfig

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgProtocolMakeBindEncoderOut

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgProtocolOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type PgTypesEncodeParameterOutOk

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type Range

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type SqlPgConfig

///|
/// Construct a `SqlPgConfig` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn SqlPgConfig::from_json(json : Json) -> SqlPgConfig {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type SqlPgResult

///|
/// Read the `command` field of `SqlPgResult`.
///
/// - **Extension**: Generated data-record field getter for `@effect/sql-pg/PgConnection.PgConnection.query` (`command: string`).
pub fn SqlPgResult::command(self : SqlPgResult) -> String {
  ffi_get_sql_pg_result_command(self)
}

///|
/// Read the `rowCount` field of `SqlPgResult`.
///
/// - **Extension**: Generated data-record field getter for `@effect/sql-pg/PgConnection.PgConnection.query` (`rowCount: number`).
pub fn SqlPgResult::row_count(self : SqlPgResult) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_sql_pg_result_row_count(self))
}

///|
/// Read the `oid` field of `SqlPgResult`.
///
/// - **Extension**: Generated data-record field getter for `@effect/sql-pg/PgConnection.PgConnection.query` (`oid: number | null`).
pub fn SqlPgResult::oid(self : SqlPgResult) -> Double? {
  let _jo0 = ffi_get_sql_pg_result_oid(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `rows` field of `SqlPgResult`.
///
/// - **Extension**: Generated data-record field getter for `@effect/sql-pg/PgConnection.PgConnection.query` (`rows: readonly Row[]`).
pub fn SqlPgResult::rows(self : SqlPgResult) -> Array[@Sql.Row] {
  let _ja0 : FixedArray[@Sql.Row] = ffi_get_sql_pg_result_rows(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type TextResult

///|
/// Read the `command` field of `TextResult`.
///
/// - **Upstream**: `@effect/sql-pg/PgConnection.TextResult.command`
/// - **TS Signature**: `command: string`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-pg/PgConnection#TextResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/pg/src/PgConnection.ts#L195
pub fn TextResult::command(self : TextResult) -> String {
  ffi_get_text_result_command(self)
}

///|
/// Read the `rowCount` field of `TextResult`.
///
/// - **Upstream**: `@effect/sql-pg/PgConnection.TextResult.rowCount`
/// - **TS Signature**: `rowCount: number`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-pg/PgConnection#TextResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/pg/src/PgConnection.ts#L196
pub fn TextResult::row_count(self : TextResult) -> Double {
  ffi_get_text_result_row_count(self)
}

///|
/// Read the `oid` field of `TextResult`.
///
/// - **Upstream**: `@effect/sql-pg/PgConnection.TextResult.oid`
/// - **TS Signature**: `oid: number | null`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-pg/PgConnection#TextResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/pg/src/PgConnection.ts#L197
pub fn TextResult::oid(self : TextResult) -> Double? {
  let _jo0 = ffi_get_text_result_oid(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `SqlPg`.
#external
pub type ValueSink
