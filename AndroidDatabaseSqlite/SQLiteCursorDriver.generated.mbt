///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursorDriver>
/// java: android.database.sqlite.SQLiteCursorDriver
pub struct SQLiteCursorDriver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteCursorDriver with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteCursorDriver with fn from_jobject(obj) {
  SQLiteCursorDriver(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteCursorDriver with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteCursorDriver")
}

///|
pub impl Eq for SQLiteCursorDriver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteCursorDriver with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteCursorDriver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteCursorDriver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteCursorDriver with Eq::{equal, not_equal}

///|
pub extend SQLiteCursorDriver with Hash::{hash_combine, hash}

///|
pub extend SQLiteCursorDriver with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteCursorDriver with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SQLiteCursorDriver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteCursorDriver with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteCursorDriver {
  fn as_sq_lite_cursor_driver(Self) -> SQLiteCursorDriver
}

///|
pub impl IsSQLiteCursorDriver for SQLiteCursorDriver with fn as_sq_lite_cursor_driver(
  self,
) {
  self
}

///|
pub extend SQLiteCursorDriver with IsSQLiteCursorDriver::{
  as_sq_lite_cursor_driver,
}

///|
pub impl @JavaLang.IsObject for SQLiteCursorDriver with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteCursorDriver with @JavaLang.IsObject::{as_object}

///|
let m_sq_lite_cursor_driver__cursor_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursorDriver", b"cursorClosed", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursorDriver#cursorClosed()>
pub fn SQLiteCursorDriver::cursor_closed(self : SQLiteCursorDriver) -> Unit {
  m_sq_lite_cursor_driver__cursor_closed.invoke_void_0(self.0)
}

///|
let m_sq_lite_cursor_driver__cursor_deactivated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursorDriver", b"cursorDeactivated", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursorDriver#cursorDeactivated()>
pub fn SQLiteCursorDriver::cursor_deactivated(
  self : SQLiteCursorDriver,
) -> Unit {
  m_sq_lite_cursor_driver__cursor_deactivated.invoke_void_0(self.0)
}

///|
let m_sq_lite_cursor_driver__cursor_requeried : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursorDriver", b"cursorRequeried", b"(Landroid/database/Cursor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursorDriver#cursorRequeried(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] SQLiteCursorDriver::cursor_requeried(
  self : SQLiteCursorDriver,
  arg0 : T,
) -> Unit {
  m_sq_lite_cursor_driver__cursor_requeried.invoke_void_obj(
    self.0,
    arg0.as_cursor().as_jobject(),
  )
}

///|
let m_sq_lite_cursor_driver__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursorDriver", b"query", b"(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;[Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursorDriver#query(android.database.sqlite.SQLiteDatabase.CursorFactory,%20java.lang.String[])>
pub fn[T : IsSQLiteDatabase_CursorFactory] SQLiteCursorDriver::query(
  self : SQLiteCursorDriver,
  arg0 : T,
  arg1 : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @AndroidDatabase.Cursor? {
  let value = m_sq_lite_cursor_driver__query.invoke_obj_obj_obj(
    self.0,
    arg0.as_sq_lite_database_cursor_factory().as_jobject(),
    arg1.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_sq_lite_cursor_driver__set_bind_arguments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCursorDriver", b"setBindArguments", b"([Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCursorDriver#setBindArguments(java.lang.String[])>
pub fn SQLiteCursorDriver::set_bind_arguments(
  self : SQLiteCursorDriver,
  arg0 : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  m_sq_lite_cursor_driver__set_bind_arguments.invoke_void_obj(
    self.0,
    arg0.as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteCursorDriver::cast(
  obj : T,
) -> SQLiteCursorDriver? {
  @JniRuntime.cast(obj.as_jobject())
}
