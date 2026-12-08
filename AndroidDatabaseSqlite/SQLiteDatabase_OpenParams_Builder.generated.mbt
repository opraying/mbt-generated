///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams.Builder>
/// java: android.database.sqlite.SQLiteDatabase$OpenParams$Builder
pub struct SQLiteDatabase_OpenParams_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteDatabase_OpenParams_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteDatabase_OpenParams_Builder with fn from_jobject(
  obj,
) {
  SQLiteDatabase_OpenParams_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteDatabase_OpenParams_Builder with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteDatabase$OpenParams$Builder")
}

///|
pub impl Eq for SQLiteDatabase_OpenParams_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteDatabase_OpenParams_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteDatabase_OpenParams_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteDatabase_OpenParams_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteDatabase_OpenParams_Builder with Eq::{equal, not_equal}

///|
pub extend SQLiteDatabase_OpenParams_Builder with Hash::{hash_combine, hash}

///|
pub extend SQLiteDatabase_OpenParams_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteDatabase_OpenParams_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SQLiteDatabase_OpenParams_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteDatabase_OpenParams_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteDatabase_OpenParams_Builder {
  fn as_sq_lite_database_open_params_builder(Self) -> SQLiteDatabase_OpenParams_Builder
}

///|
pub impl IsSQLiteDatabase_OpenParams_Builder for SQLiteDatabase_OpenParams_Builder with fn as_sq_lite_database_open_params_builder(
  self,
) {
  self
}

///|
pub extend SQLiteDatabase_OpenParams_Builder with IsSQLiteDatabase_OpenParams_Builder::{
  as_sq_lite_database_open_params_builder,
}

///|
pub impl @JavaLang.IsObject for SQLiteDatabase_OpenParams_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteDatabase_OpenParams_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_sq_lite_database_open_params_builder__add_open_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams$Builder", b"addOpenFlags",
  b"(I)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams.Builder#addOpenFlags(int)>
pub fn SQLiteDatabase_OpenParams_Builder::add_open_flags(
  self : SQLiteDatabase_OpenParams_Builder,
  open_flags : Int32,
) -> SQLiteDatabase_OpenParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_sq_lite_database_open_params_builder__add_open_flags.invoke_obj_i32(
    self.0,
    open_flags,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SQLiteDatabase_OpenParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SQLiteDatabase_OpenParams_Builder::from_jobject(obj)
  }
}

///|
pub fn SQLiteDatabase_OpenParams_Builder::add_open_flags_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database_open_params_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams$Builder", b"build", b"()Landroid/database/sqlite/SQLiteDatabase$OpenParams;",
  false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams.Builder#build()>
pub fn SQLiteDatabase_OpenParams_Builder::build(
  self : SQLiteDatabase_OpenParams_Builder,
) -> SQLiteDatabase_OpenParams raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_sq_lite_database_open_params_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SQLiteDatabase_OpenParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SQLiteDatabase_OpenParams::from_jobject(obj)
  }
}

///|
pub fn SQLiteDatabase_OpenParams_Builder::build_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database_open_params_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams$Builder", b"<init>", b"()V",
  false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams.Builder#Builder()>
pub fn SQLiteDatabase_OpenParams_Builder::new() -> SQLiteDatabase_OpenParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let made = m_sq_lite_database_open_params_builder__new.invoke_new_0()
  match made {
    Some(obj) => SQLiteDatabase_OpenParams_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteDatabase_OpenParams_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SQLiteDatabase_OpenParams_Builder::new_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database_open_params_builder__new_open_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams$Builder", b"<init>", b"(Landroid/database/sqlite/SQLiteDatabase$OpenParams;)V",
  false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams.Builder#Builder(android.database.sqlite.SQLiteDatabase.OpenParams)>
pub fn[T : IsSQLiteDatabase_OpenParams] SQLiteDatabase_OpenParams_Builder::new_open_params(
  params : T,
) -> SQLiteDatabase_OpenParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let made = m_sq_lite_database_open_params_builder__new_open_params.invoke_new_obj(
    params.as_sq_lite_database_open_params().as_jobject(),
  )
  match made {
    Some(obj) => SQLiteDatabase_OpenParams_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteDatabase_OpenParams_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SQLiteDatabase_OpenParams_Builder::new_open_params_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database_open_params_builder__remove_open_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams$Builder", b"removeOpenFlags",
  b"(I)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams.Builder#removeOpenFlags(int)>
pub fn SQLiteDatabase_OpenParams_Builder::remove_open_flags(
  self : SQLiteDatabase_OpenParams_Builder,
  open_flags : Int32,
) -> SQLiteDatabase_OpenParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_sq_lite_database_open_params_builder__remove_open_flags.invoke_obj_i32(
    self.0,
    open_flags,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SQLiteDatabase_OpenParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SQLiteDatabase_OpenParams_Builder::from_jobject(obj)
  }
}

///|
pub fn SQLiteDatabase_OpenParams_Builder::remove_open_flags_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database_open_params_builder__set_cursor_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams$Builder", b"setCursorFactory",
  b"(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;",
  false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams.Builder#setCursorFactory(android.database.sqlite.SQLiteDatabase.CursorFactory)>
pub fn[T : IsSQLiteDatabase_CursorFactory] SQLiteDatabase_OpenParams_Builder::set_cursor_factory(
  self : SQLiteDatabase_OpenParams_Builder,
  cursor_factory : T?,
) -> SQLiteDatabase_OpenParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let held0 = match cursor_factory {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sq_lite_database_cursor_factory().as_jobject()
  }
  let value = m_sq_lite_database_open_params_builder__set_cursor_factory.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SQLiteDatabase_OpenParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SQLiteDatabase_OpenParams_Builder::from_jobject(obj)
  }
}

