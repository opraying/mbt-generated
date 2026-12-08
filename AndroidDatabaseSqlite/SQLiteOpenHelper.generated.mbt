///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper>
/// java: android.database.sqlite.SQLiteOpenHelper
pub struct SQLiteOpenHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteOpenHelper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteOpenHelper with fn from_jobject(obj) {
  SQLiteOpenHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteOpenHelper with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteOpenHelper")
}

///|
pub impl Eq for SQLiteOpenHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteOpenHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteOpenHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteOpenHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteOpenHelper with Eq::{equal, not_equal}

///|
pub extend SQLiteOpenHelper with Hash::{hash_combine, hash}

///|
pub extend SQLiteOpenHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteOpenHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SQLiteOpenHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteOpenHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteOpenHelper {
  fn as_sq_lite_open_helper(Self) -> SQLiteOpenHelper
}

///|
pub impl IsSQLiteOpenHelper for SQLiteOpenHelper with fn as_sq_lite_open_helper(
  self,
) {
  self
}

///|
pub extend SQLiteOpenHelper with IsSQLiteOpenHelper::{as_sq_lite_open_helper}

///|
pub impl @JavaLang.IsAutoCloseable for SQLiteOpenHelper with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend SQLiteOpenHelper with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for SQLiteOpenHelper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteOpenHelper with @JavaLang.IsObject::{as_object}

///|
let m_sq_lite_open_helper__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOpenHelper", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper#close()>
pub fn SQLiteOpenHelper::close(self : SQLiteOpenHelper) -> Unit {
  m_sq_lite_open_helper__close.invoke_void_0(self.0)
}

///|
let m_sq_lite_open_helper__database_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOpenHelper", b"getDatabaseName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper#getDatabaseName()>
pub fn SQLiteOpenHelper::database_name(self : SQLiteOpenHelper) -> String? {
  let value = m_sq_lite_open_helper__database_name.invoke_string_0(self.0)
  value
}

