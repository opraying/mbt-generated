///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseErrorHandler>
/// java: android.database.DatabaseErrorHandler
pub struct DatabaseErrorHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DatabaseErrorHandler with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DatabaseErrorHandler with fn from_jobject(
  obj,
) {
  DatabaseErrorHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for DatabaseErrorHandler with fn static_class_name() {
  Some(b"android/database/DatabaseErrorHandler")
}

///|
pub impl Eq for DatabaseErrorHandler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DatabaseErrorHandler with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DatabaseErrorHandler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DatabaseErrorHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DatabaseErrorHandler with Eq::{equal, not_equal}

///|
pub extend DatabaseErrorHandler with Hash::{hash_combine, hash}

///|
pub extend DatabaseErrorHandler with Show::{output, to_string}

///|
pub impl @debug.Debug for DatabaseErrorHandler with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DatabaseErrorHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DatabaseErrorHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsDatabaseErrorHandler {
  fn as_database_error_handler(Self) -> DatabaseErrorHandler
}

///|
pub impl IsDatabaseErrorHandler for DatabaseErrorHandler with fn as_database_error_handler(
  self,
) {
  self
}

///|
pub extend DatabaseErrorHandler with IsDatabaseErrorHandler::{
  as_database_error_handler,
}

///|
pub impl @JavaLang.IsObject for DatabaseErrorHandler with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DatabaseErrorHandler with @JavaLang.IsObject::{as_object}

///|
let m_database_error_handler__on_corruption : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/DatabaseErrorHandler", b"onCorruption", b"(Landroid/database/sqlite/SQLiteDatabase;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/DatabaseErrorHandler#onCorruption(android.database.sqlite.SQLiteDatabase)>
pub fn DatabaseErrorHandler::on_corruption(
  self : DatabaseErrorHandler,
  arg0 : @JniRuntime.JObject,
) -> Unit {
  m_database_error_handler__on_corruption.invoke_void_obj(
    self.0,
    arg0.as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DatabaseErrorHandler::cast(
  obj : T,
) -> DatabaseErrorHandler? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.database.DatabaseErrorHandler.onCorruption`.
pub fn DatabaseErrorHandler::implement(
  on_corruption : (@JniRuntime.JObject?) -> Unit raise?,
) -> DatabaseErrorHandler raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/database/DatabaseErrorHandler"],
    (__sig, __args) => {
      if __sig == "onCorruption(Landroid/database/sqlite/SQLiteDatabase;)V" &&
        __args.length() >= 1 {
        let __a0 : @JniRuntime.JObject? = match __args[0] {
          None => None
          Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
        }
        on_corruption(__a0)
        None
      } else {
        None
      }
    },
  )
  DatabaseErrorHandler::from_jobject(__proxy)
}
