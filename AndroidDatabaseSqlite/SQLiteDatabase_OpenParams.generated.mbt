///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams>
/// java: android.database.sqlite.SQLiteDatabase$OpenParams
pub struct SQLiteDatabase_OpenParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteDatabase_OpenParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteDatabase_OpenParams with fn from_jobject(
  obj,
) {
  SQLiteDatabase_OpenParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteDatabase_OpenParams with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteDatabase$OpenParams")
}

///|
pub impl Eq for SQLiteDatabase_OpenParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteDatabase_OpenParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteDatabase_OpenParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteDatabase_OpenParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteDatabase_OpenParams with Eq::{equal, not_equal}

///|
pub extend SQLiteDatabase_OpenParams with Hash::{hash_combine, hash}

///|
pub extend SQLiteDatabase_OpenParams with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteDatabase_OpenParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SQLiteDatabase_OpenParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteDatabase_OpenParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteDatabase_OpenParams {
  fn as_sq_lite_database_open_params(Self) -> SQLiteDatabase_OpenParams
}

///|
pub impl IsSQLiteDatabase_OpenParams for SQLiteDatabase_OpenParams with fn as_sq_lite_database_open_params(
  self,
) {
  self
}

///|
pub extend SQLiteDatabase_OpenParams with IsSQLiteDatabase_OpenParams::{
  as_sq_lite_database_open_params,
}

///|
pub impl @JavaLang.IsObject for SQLiteDatabase_OpenParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteDatabase_OpenParams with @JavaLang.IsObject::{as_object}

///|
let m_sq_lite_database_open_params__cursor_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams", b"getCursorFactory", b"()Landroid/database/sqlite/SQLiteDatabase$CursorFactory;",
  false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams#getCursorFactory()>
pub fn SQLiteDatabase_OpenParams::cursor_factory(
  self : SQLiteDatabase_OpenParams,
) -> SQLiteDatabase_CursorFactory? raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_sq_lite_database_open_params__cursor_factory.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(SQLiteDatabase_CursorFactory::from_jobject(obj))
  }
}

///|
pub fn SQLiteDatabase_OpenParams::cursor_factory_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database_open_params__error_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams", b"getErrorHandler", b"()Landroid/database/DatabaseErrorHandler;",
  false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams#getErrorHandler()>
pub fn SQLiteDatabase_OpenParams::error_handler(
  self : SQLiteDatabase_OpenParams,
) -> @AndroidDatabase.DatabaseErrorHandler? raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_sq_lite_database_open_params__error_handler.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.DatabaseErrorHandler::from_jobject(obj))
  }
}

///|
pub fn SQLiteDatabase_OpenParams::error_handler_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database_open_params__idle_connection_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams", b"getIdleConnectionTimeout",
  b"()J", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams#getIdleConnectionTimeout()>
pub fn SQLiteDatabase_OpenParams::idle_connection_timeout(
  self : SQLiteDatabase_OpenParams,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_sq_lite_database_open_params__idle_connection_timeout.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn SQLiteDatabase_OpenParams::idle_connection_timeout_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database_open_params__journal_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams", b"getJournalMode", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams#getJournalMode()>
pub fn SQLiteDatabase_OpenParams::journal_mode(
  self : SQLiteDatabase_OpenParams,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_sq_lite_database_open_params__journal_mode.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn SQLiteDatabase_OpenParams::journal_mode_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_sq_lite_database_open_params__lookaside_slot_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams", b"getLookasideSlotCount",
  b"()I", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams#getLookasideSlotCount()>
pub fn SQLiteDatabase_OpenParams::lookaside_slot_count(
  self : SQLiteDatabase_OpenParams,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_sq_lite_database_open_params__lookaside_slot_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn SQLiteDatabase_OpenParams::lookaside_slot_count_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database_open_params__lookaside_slot_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams", b"getLookasideSlotSize",
  b"()I", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams#getLookasideSlotSize()>
pub fn SQLiteDatabase_OpenParams::lookaside_slot_size(
  self : SQLiteDatabase_OpenParams,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_sq_lite_database_open_params__lookaside_slot_size.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn SQLiteDatabase_OpenParams::lookaside_slot_size_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database_open_params__open_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams", b"getOpenFlags", b"()I",
  false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams#getOpenFlags()>
pub fn SQLiteDatabase_OpenParams::open_flags(
  self : SQLiteDatabase_OpenParams,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_sq_lite_database_open_params__open_flags.invoke_i32_0(self.0)
  value
}

///|
pub fn SQLiteDatabase_OpenParams::open_flags_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database_open_params__synchronous_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams", b"getSynchronousMode", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams#getSynchronousMode()>
pub fn SQLiteDatabase_OpenParams::synchronous_mode(
  self : SQLiteDatabase_OpenParams,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_sq_lite_database_open_params__synchronous_mode.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn SQLiteDatabase_OpenParams::synchronous_mode_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteDatabase_OpenParams::cast(
  obj : T,
) -> SQLiteDatabase_OpenParams? {
  @JniRuntime.cast(obj.as_jobject())
}
