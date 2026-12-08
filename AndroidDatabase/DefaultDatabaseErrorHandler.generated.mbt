///|
/// Docs: <https://developer.android.com/reference/android/database/DefaultDatabaseErrorHandler>
/// java: android.database.DefaultDatabaseErrorHandler
pub struct DefaultDatabaseErrorHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DefaultDatabaseErrorHandler with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DefaultDatabaseErrorHandler with fn from_jobject(
  obj,
) {
  DefaultDatabaseErrorHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for DefaultDatabaseErrorHandler with fn static_class_name() {
  Some(b"android/database/DefaultDatabaseErrorHandler")
}

///|
pub impl Eq for DefaultDatabaseErrorHandler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DefaultDatabaseErrorHandler with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DefaultDatabaseErrorHandler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DefaultDatabaseErrorHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DefaultDatabaseErrorHandler with Eq::{equal, not_equal}

///|
pub extend DefaultDatabaseErrorHandler with Hash::{hash_combine, hash}

///|
pub extend DefaultDatabaseErrorHandler with Show::{output, to_string}

///|
pub impl @debug.Debug for DefaultDatabaseErrorHandler with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DefaultDatabaseErrorHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DefaultDatabaseErrorHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsDefaultDatabaseErrorHandler {
  fn as_default_database_error_handler(Self) -> DefaultDatabaseErrorHandler
}

///|
pub impl IsDefaultDatabaseErrorHandler for DefaultDatabaseErrorHandler with fn as_default_database_error_handler(
  self,
) {
  self
}

///|
pub extend DefaultDatabaseErrorHandler with IsDefaultDatabaseErrorHandler::{
  as_default_database_error_handler,
}

///|
pub impl IsDatabaseErrorHandler for DefaultDatabaseErrorHandler with fn as_database_error_handler(
  self,
) {
  DatabaseErrorHandler::from_jobject(self.0)
}

///|
pub extend DefaultDatabaseErrorHandler with IsDatabaseErrorHandler::{
  as_database_error_handler,
}

///|
pub impl @JavaLang.IsObject for DefaultDatabaseErrorHandler with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DefaultDatabaseErrorHandler with @JavaLang.IsObject::{as_object}

///|
let m_default_database_error_handler__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DefaultDatabaseErrorHandler", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DefaultDatabaseErrorHandler#DefaultDatabaseErrorHandler()>
pub fn DefaultDatabaseErrorHandler::new() -> DefaultDatabaseErrorHandler {
  let made = m_default_database_error_handler__new.invoke_new_0()
  match made {
    Some(obj) => DefaultDatabaseErrorHandler::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DefaultDatabaseErrorHandler::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_default_database_error_handler__on_corruption : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DefaultDatabaseErrorHandler", b"onCorruption", b"(Landroid/database/sqlite/SQLiteDatabase;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DefaultDatabaseErrorHandler#onCorruption(android.database.sqlite.SQLiteDatabase)>
pub fn DefaultDatabaseErrorHandler::on_corruption(
  self : DefaultDatabaseErrorHandler,
  db_obj : @JniRuntime.JObject,
) -> Unit {
  m_default_database_error_handler__on_corruption.invoke_void_obj(
    self.0,
    db_obj.as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DefaultDatabaseErrorHandler::cast(
  obj : T,
) -> DefaultDatabaseErrorHandler? {
  @JniRuntime.cast(obj.as_jobject())
}
