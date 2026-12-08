///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.CursorFactory>
/// java: android.database.sqlite.SQLiteDatabase$CursorFactory
pub struct SQLiteDatabase_CursorFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteDatabase_CursorFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteDatabase_CursorFactory with fn from_jobject(
  obj,
) {
  SQLiteDatabase_CursorFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteDatabase_CursorFactory with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteDatabase$CursorFactory")
}

///|
pub impl Eq for SQLiteDatabase_CursorFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteDatabase_CursorFactory with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteDatabase_CursorFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteDatabase_CursorFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteDatabase_CursorFactory with Eq::{equal, not_equal}

///|
pub extend SQLiteDatabase_CursorFactory with Hash::{hash_combine, hash}

///|
pub extend SQLiteDatabase_CursorFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteDatabase_CursorFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SQLiteDatabase_CursorFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteDatabase_CursorFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteDatabase_CursorFactory {
  fn as_sq_lite_database_cursor_factory(Self) -> SQLiteDatabase_CursorFactory
}

///|
pub impl IsSQLiteDatabase_CursorFactory for SQLiteDatabase_CursorFactory with fn as_sq_lite_database_cursor_factory(
  self,
) {
  self
}

///|
pub extend SQLiteDatabase_CursorFactory with IsSQLiteDatabase_CursorFactory::{
  as_sq_lite_database_cursor_factory,
}

///|
pub impl @JavaLang.IsObject for SQLiteDatabase_CursorFactory with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteDatabase_CursorFactory with @JavaLang.IsObject::{as_object}

///|
let m_sq_lite_database_cursor_factory__new_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase$CursorFactory", b"newCursor", b"(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/sqlite/SQLiteCursorDriver;Ljava/lang/String;Landroid/database/sqlite/SQLiteQuery;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase.CursorFactory#newCursor(android.database.sqlite.SQLiteDatabase,%20android.database.sqlite.SQLiteCursorDriver,%20java.lang.String,%20android.database.sqlite.SQLiteQuery)>
pub fn[T0 : IsSQLiteDatabase, T1 : IsSQLiteCursorDriver, T3 : IsSQLiteQuery] SQLiteDatabase_CursorFactory::new_cursor(
  self : SQLiteDatabase_CursorFactory,
  arg0 : T0,
  arg1 : T1,
  arg2 : String,
  arg3 : T3,
) -> @AndroidDatabase.Cursor? {
  let args = m_sq_lite_database_cursor_factory__new_cursor.borrow_args(4)
  let held0 = arg0.as_sq_lite_database().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_sq_lite_cursor_driver().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, arg2)
  let held3 = arg3.as_sq_lite_query().as_jobject()
  args.set_obj(3, held3)
  let value = m_sq_lite_database_cursor_factory__new_cursor.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_sq_lite_database_cursor_factory__new_cursor.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteDatabase_CursorFactory::cast(
  obj : T,
) -> SQLiteDatabase_CursorFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.database.sqlite.SQLiteDatabase$CursorFactory.newCursor`.
pub fn SQLiteDatabase_CursorFactory::implement(
  new_cursor : (SQLiteDatabase?, SQLiteCursorDriver?, String?, SQLiteQuery?) -> @AndroidDatabase.Cursor? raise?,
) -> SQLiteDatabase_CursorFactory raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/database/sqlite/SQLiteDatabase$CursorFactory"],
    (__sig, __args) => {
      if __sig ==
        "newCursor(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/sqlite/SQLiteCursorDriver;Ljava/lang/String;Landroid/database/sqlite/SQLiteQuery;)Landroid/database/Cursor;" &&
        __args.length() >= 4 {
        let __a0 : SQLiteDatabase? = match __args[0] {
          None => None
          Some(obj) => Some(SQLiteDatabase::from_jobject(obj))
        }
        let __a1 : SQLiteCursorDriver? = match __args[1] {
          None => None
          Some(obj) => Some(SQLiteCursorDriver::from_jobject(obj))
        }
        let __a2 : String? = match __args[2] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        let __a3 : SQLiteQuery? = match __args[3] {
          None => None
          Some(obj) => Some(SQLiteQuery::from_jobject(obj))
        }
        match new_cursor(__a0, __a1, __a2, __a3) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  SQLiteDatabase_CursorFactory::from_jobject(__proxy)
}
