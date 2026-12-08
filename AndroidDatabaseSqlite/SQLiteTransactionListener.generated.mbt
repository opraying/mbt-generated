///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteTransactionListener>
/// java: android.database.sqlite.SQLiteTransactionListener
pub struct SQLiteTransactionListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteTransactionListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteTransactionListener with fn from_jobject(
  obj,
) {
  SQLiteTransactionListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteTransactionListener with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteTransactionListener")
}

///|
pub impl Eq for SQLiteTransactionListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteTransactionListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteTransactionListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteTransactionListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteTransactionListener with Eq::{equal, not_equal}

///|
pub extend SQLiteTransactionListener with Hash::{hash_combine, hash}

///|
pub extend SQLiteTransactionListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteTransactionListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SQLiteTransactionListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteTransactionListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteTransactionListener {
  fn as_sq_lite_transaction_listener(Self) -> SQLiteTransactionListener
}

///|
pub impl IsSQLiteTransactionListener for SQLiteTransactionListener with fn as_sq_lite_transaction_listener(
  self,
) {
  self
}

///|
pub extend SQLiteTransactionListener with IsSQLiteTransactionListener::{
  as_sq_lite_transaction_listener,
}

///|
pub impl @JavaLang.IsObject for SQLiteTransactionListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteTransactionListener with @JavaLang.IsObject::{as_object}

///|
let m_sq_lite_transaction_listener__on_begin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteTransactionListener", b"onBegin", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteTransactionListener#onBegin()>
pub fn SQLiteTransactionListener::on_begin(
  self : SQLiteTransactionListener,
) -> Unit {
  m_sq_lite_transaction_listener__on_begin.invoke_void_0(self.0)
}

///|
let m_sq_lite_transaction_listener__on_commit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteTransactionListener", b"onCommit", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteTransactionListener#onCommit()>
pub fn SQLiteTransactionListener::on_commit(
  self : SQLiteTransactionListener,
) -> Unit {
  m_sq_lite_transaction_listener__on_commit.invoke_void_0(self.0)
}

///|
let m_sq_lite_transaction_listener__on_rollback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteTransactionListener", b"onRollback", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteTransactionListener#onRollback()>
pub fn SQLiteTransactionListener::on_rollback(
  self : SQLiteTransactionListener,
) -> Unit {
  m_sq_lite_transaction_listener__on_rollback.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteTransactionListener::cast(
  obj : T,
) -> SQLiteTransactionListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.database.sqlite.SQLiteTransactionListener`.
pub fn SQLiteTransactionListener::implement(
  on_begin? : () -> Unit raise?,
  on_commit? : () -> Unit raise?,
  on_rollback? : () -> Unit raise?,
) -> SQLiteTransactionListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/database/sqlite/SQLiteTransactionListener"],
    (__sig, _args) => {
      if __sig == "onBegin()V" {
        match on_begin {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onCommit()V" {
        match on_commit {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onRollback()V" {
        match on_rollback {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else {
        None
      }
    },
  )
  SQLiteTransactionListener::from_jobject(__proxy)
}
