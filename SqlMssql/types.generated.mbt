// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for SqlMssql. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type DataType

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type MigratorOptions

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type MssqlClientBatchResult

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type MssqlClientConfig

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type MssqlClientJoinOut

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type MssqlClientMakeResult

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type MssqlClientOnDialectOrElseOut

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type MssqlClientOnDialectOut

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type MssqlClientWithoutTransformsOut

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type Parameter

///|
/// Read the `_tag` field of `Parameter`.
///
/// - **Upstream**: `@effect/sql-mssql/Parameter.Parameter._tag`
/// - **TS Signature**: `_tag: "Parameter"`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-mssql/Parameter#Parameter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/mssql/src/Parameter.ts#L46
pub fn Parameter::tag(self : Parameter) -> String {
  ffi_get_parameter_tag(self)
}

///|
/// Read the `name` field of `Parameter`.
///
/// - **Upstream**: `@effect/sql-mssql/Parameter.Parameter.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-mssql/Parameter#Parameter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/mssql/src/Parameter.ts#L47
pub fn Parameter::name(self : Parameter) -> String {
  ffi_get_parameter_name(self)
}

///|
/// Read the `type` field of `Parameter`.
///
/// - **Upstream**: `@effect/sql-mssql/Parameter.Parameter.type`
/// - **TS Signature**: `type: DataType`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-mssql/Parameter#Parameter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/mssql/src/Parameter.ts#L48
pub fn Parameter::type_(self : Parameter) -> DataType {
  ffi_get_parameter_type_(self)
}

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type Procedure

///|
/// Read the `_tag` field of `Procedure`.
///
/// - **Upstream**: `@effect/sql-mssql/Procedure.Procedure._tag`
/// - **TS Signature**: `_tag: "Procedure"`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-mssql/Procedure#Procedure
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/mssql/src/Procedure.ts
pub fn Procedure::tag(self : Procedure) -> String {
  ffi_get_procedure_tag(self)
}

///|
/// Read the `name` field of `Procedure`.
///
/// - **Upstream**: `@effect/sql-mssql/Procedure.Procedure.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/sql-mssql/Procedure#Procedure
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/sql/mssql/src/Procedure.ts
pub fn Procedure::name(self : Procedure) -> String {
  ffi_get_procedure_name(self)
}

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type ProcedureCompileOut

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type ProcedureOutputParamOut

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type ProcedureParamOut

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type ProcedureWithRowsOut

///|
/// - **Extension**: Generated opaque handle for `SqlMssql`.
#external
pub type ProcedureWithValues