///|
let m_sq_lite_open_helper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOpenHelper", b"<init>", b"(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper#SQLiteOpenHelper(android.content.Context,%20java.lang.String,%20android.database.sqlite.SQLiteDatabase.CursorFactory,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T2 : IsSQLiteDatabase_CursorFactory] SQLiteOpenHelper::new(
  context : T0?,
  name : String?,
  factory : T2?,
  version : Int32,
) -> SQLiteOpenHelper {
  let args = m_sq_lite_open_helper__new.borrow_args(4)
  let held0 = match context {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_context().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string_opt(1, name)
  let held2 = match factory {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sq_lite_database_cursor_factory().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, version)
  let made = m_sq_lite_open_helper__new.invoke_new(args)
  args.drop_locals()
  m_sq_lite_open_helper__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => SQLiteOpenHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteOpenHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sq_lite_open_helper__new_database_error_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOpenHelper", b"<init>", b"(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILandroid/database/DatabaseErrorHandler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper#SQLiteOpenHelper(android.content.Context,%20java.lang.String,%20android.database.sqlite.SQLiteDatabase.CursorFactory,%20int,%20android.database.DatabaseErrorHandler)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : IsSQLiteDatabase_CursorFactory,
  T4 : @AndroidDatabase.IsDatabaseErrorHandler,
] SQLiteOpenHelper::new_database_error_handler(
  context : T0?,
  name : String?,
  factory : T2?,
  version : Int32,
  error_handler : T4?,
) -> SQLiteOpenHelper {
  let args = m_sq_lite_open_helper__new_database_error_handler.borrow_args(5)
  let held0 = match context {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_context().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string_opt(1, name)
  let held2 = match factory {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sq_lite_database_cursor_factory().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, version)
  let held4 = match error_handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_database_error_handler().as_jobject()
  }
  args.set_obj(4, held4)
  let made = m_sq_lite_open_helper__new_database_error_handler.invoke_new(args)
  args.drop_locals()
  m_sq_lite_open_helper__new_database_error_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => SQLiteOpenHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteOpenHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sq_lite_open_helper__new_int_open_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOpenHelper", b"<init>", b"(Landroid/content/Context;Ljava/lang/String;ILandroid/database/sqlite/SQLiteDatabase$OpenParams;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper#SQLiteOpenHelper(android.content.Context,%20java.lang.String,%20int,%20android.database.sqlite.SQLiteDatabase.OpenParams)>
pub fn[T0 : @AndroidContent.IsContext, T3 : IsSQLiteDatabase_OpenParams] SQLiteOpenHelper::new_int_open_params(
  context : T0?,
  name : String?,
  version : Int32,
  open_params : T3,
) -> SQLiteOpenHelper raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_sq_lite_open_helper__new_int_open_params.borrow_args(4)
  let held0 = match context {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_context().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string_opt(1, name)
  args.set_i32(2, version)
  let held3 = open_params.as_sq_lite_database_open_params().as_jobject()
  args.set_obj(3, held3)
  let made = m_sq_lite_open_helper__new_int_open_params.invoke_new(args)
  args.drop_locals()
  m_sq_lite_open_helper__new_int_open_params.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => SQLiteOpenHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteOpenHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SQLiteOpenHelper::new_int_open_params_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_sq_lite_open_helper__on_configure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOpenHelper", b"onConfigure", b"(Landroid/database/sqlite/SQLiteDatabase;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper#onConfigure(android.database.sqlite.SQLiteDatabase)>
pub fn[T : IsSQLiteDatabase] SQLiteOpenHelper::on_configure(
  self : SQLiteOpenHelper,
  db : T,
) -> Unit {
  m_sq_lite_open_helper__on_configure.invoke_void_obj(
    self.0,
    db.as_sq_lite_database().as_jobject(),
  )
}

///|
let m_sq_lite_open_helper__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOpenHelper", b"onCreate", b"(Landroid/database/sqlite/SQLiteDatabase;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper#onCreate(android.database.sqlite.SQLiteDatabase)>
pub fn[T : IsSQLiteDatabase] SQLiteOpenHelper::on_create(
  self : SQLiteOpenHelper,
  db : T,
) -> Unit {
  m_sq_lite_open_helper__on_create.invoke_void_obj(
    self.0,
    db.as_sq_lite_database().as_jobject(),
  )
}

///|
let m_sq_lite_open_helper__on_downgrade : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOpenHelper", b"onDowngrade", b"(Landroid/database/sqlite/SQLiteDatabase;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper#onDowngrade(android.database.sqlite.SQLiteDatabase,%20int,%20int)>
pub fn[T : IsSQLiteDatabase] SQLiteOpenHelper::on_downgrade(
  self : SQLiteOpenHelper,
  db : T,
  old_version : Int32,
  new_version : Int32,
) -> Unit {
  m_sq_lite_open_helper__on_downgrade.invoke_void_obj_i32_i32(
    self.0,
    db.as_sq_lite_database().as_jobject(),
    old_version,
    new_version,
  )
}

///|
let m_sq_lite_open_helper__on_open : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOpenHelper", b"onOpen", b"(Landroid/database/sqlite/SQLiteDatabase;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper#onOpen(android.database.sqlite.SQLiteDatabase)>
pub fn[T : IsSQLiteDatabase] SQLiteOpenHelper::on_open(
  self : SQLiteOpenHelper,
  db : T,
) -> Unit {
  m_sq_lite_open_helper__on_open.invoke_void_obj(
    self.0,
    db.as_sq_lite_database().as_jobject(),
  )
}

///|
let m_sq_lite_open_helper__on_upgrade : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOpenHelper", b"onUpgrade", b"(Landroid/database/sqlite/SQLiteDatabase;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper#onUpgrade(android.database.sqlite.SQLiteDatabase,%20int,%20int)>
pub fn[T : IsSQLiteDatabase] SQLiteOpenHelper::on_upgrade(
  self : SQLiteOpenHelper,
  db : T,
  old_version : Int32,
  new_version : Int32,
) -> Unit {
  m_sq_lite_open_helper__on_upgrade.invoke_void_obj_i32_i32(
    self.0,
    db.as_sq_lite_database().as_jobject(),
    old_version,
    new_version,
  )
}

///|
let m_sq_lite_open_helper__readable_database : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOpenHelper", b"getReadableDatabase", b"()Landroid/database/sqlite/SQLiteDatabase;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper#getReadableDatabase()>
pub fn SQLiteOpenHelper::readable_database(
  self : SQLiteOpenHelper,
) -> SQLiteDatabase? {
  let value = m_sq_lite_open_helper__readable_database.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SQLiteDatabase::from_jobject(obj))
  }
}

///|
let m_sq_lite_open_helper__set_idle_connection_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOpenHelper", b"setIdleConnectionTimeout", b"(J)V",
  false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper#setIdleConnectionTimeout(long)>
pub fn SQLiteOpenHelper::set_idle_connection_timeout(
  self : SQLiteOpenHelper,
  idle_connection_timeout_ms : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  m_sq_lite_open_helper__set_idle_connection_timeout.invoke_void_i64(
    self.0,
    idle_connection_timeout_ms,
  )
}

///|
pub fn SQLiteOpenHelper::set_idle_connection_timeout_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_open_helper__set_lookaside_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOpenHelper", b"setLookasideConfig", b"(II)V", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper#setLookasideConfig(int,%20int)>
pub fn SQLiteOpenHelper::set_lookaside_config(
  self : SQLiteOpenHelper,
  slot_size : Int32,
  slot_count : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  m_sq_lite_open_helper__set_lookaside_config.invoke_void_i32_i32(
    self.0,
    slot_size,
    slot_count,
  )
}

///|
pub fn SQLiteOpenHelper::set_lookaside_config_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_open_helper__set_open_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOpenHelper", b"setOpenParams", b"(Landroid/database/sqlite/SQLiteDatabase$OpenParams;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper#setOpenParams(android.database.sqlite.SQLiteDatabase.OpenParams)>
pub fn[T : IsSQLiteDatabase_OpenParams] SQLiteOpenHelper::set_open_params(
  self : SQLiteOpenHelper,
  open_params : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_sq_lite_open_helper__set_open_params.invoke_void_obj(
    self.0,
    open_params.as_sq_lite_database_open_params().as_jobject(),
  )
}

///|
pub fn SQLiteOpenHelper::set_open_params_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_sq_lite_open_helper__set_write_ahead_logging_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOpenHelper", b"setWriteAheadLoggingEnabled", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper#setWriteAheadLoggingEnabled(boolean)>
pub fn SQLiteOpenHelper::set_write_ahead_logging_enabled(
  self : SQLiteOpenHelper,
  enabled : Bool,
) -> Unit {
  m_sq_lite_open_helper__set_write_ahead_logging_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_sq_lite_open_helper__writable_database : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOpenHelper", b"getWritableDatabase", b"()Landroid/database/sqlite/SQLiteDatabase;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOpenHelper#getWritableDatabase()>
pub fn SQLiteOpenHelper::writable_database(
  self : SQLiteOpenHelper,
) -> SQLiteDatabase? {
  let value = m_sq_lite_open_helper__writable_database.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SQLiteDatabase::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteOpenHelper::cast(
  obj : T,
) -> SQLiteOpenHelper? {
  @JniRuntime.cast(obj.as_jobject())
}