///|
pub fn SQLiteDatabase_OpenParams_Builder::set_cursor_factory_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database_open_params_builder__set_error_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams$Builder", b"setErrorHandler",
  b"(Landroid/database/DatabaseErrorHandler;)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;",
  false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams.Builder#setErrorHandler(android.database.DatabaseErrorHandler)>
pub fn[T : @AndroidDatabase.IsDatabaseErrorHandler] SQLiteDatabase_OpenParams_Builder::set_error_handler(
  self : SQLiteDatabase_OpenParams_Builder,
  error_handler : T?,
) -> SQLiteDatabase_OpenParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let held0 = match error_handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_database_error_handler().as_jobject()
  }
  let value = m_sq_lite_database_open_params_builder__set_error_handler.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SQLiteDatabase_OpenParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SQLiteDatabase_OpenParams_Builder::from_jobject(obj)
  }
}

///|
pub fn SQLiteDatabase_OpenParams_Builder::set_error_handler_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database_open_params_builder__set_idle_connection_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams$Builder", b"setIdleConnectionTimeout",
  b"(J)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams.Builder#setIdleConnectionTimeout(long)>
pub fn SQLiteDatabase_OpenParams_Builder::set_idle_connection_timeout(
  self : SQLiteDatabase_OpenParams_Builder,
  idle_connection_timeout_ms : Int64,
) -> SQLiteDatabase_OpenParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_sq_lite_database_open_params_builder__set_idle_connection_timeout.invoke_obj_i64(
    self.0,
    idle_connection_timeout_ms,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SQLiteDatabase_OpenParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SQLiteDatabase_OpenParams_Builder::from_jobject(obj)
  }
}

///|
pub fn SQLiteDatabase_OpenParams_Builder::set_idle_connection_timeout_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database_open_params_builder__set_journal_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams$Builder", b"setJournalMode",
  b"(Ljava/lang/String;)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams.Builder#setJournalMode(java.lang.String)>
pub fn SQLiteDatabase_OpenParams_Builder::set_journal_mode(
  self : SQLiteDatabase_OpenParams_Builder,
  journal_mode : String,
) -> SQLiteDatabase_OpenParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_sq_lite_database_open_params_builder__set_journal_mode.borrow_args(
    1,
  )
  args.set_string(0, journal_mode)
  let value = m_sq_lite_database_open_params_builder__set_journal_mode.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_sq_lite_database_open_params_builder__set_journal_mode.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SQLiteDatabase_OpenParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SQLiteDatabase_OpenParams_Builder::from_jobject(obj)
  }
}

///|
pub fn SQLiteDatabase_OpenParams_Builder::set_journal_mode_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_sq_lite_database_open_params_builder__set_lookaside_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams$Builder", b"setLookasideConfig",
  b"(II)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams.Builder#setLookasideConfig(int,%20int)>
pub fn SQLiteDatabase_OpenParams_Builder::set_lookaside_config(
  self : SQLiteDatabase_OpenParams_Builder,
  slot_size : Int32,
  slot_count : Int32,
) -> SQLiteDatabase_OpenParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_sq_lite_database_open_params_builder__set_lookaside_config.invoke_obj_i32_i32(
    self.0,
    slot_size,
    slot_count,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SQLiteDatabase_OpenParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SQLiteDatabase_OpenParams_Builder::from_jobject(obj)
  }
}

///|
pub fn SQLiteDatabase_OpenParams_Builder::set_lookaside_config_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database_open_params_builder__set_open_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams$Builder", b"setOpenFlags",
  b"(I)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams.Builder#setOpenFlags(int)>
pub fn SQLiteDatabase_OpenParams_Builder::set_open_flags(
  self : SQLiteDatabase_OpenParams_Builder,
  open_flags : Int32,
) -> SQLiteDatabase_OpenParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_sq_lite_database_open_params_builder__set_open_flags.invoke_obj_i32(
    self.0,
    open_flags,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SQLiteDatabase_OpenParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SQLiteDatabase_OpenParams_Builder::from_jobject(obj)
  }
}

///|
pub fn SQLiteDatabase_OpenParams_Builder::set_open_flags_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database_open_params_builder__set_synchronous_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$OpenParams$Builder", b"setSynchronousMode",
  b"(Ljava/lang/String;)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.OpenParams.Builder#setSynchronousMode(java.lang.String)>
pub fn SQLiteDatabase_OpenParams_Builder::set_synchronous_mode(
  self : SQLiteDatabase_OpenParams_Builder,
  sync_mode : String,
) -> SQLiteDatabase_OpenParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_sq_lite_database_open_params_builder__set_synchronous_mode.borrow_args(
    1,
  )
  args.set_string(0, sync_mode)
  let value = m_sq_lite_database_open_params_builder__set_synchronous_mode.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_sq_lite_database_open_params_builder__set_synchronous_mode.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SQLiteDatabase_OpenParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SQLiteDatabase_OpenParams_Builder::from_jobject(obj)
  }
}

///|
pub fn SQLiteDatabase_OpenParams_Builder::set_synchronous_mode_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteDatabase_OpenParams_Builder::cast(
  obj : T,
) -> SQLiteDatabase_OpenParams_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
