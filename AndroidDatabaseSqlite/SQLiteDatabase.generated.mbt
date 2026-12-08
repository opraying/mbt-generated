///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase>
/// java: android.database.sqlite.SQLiteDatabase
pub struct SQLiteDatabase(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteDatabase with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteDatabase with fn from_jobject(obj) {
  SQLiteDatabase(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteDatabase with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteDatabase")
}

///|
pub impl Eq for SQLiteDatabase with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteDatabase with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteDatabase with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteDatabase with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteDatabase with Eq::{equal, not_equal}

///|
pub extend SQLiteDatabase with Hash::{hash_combine, hash}

///|
pub extend SQLiteDatabase with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteDatabase with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SQLiteDatabase",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteDatabase with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteDatabase {
  fn as_sq_lite_database(Self) -> SQLiteDatabase
}

///|
pub impl IsSQLiteDatabase for SQLiteDatabase with fn as_sq_lite_database(self) {
  self
}

///|
pub extend SQLiteDatabase with IsSQLiteDatabase::{as_sq_lite_database}

///|
pub impl IsSQLiteClosable for SQLiteDatabase with fn as_sq_lite_closable(self) {
  SQLiteClosable::from_jobject(self.0)
}

///|
pub extend SQLiteDatabase with IsSQLiteClosable::{as_sq_lite_closable}

///|
pub impl @JavaIo.IsCloseable for SQLiteDatabase with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend SQLiteDatabase with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for SQLiteDatabase with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend SQLiteDatabase with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for SQLiteDatabase with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteDatabase with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#CONFLICT_ABORT>
pub const SQLiteDatabase_CONFLICT_ABORT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#CONFLICT_FAIL>
pub const SQLiteDatabase_CONFLICT_FAIL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#CONFLICT_IGNORE>
pub const SQLiteDatabase_CONFLICT_IGNORE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#CONFLICT_NONE>
pub const SQLiteDatabase_CONFLICT_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#CONFLICT_REPLACE>
pub const SQLiteDatabase_CONFLICT_REPLACE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#CONFLICT_ROLLBACK>
pub const SQLiteDatabase_CONFLICT_ROLLBACK : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#CREATE_IF_NECESSARY>
pub const SQLiteDatabase_CREATE_IF_NECESSARY : Int32 = 268435456

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#ENABLE_WRITE_AHEAD_LOGGING>
pub const SQLiteDatabase_ENABLE_WRITE_AHEAD_LOGGING : Int32 = 536870912

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#JOURNAL_MODE_DELETE>
pub const SQLiteDatabase_JOURNAL_MODE_DELETE : String = "DELETE"

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#JOURNAL_MODE_MEMORY>
pub const SQLiteDatabase_JOURNAL_MODE_MEMORY : String = "MEMORY"

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#JOURNAL_MODE_OFF>
pub const SQLiteDatabase_JOURNAL_MODE_OFF : String = "OFF"

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#JOURNAL_MODE_PERSIST>
pub const SQLiteDatabase_JOURNAL_MODE_PERSIST : String = "PERSIST"

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#JOURNAL_MODE_TRUNCATE>
pub const SQLiteDatabase_JOURNAL_MODE_TRUNCATE : String = "TRUNCATE"

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#JOURNAL_MODE_WAL>
pub const SQLiteDatabase_JOURNAL_MODE_WAL : String = "WAL"

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#MAX_SQL_CACHE_SIZE>
pub const SQLiteDatabase_MAX_SQL_CACHE_SIZE : Int32 = 100

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#NO_LOCALIZED_COLLATORS>
pub const SQLiteDatabase_NO_LOCALIZED_COLLATORS : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#OPEN_READONLY>
pub const SQLiteDatabase_OPEN_READONLY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#OPEN_READWRITE>
pub const SQLiteDatabase_OPEN_READWRITE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#SQLITE_MAX_LIKE_PATTERN_LENGTH>
pub const SQLiteDatabase_SQLITE_MAX_LIKE_PATTERN_LENGTH : Int32 = 50000

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#SYNC_MODE_EXTRA>
pub const SQLiteDatabase_SYNC_MODE_EXTRA : String = "EXTRA"

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#SYNC_MODE_FULL>
pub const SQLiteDatabase_SYNC_MODE_FULL : String = "FULL"

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#SYNC_MODE_NORMAL>
pub const SQLiteDatabase_SYNC_MODE_NORMAL : String = "NORMAL"

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#SYNC_MODE_OFF>
pub const SQLiteDatabase_SYNC_MODE_OFF : String = "OFF"

///|
let m_sq_lite_database__attached_dbs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"getAttachedDbs", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;>;
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#getAttachedDbs()>
pub fn SQLiteDatabase::attached_dbs(
  self : SQLiteDatabase,
) -> @JavaUtil.List[@AndroidUtil.Pair[@JavaLang.JString, @JavaLang.JString]]? {
  let value = m_sq_lite_database__attached_dbs.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_sq_lite_database__begin_transaction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"beginTransaction", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#beginTransaction()>
pub fn SQLiteDatabase::begin_transaction(self : SQLiteDatabase) -> Unit {
  m_sq_lite_database__begin_transaction.invoke_void_0(self.0)
}

///|
let m_sq_lite_database__begin_transaction_non_exclusive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"beginTransactionNonExclusive", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#beginTransactionNonExclusive()>
pub fn SQLiteDatabase::begin_transaction_non_exclusive(
  self : SQLiteDatabase,
) -> Unit {
  m_sq_lite_database__begin_transaction_non_exclusive.invoke_void_0(self.0)
}

///|
let m_sq_lite_database__begin_transaction_read_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"beginTransactionReadOnly", b"()V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#beginTransactionReadOnly()>
pub fn SQLiteDatabase::begin_transaction_read_only(
  self : SQLiteDatabase,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_sq_lite_database__begin_transaction_read_only.invoke_void_0(self.0)
}

///|
pub fn SQLiteDatabase::begin_transaction_read_only_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_database__begin_transaction_with_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"beginTransactionWithListener", b"(Landroid/database/sqlite/SQLiteTransactionListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#beginTransactionWithListener(android.database.sqlite.SQLiteTransactionListener)>
pub fn[T : IsSQLiteTransactionListener] SQLiteDatabase::begin_transaction_with_listener(
  self : SQLiteDatabase,
  transaction_listener : T?,
) -> Unit {
  let held0 = match transaction_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sq_lite_transaction_listener().as_jobject()
  }
  m_sq_lite_database__begin_transaction_with_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_sq_lite_database__begin_transaction_with_listener_non_exclusive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"beginTransactionWithListenerNonExclusive",
  b"(Landroid/database/sqlite/SQLiteTransactionListener;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#beginTransactionWithListenerNonExclusive(android.database.sqlite.SQLiteTransactionListener)>
pub fn[T : IsSQLiteTransactionListener] SQLiteDatabase::begin_transaction_with_listener_non_exclusive(
  self : SQLiteDatabase,
  transaction_listener : T?,
) -> Unit {
  let held0 = match transaction_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sq_lite_transaction_listener().as_jobject()
  }
  m_sq_lite_database__begin_transaction_with_listener_non_exclusive.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_sq_lite_database__begin_transaction_with_listener_read_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"beginTransactionWithListenerReadOnly",
  b"(Landroid/database/sqlite/SQLiteTransactionListener;)V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#beginTransactionWithListenerReadOnly(android.database.sqlite.SQLiteTransactionListener)>
pub fn[T : IsSQLiteTransactionListener] SQLiteDatabase::begin_transaction_with_listener_read_only(
  self : SQLiteDatabase,
  transaction_listener : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match transaction_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sq_lite_transaction_listener().as_jobject()
  }
  m_sq_lite_database__begin_transaction_with_listener_read_only.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn SQLiteDatabase::begin_transaction_with_listener_read_only_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_database__compile_statement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"compileStatement", b"(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#compileStatement(java.lang.String)>
pub fn SQLiteDatabase::compile_statement(
  self : SQLiteDatabase,
  sql : String,
) -> SQLiteStatement? {
  let args = m_sq_lite_database__compile_statement.borrow_args(1)
  args.set_string(0, sql)
  let value = m_sq_lite_database__compile_statement.invoke_obj(self.0, args)
  args.drop_locals()
  m_sq_lite_database__compile_statement.release_args()
  match value {
    None => None
    Some(obj) => Some(SQLiteStatement::from_jobject(obj))
  }
}

///|
let m_sq_lite_database__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"create", b"(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#create(android.database.sqlite.SQLiteDatabase.CursorFactory)>
pub fn[T : IsSQLiteDatabase_CursorFactory] SQLiteDatabase::create(
  factory : T?,
) -> SQLiteDatabase {
  let held0 = match factory {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sq_lite_database_cursor_factory().as_jobject()
  }
  let value = m_sq_lite_database__create.invoke_static_obj_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SQLiteDatabase::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SQLiteDatabase::from_jobject(obj)
  }
}

///|
let m_sq_lite_database__create_in_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"createInMemory", b"(Landroid/database/sqlite/SQLiteDatabase$OpenParams;)Landroid/database/sqlite/SQLiteDatabase;",
  true,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#createInMemory(android.database.sqlite.SQLiteDatabase.OpenParams)>
pub fn[T : IsSQLiteDatabase_OpenParams] SQLiteDatabase::create_in_memory(
  open_params : T,
) -> SQLiteDatabase raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_sq_lite_database__create_in_memory.invoke_static_obj_obj(
    open_params.as_sq_lite_database_open_params().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SQLiteDatabase::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SQLiteDatabase::from_jobject(obj)
  }
}

///|
pub fn SQLiteDatabase::create_in_memory_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database__create_raw_statement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"createRawStatement", b"(Ljava/lang/String;)Landroid/database/sqlite/SQLiteRawStatement;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#createRawStatement(java.lang.String)>
pub fn SQLiteDatabase::create_raw_statement(
  self : SQLiteDatabase,
  sql : String,
) -> SQLiteRawStatement raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_sq_lite_database__create_raw_statement.borrow_args(1)
  args.set_string(0, sql)
  let value = m_sq_lite_database__create_raw_statement.invoke_obj(self.0, args)
  args.drop_locals()
  m_sq_lite_database__create_raw_statement.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SQLiteRawStatement::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SQLiteRawStatement::from_jobject(obj)
  }
}

///|
pub fn SQLiteDatabase::create_raw_statement_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_database__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"delete", b"(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#delete(java.lang.String,%20java.lang.String,%20java.lang.String[])>
pub fn SQLiteDatabase::delete(
  self : SQLiteDatabase,
  table : String,
  where_clause : String?,
  where_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Int32 {
  let args = m_sq_lite_database__delete.borrow_args(3)
  args.set_string(0, table)
  args.set_string_opt(1, where_clause)
  let held2 = match where_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_sq_lite_database__delete.invoke_i32(self.0, args)
  args.drop_locals()
  m_sq_lite_database__delete.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_sq_lite_database__delete_database : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"deleteDatabase", b"(Ljava/io/File;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#deleteDatabase(java.io.File)>
pub fn[T : @JavaIo.IsFile] SQLiteDatabase::delete_database(file : T) -> Bool {
  let value = m_sq_lite_database__delete_database.invoke_static_bool_obj(
    file.as_file().as_jobject(),
  )
  value
}

///|
let m_sq_lite_database__disable_write_ahead_logging : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"disableWriteAheadLogging", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#disableWriteAheadLogging()>
pub fn SQLiteDatabase::disable_write_ahead_logging(
  self : SQLiteDatabase,
) -> Unit {
  m_sq_lite_database__disable_write_ahead_logging.invoke_void_0(self.0)
}

///|
let m_sq_lite_database__enable_write_ahead_logging : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"enableWriteAheadLogging", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#enableWriteAheadLogging()>
pub fn SQLiteDatabase::enable_write_ahead_logging(
  self : SQLiteDatabase,
) -> Bool {
  let value = m_sq_lite_database__enable_write_ahead_logging.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_sq_lite_database__end_transaction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"endTransaction", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#endTransaction()>
pub fn SQLiteDatabase::end_transaction(self : SQLiteDatabase) -> Unit {
  m_sq_lite_database__end_transaction.invoke_void_0(self.0)
}

///|
let m_sq_lite_database__exec_per_connection_sql : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"execPerConnectionSQL", b"(Ljava/lang/String;[Ljava/lang/Object;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#execPerConnectionSQL(java.lang.String,%20java.lang.Object[])>
pub fn SQLiteDatabase::exec_per_connection_sql(
  self : SQLiteDatabase,
  sql : String,
  bind_args : @JniRuntime.JObjectArray[@JavaLang.Object]?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_sq_lite_database__exec_per_connection_sql.borrow_args(2)
  args.set_string(0, sql)
  let held1 = match bind_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  m_sq_lite_database__exec_per_connection_sql.invoke_void(self.0, args)
  args.drop_locals()
  m_sq_lite_database__exec_per_connection_sql.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn SQLiteDatabase::exec_per_connection_sql_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sq_lite_database__exec_sql : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"execSQL", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#execSQL(java.lang.String)>
pub fn SQLiteDatabase::exec_sql(self : SQLiteDatabase, sql : String) -> Unit {
  let args = m_sq_lite_database__exec_sql.borrow_args(1)
  args.set_string(0, sql)
  m_sq_lite_database__exec_sql.invoke_void(self.0, args)
  args.drop_locals()
  m_sq_lite_database__exec_sql.release_args()
}

///|
let m_sq_lite_database__exec_sql_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"execSQL", b"(Ljava/lang/String;[Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#execSQL(java.lang.String,%20java.lang.Object[])>
pub fn SQLiteDatabase::exec_sql_array_object(
  self : SQLiteDatabase,
  sql : String,
  bind_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Unit {
  let args = m_sq_lite_database__exec_sql_array_object.borrow_args(2)
  args.set_string(0, sql)
  let held1 = bind_args.as_jobject()
  args.set_obj(1, held1)
  m_sq_lite_database__exec_sql_array_object.invoke_void(self.0, args)
  args.drop_locals()
  m_sq_lite_database__exec_sql_array_object.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_sq_lite_database__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#finalize()>
pub fn SQLiteDatabase::finalize(
  self : SQLiteDatabase,
) -> Unit raise @JniRuntime.JniError {
  m_sq_lite_database__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_sq_lite_database__find_edit_table : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"findEditTable", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#findEditTable(java.lang.String)>
pub fn SQLiteDatabase::find_edit_table(tables : String) -> String? {
  let args = m_sq_lite_database__find_edit_table.borrow_args(1)
  args.set_string(0, tables)
  let value = m_sq_lite_database__find_edit_table.invoke_static_string(args)
  args.drop_locals()
  m_sq_lite_database__find_edit_table.release_args()
  value
}

///|
let m_sq_lite_database__in_transaction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"inTransaction", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#inTransaction()>
pub fn SQLiteDatabase::in_transaction(self : SQLiteDatabase) -> Bool {
  let value = m_sq_lite_database__in_transaction.invoke_bool_0(self.0)
  value
}

///|
let m_sq_lite_database__insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"insert", b"(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#insert(java.lang.String,%20java.lang.String,%20android.content.ContentValues)>
pub fn[T : @AndroidContent.IsContentValues] SQLiteDatabase::insert(
  self : SQLiteDatabase,
  table : String,
  null_column_hack : String?,
  values : T?,
) -> Int64 {
  let args = m_sq_lite_database__insert.borrow_args(3)
  args.set_string(0, table)
  args.set_string_opt(1, null_column_hack)
  let held2 = match values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_sq_lite_database__insert.invoke_i64(self.0, args)
  args.drop_locals()
  m_sq_lite_database__insert.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_sq_lite_database__insert_or_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"insertOrThrow", b"(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#insertOrThrow(java.lang.String,%20java.lang.String,%20android.content.ContentValues)>
pub fn[T : @AndroidContent.IsContentValues] SQLiteDatabase::insert_or_throw(
  self : SQLiteDatabase,
  table : String,
  null_column_hack : String?,
  values : T?,
) -> Int64 {
  let args = m_sq_lite_database__insert_or_throw.borrow_args(3)
  args.set_string(0, table)
  args.set_string_opt(1, null_column_hack)
  let held2 = match values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_sq_lite_database__insert_or_throw.invoke_i64(self.0, args)
  args.drop_locals()
  m_sq_lite_database__insert_or_throw.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_sq_lite_database__insert_with_on_conflict : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"insertWithOnConflict", b"(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#insertWithOnConflict(java.lang.String,%20java.lang.String,%20android.content.ContentValues,%20int)>
pub fn[T : @AndroidContent.IsContentValues] SQLiteDatabase::insert_with_on_conflict(
  self : SQLiteDatabase,
  table : String,
  null_column_hack : String?,
  initial_values : T?,
  conflict_algorithm : Int32,
) -> Int64 {
  let args = m_sq_lite_database__insert_with_on_conflict.borrow_args(4)
  args.set_string(0, table)
  args.set_string_opt(1, null_column_hack)
  let held2 = match initial_values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, conflict_algorithm)
  let value = m_sq_lite_database__insert_with_on_conflict.invoke_i64(
    self.0,
    args,
  )
  args.drop_locals()
  m_sq_lite_database__insert_with_on_conflict.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_sq_lite_database__is_database_integrity_ok : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"isDatabaseIntegrityOk", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#isDatabaseIntegrityOk()>
pub fn SQLiteDatabase::is_database_integrity_ok(self : SQLiteDatabase) -> Bool {
  let value = m_sq_lite_database__is_database_integrity_ok.invoke_bool_0(self.0)
  value
}

///|
let m_sq_lite_database__is_db_locked_by_current_thread : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"isDbLockedByCurrentThread", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#isDbLockedByCurrentThread()>
pub fn SQLiteDatabase::is_db_locked_by_current_thread(
  self : SQLiteDatabase,
) -> Bool {
  let value = m_sq_lite_database__is_db_locked_by_current_thread.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_sq_lite_database__is_db_locked_by_other_threads : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"isDbLockedByOtherThreads", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#isDbLockedByOtherThreads()>
pub fn SQLiteDatabase::is_db_locked_by_other_threads(
  self : SQLiteDatabase,
) -> Bool {
  let value = m_sq_lite_database__is_db_locked_by_other_threads.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_sq_lite_database__is_open : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"isOpen", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#isOpen()>
pub fn SQLiteDatabase::is_open(self : SQLiteDatabase) -> Bool {
  let value = m_sq_lite_database__is_open.invoke_bool_0(self.0)
  value
}

///|
let m_sq_lite_database__is_read_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"isReadOnly", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#isReadOnly()>
pub fn SQLiteDatabase::is_read_only(self : SQLiteDatabase) -> Bool {
  let value = m_sq_lite_database__is_read_only.invoke_bool_0(self.0)
  value
}

///|
let m_sq_lite_database__is_write_ahead_logging_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"isWriteAheadLoggingEnabled", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#isWriteAheadLoggingEnabled()>
pub fn SQLiteDatabase::is_write_ahead_logging_enabled(
  self : SQLiteDatabase,
) -> Bool {
  let value = m_sq_lite_database__is_write_ahead_logging_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_sq_lite_database__last_changed_row_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"getLastChangedRowCount", b"()J", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#getLastChangedRowCount()>
pub fn SQLiteDatabase::last_changed_row_count(
  self : SQLiteDatabase,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sq_lite_database__last_changed_row_count.invoke_i64_0(self.0)
  value
}

///|
pub fn SQLiteDatabase::last_changed_row_count_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_database__last_insert_row_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"getLastInsertRowId", b"()J", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#getLastInsertRowId()>
pub fn SQLiteDatabase::last_insert_row_id(
  self : SQLiteDatabase,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sq_lite_database__last_insert_row_id.invoke_i64_0(self.0)
  value
}

///|
pub fn SQLiteDatabase::last_insert_row_id_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_database__mark_table_syncable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"markTableSyncable", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#markTableSyncable(java.lang.String,%20java.lang.String)>
pub fn SQLiteDatabase::mark_table_syncable(
  self : SQLiteDatabase,
  table : String,
  deleted_table : String,
) -> Unit {
  let args = m_sq_lite_database__mark_table_syncable.borrow_args(2)
  args.set_string(0, table)
  args.set_string(1, deleted_table)
  m_sq_lite_database__mark_table_syncable.invoke_void(self.0, args)
  args.drop_locals()
  m_sq_lite_database__mark_table_syncable.release_args()
}

///|
let m_sq_lite_database__mark_table_syncable_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"markTableSyncable", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#markTableSyncable(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn SQLiteDatabase::mark_table_syncable_string(
  self : SQLiteDatabase,
  table : String,
  foreign_key : String,
  update_table : String,
) -> Unit {
  let args = m_sq_lite_database__mark_table_syncable_string.borrow_args(3)
  args.set_string(0, table)
  args.set_string(1, foreign_key)
  args.set_string(2, update_table)
  m_sq_lite_database__mark_table_syncable_string.invoke_void(self.0, args)
  args.drop_locals()
  m_sq_lite_database__mark_table_syncable_string.release_args()
}

///|
let m_sq_lite_database__maximum_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"getMaximumSize", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#getMaximumSize()>
pub fn SQLiteDatabase::maximum_size(self : SQLiteDatabase) -> Int64 {
  let value = m_sq_lite_database__maximum_size.invoke_i64_0(self.0)
  value
}

///|
let m_sq_lite_database__need_upgrade : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"needUpgrade", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#needUpgrade(int)>
pub fn SQLiteDatabase::need_upgrade(
  self : SQLiteDatabase,
  new_version : Int32,
) -> Bool {
  let value = m_sq_lite_database__need_upgrade.invoke_bool_i32(
    self.0,
    new_version,
  )
  value
}

///|
let m_sq_lite_database__on_all_references_released : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"onAllReferencesReleased", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#onAllReferencesReleased()>
pub fn SQLiteDatabase::on_all_references_released(
  self : SQLiteDatabase,
) -> Unit {
  m_sq_lite_database__on_all_references_released.invoke_void_0(self.0)
}

///|
let m_sq_lite_database__open_database : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"openDatabase", b"(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#openDatabase(java.lang.String,%20android.database.sqlite.SQLiteDatabase.CursorFactory,%20int)>
pub fn[T : IsSQLiteDatabase_CursorFactory] SQLiteDatabase::open_database(
  path : String,
  factory : T?,
  flags : Int32,
) -> SQLiteDatabase? {
  let args = m_sq_lite_database__open_database.borrow_args(3)
  args.set_string(0, path)
  let held1 = match factory {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sq_lite_database_cursor_factory().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let value = m_sq_lite_database__open_database.invoke_static_obj(args)
  args.drop_locals()
  m_sq_lite_database__open_database.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(SQLiteDatabase::from_jobject(obj))
  }
}

///|
let m_sq_lite_database__open_database_database_error_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"openDatabase", b"(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILandroid/database/DatabaseErrorHandler;)Landroid/database/sqlite/SQLiteDatabase;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#openDatabase(java.lang.String,%20android.database.sqlite.SQLiteDatabase.CursorFactory,%20int,%20android.database.DatabaseErrorHandler)>
pub fn[
  T1 : IsSQLiteDatabase_CursorFactory,
  T3 : @AndroidDatabase.IsDatabaseErrorHandler,
] SQLiteDatabase::open_database_database_error_handler(
  path : String,
  factory : T1?,
  flags : Int32,
  error_handler : T3?,
) -> SQLiteDatabase? {
  let args = m_sq_lite_database__open_database_database_error_handler.borrow_args(
    4,
  )
  args.set_string(0, path)
  let held1 = match factory {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sq_lite_database_cursor_factory().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let held3 = match error_handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_database_error_handler().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_sq_lite_database__open_database_database_error_handler.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_sq_lite_database__open_database_database_error_handler.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(SQLiteDatabase::from_jobject(obj))
  }
}

///|
let m_sq_lite_database__open_database_file_open_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"openDatabase", b"(Ljava/io/File;Landroid/database/sqlite/SQLiteDatabase$OpenParams;)Landroid/database/sqlite/SQLiteDatabase;",
  true,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#openDatabase(java.io.File,%20android.database.sqlite.SQLiteDatabase.OpenParams)>
pub fn[T0 : @JavaIo.IsFile, T1 : IsSQLiteDatabase_OpenParams] SQLiteDatabase::open_database_file_open_params(
  path : T0,
  open_params : T1,
) -> SQLiteDatabase? raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let args = m_sq_lite_database__open_database_file_open_params.borrow_args(2)
  let held0 = path.as_file().as_jobject()
  args.set_obj(0, held0)
  let held1 = open_params.as_sq_lite_database_open_params().as_jobject()
  args.set_obj(1, held1)
  let value = m_sq_lite_database__open_database_file_open_params.invoke_static_obj(
    args,
  )
  m_sq_lite_database__open_database_file_open_params.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(SQLiteDatabase::from_jobject(obj))
  }
}

///|
pub fn SQLiteDatabase::open_database_file_open_params_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_sq_lite_database__open_or_create_database : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"openOrCreateDatabase", b"(Ljava/io/File;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#openOrCreateDatabase(java.io.File,%20android.database.sqlite.SQLiteDatabase.CursorFactory)>
pub fn[T0 : @JavaIo.IsFile, T1 : IsSQLiteDatabase_CursorFactory] SQLiteDatabase::open_or_create_database(
  file : T0,
  factory : T1?,
) -> SQLiteDatabase? {
  let args = m_sq_lite_database__open_or_create_database.borrow_args(2)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  let held1 = match factory {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sq_lite_database_cursor_factory().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_sq_lite_database__open_or_create_database.invoke_static_obj(
    args,
  )
  m_sq_lite_database__open_or_create_database.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(SQLiteDatabase::from_jobject(obj))
  }
}

///|
let m_sq_lite_database__open_or_create_database_string_cursor_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"openOrCreateDatabase", b"(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#openOrCreateDatabase(java.lang.String,%20android.database.sqlite.SQLiteDatabase.CursorFactory)>
pub fn[T : IsSQLiteDatabase_CursorFactory] SQLiteDatabase::open_or_create_database_string_cursor_factory(
  path : String,
  factory : T?,
) -> SQLiteDatabase? {
  let args = m_sq_lite_database__open_or_create_database_string_cursor_factory.borrow_args(
    2,
  )
  args.set_string(0, path)
  let held1 = match factory {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sq_lite_database_cursor_factory().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_sq_lite_database__open_or_create_database_string_cursor_factory.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_sq_lite_database__open_or_create_database_string_cursor_factory.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(SQLiteDatabase::from_jobject(obj))
  }
}

///|
let m_sq_lite_database__open_or_create_database_string_cursor_factory_database_error_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"openOrCreateDatabase", b"(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;Landroid/database/DatabaseErrorHandler;)Landroid/database/sqlite/SQLiteDatabase;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#openOrCreateDatabase(java.lang.String,%20android.database.sqlite.SQLiteDatabase.CursorFactory,%20android.database.DatabaseErrorHandler)>
pub fn[
  T1 : IsSQLiteDatabase_CursorFactory,
  T2 : @AndroidDatabase.IsDatabaseErrorHandler,
] SQLiteDatabase::open_or_create_database_string_cursor_factory_database_error_handler(
  path : String,
  factory : T1?,
  error_handler : T2?,
) -> SQLiteDatabase? {
  let args = m_sq_lite_database__open_or_create_database_string_cursor_factory_database_error_handler.borrow_args(
    3,
  )
  args.set_string(0, path)
  let held1 = match factory {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sq_lite_database_cursor_factory().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match error_handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_database_error_handler().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_sq_lite_database__open_or_create_database_string_cursor_factory_database_error_handler.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_sq_lite_database__open_or_create_database_string_cursor_factory_database_error_handler.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(SQLiteDatabase::from_jobject(obj))
  }
}

///|
let m_sq_lite_database__page_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"getPageSize", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#getPageSize()>
pub fn SQLiteDatabase::page_size(self : SQLiteDatabase) -> Int64 {
  let value = m_sq_lite_database__page_size.invoke_i64_0(self.0)
  value
}

///|
let m_sq_lite_database__path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"getPath", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#getPath()>
pub fn SQLiteDatabase::path(self : SQLiteDatabase) -> String? {
  let value = m_sq_lite_database__path.invoke_string_0(self.0)
  value
}

///|
let m_sq_lite_database__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"query", b"(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#query(java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn SQLiteDatabase::query(
  self : SQLiteDatabase,
  table : String,
  columns : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  group_by : String?,
  having : String?,
  order_by : String?,
) -> @AndroidDatabase.Cursor {
  let args = m_sq_lite_database__query.borrow_args(7)
  args.set_string(0, table)
  let held1 = match columns {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string_opt(2, selection)
  let held3 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  args.set_string_opt(4, group_by)
  args.set_string_opt(5, having)
  args.set_string_opt(6, order_by)
  let value = m_sq_lite_database__query.invoke_obj(self.0, args)
  args.drop_locals()
  m_sq_lite_database__query.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidDatabase.Cursor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidDatabase.Cursor::from_jobject(obj)
  }
}

///|
let m_sq_lite_database__query_bool_string_array_string_string_array_string_string_string_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"query", b"(ZLjava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#query(boolean,%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn SQLiteDatabase::query_bool_string_array_string_string_array_string_string_string_string_string(
  self : SQLiteDatabase,
  distinct : Bool,
  table : String,
  columns : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  group_by : String?,
  having : String?,
  order_by : String?,
  limit : String?,
) -> @AndroidDatabase.Cursor {
  let args = m_sq_lite_database__query_bool_string_array_string_string_array_string_string_string_string_string.borrow_args(
    9,
  )
  args.set_bool(0, distinct)
  args.set_string(1, table)
  let held2 = match columns {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  args.set_string_opt(3, selection)
  let held4 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  args.set_string_opt(5, group_by)
  args.set_string_opt(6, having)
  args.set_string_opt(7, order_by)
  args.set_string_opt(8, limit)
  let value = m_sq_lite_database__query_bool_string_array_string_string_array_string_string_string_string_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_sq_lite_database__query_bool_string_array_string_string_array_string_string_string_string_string.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidDatabase.Cursor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidDatabase.Cursor::from_jobject(obj)
  }
}

///|
let m_sq_lite_database__query_bool_string_array_string_string_array_string_string_string_string_string_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"query", b"(ZLjava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#query(boolean,%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T : @AndroidOs.IsCancellationSignal] SQLiteDatabase::query_bool_string_array_string_string_array_string_string_string_string_string_cancellation_signal(
  self : SQLiteDatabase,
  distinct : Bool,
  table : String,
  columns : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  group_by : String?,
  having : String?,
  order_by : String?,
  limit : String?,
  cancellation_signal : T?,
) -> @AndroidDatabase.Cursor {
  let args = m_sq_lite_database__query_bool_string_array_string_string_array_string_string_string_string_string_cancellation_signal.borrow_args(
    10,
  )
  args.set_bool(0, distinct)
  args.set_string(1, table)
  let held2 = match columns {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  args.set_string_opt(3, selection)
  let held4 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  args.set_string_opt(5, group_by)
  args.set_string_opt(6, having)
  args.set_string_opt(7, order_by)
  args.set_string_opt(8, limit)
  let held9 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(9, held9)
  let value = m_sq_lite_database__query_bool_string_array_string_string_array_string_string_string_string_string_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_sq_lite_database__query_bool_string_array_string_string_array_string_string_string_string_string_cancellation_signal.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held9)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidDatabase.Cursor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidDatabase.Cursor::from_jobject(obj)
  }
}

///|
let m_sq_lite_database__query_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"query", b"(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#query(java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn SQLiteDatabase::query_string(
  self : SQLiteDatabase,
  table : String,
  columns : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  group_by : String?,
  having : String?,
  order_by : String?,
  limit : String?,
) -> @AndroidDatabase.Cursor {
  let args = m_sq_lite_database__query_string.borrow_args(8)
  args.set_string(0, table)
  let held1 = match columns {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string_opt(2, selection)
  let held3 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  args.set_string_opt(4, group_by)
  args.set_string_opt(5, having)
  args.set_string_opt(6, order_by)
  args.set_string_opt(7, limit)
  let value = m_sq_lite_database__query_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_sq_lite_database__query_string.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidDatabase.Cursor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidDatabase.Cursor::from_jobject(obj)
  }
}

///|
let m_sq_lite_database__query_with_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"queryWithFactory", b"(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ZLjava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#queryWithFactory(android.database.sqlite.SQLiteDatabase.CursorFactory,%20boolean,%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn[T : IsSQLiteDatabase_CursorFactory] SQLiteDatabase::query_with_factory(
  self : SQLiteDatabase,
  cursor_factory : T?,
  distinct : Bool,
  table : String,
  columns : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  group_by : String?,
  having : String?,
  order_by : String?,
  limit : String?,
) -> @AndroidDatabase.Cursor {
  let args = m_sq_lite_database__query_with_factory.borrow_args(10)
  let held0 = match cursor_factory {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sq_lite_database_cursor_factory().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_bool(1, distinct)
  args.set_string(2, table)
  let held3 = match columns {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  args.set_string_opt(4, selection)
  let held5 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(5, held5)
  args.set_string_opt(6, group_by)
  args.set_string_opt(7, having)
  args.set_string_opt(8, order_by)
  args.set_string_opt(9, limit)
  let value = m_sq_lite_database__query_with_factory.invoke_obj(self.0, args)
  args.drop_locals()
  m_sq_lite_database__query_with_factory.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidDatabase.Cursor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidDatabase.Cursor::from_jobject(obj)
  }
}

///|
let m_sq_lite_database__query_with_factory_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"queryWithFactory", b"(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ZLjava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#queryWithFactory(android.database.sqlite.SQLiteDatabase.CursorFactory,%20boolean,%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[
  T0 : IsSQLiteDatabase_CursorFactory,
  T10 : @AndroidOs.IsCancellationSignal,
] SQLiteDatabase::query_with_factory_cancellation_signal(
  self : SQLiteDatabase,
  cursor_factory : T0?,
  distinct : Bool,
  table : String,
  columns : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  selection : String?,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  group_by : String?,
  having : String?,
  order_by : String?,
  limit : String?,
  cancellation_signal : T10?,
) -> @AndroidDatabase.Cursor {
  let args = m_sq_lite_database__query_with_factory_cancellation_signal.borrow_args(
    11,
  )
  let held0 = match cursor_factory {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sq_lite_database_cursor_factory().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_bool(1, distinct)
  args.set_string(2, table)
  let held3 = match columns {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  args.set_string_opt(4, selection)
  let held5 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(5, held5)
  args.set_string_opt(6, group_by)
  args.set_string_opt(7, having)
  args.set_string_opt(8, order_by)
  args.set_string_opt(9, limit)
  let held10 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(10, held10)
  let value = m_sq_lite_database__query_with_factory_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_sq_lite_database__query_with_factory_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held10)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidDatabase.Cursor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidDatabase.Cursor::from_jobject(obj)
  }
}

///|
let m_sq_lite_database__raw_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"rawQuery", b"(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#rawQuery(java.lang.String,%20java.lang.String[])>
pub fn SQLiteDatabase::raw_query(
  self : SQLiteDatabase,
  sql : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> @AndroidDatabase.Cursor {
  let args = m_sq_lite_database__raw_query.borrow_args(2)
  args.set_string(0, sql)
  let held1 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_sq_lite_database__raw_query.invoke_obj(self.0, args)
  args.drop_locals()
  m_sq_lite_database__raw_query.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidDatabase.Cursor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidDatabase.Cursor::from_jobject(obj)
  }
}

///|
let m_sq_lite_database__raw_query_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"rawQuery", b"(Ljava/lang/String;[Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#rawQuery(java.lang.String,%20java.lang.String[],%20android.os.CancellationSignal)>
pub fn[T : @AndroidOs.IsCancellationSignal] SQLiteDatabase::raw_query_cancellation_signal(
  self : SQLiteDatabase,
  sql : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  cancellation_signal : T?,
) -> @AndroidDatabase.Cursor {
  let args = m_sq_lite_database__raw_query_cancellation_signal.borrow_args(3)
  args.set_string(0, sql)
  let held1 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_sq_lite_database__raw_query_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_sq_lite_database__raw_query_cancellation_signal.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidDatabase.Cursor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidDatabase.Cursor::from_jobject(obj)
  }
}

///|
let m_sq_lite_database__raw_query_with_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"rawQueryWithFactory", b"(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#rawQueryWithFactory(android.database.sqlite.SQLiteDatabase.CursorFactory,%20java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn[T : IsSQLiteDatabase_CursorFactory] SQLiteDatabase::raw_query_with_factory(
  self : SQLiteDatabase,
  cursor_factory : T?,
  sql : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  edit_table : String,
) -> @AndroidDatabase.Cursor {
  let args = m_sq_lite_database__raw_query_with_factory.borrow_args(4)
  let held0 = match cursor_factory {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sq_lite_database_cursor_factory().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, sql)
  let held2 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  args.set_string(3, edit_table)
  let value = m_sq_lite_database__raw_query_with_factory.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_sq_lite_database__raw_query_with_factory.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidDatabase.Cursor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidDatabase.Cursor::from_jobject(obj)
  }
}

///|
let m_sq_lite_database__raw_query_with_factory_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"rawQueryWithFactory", b"(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#rawQueryWithFactory(android.database.sqlite.SQLiteDatabase.CursorFactory,%20java.lang.String,%20java.lang.String[],%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[
  T0 : IsSQLiteDatabase_CursorFactory,
  T4 : @AndroidOs.IsCancellationSignal,
] SQLiteDatabase::raw_query_with_factory_cancellation_signal(
  self : SQLiteDatabase,
  cursor_factory : T0?,
  sql : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  edit_table : String,
  cancellation_signal : T4?,
) -> @AndroidDatabase.Cursor {
  let args = m_sq_lite_database__raw_query_with_factory_cancellation_signal.borrow_args(
    5,
  )
  let held0 = match cursor_factory {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_sq_lite_database_cursor_factory().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, sql)
  let held2 = match selection_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  args.set_string(3, edit_table)
  let held4 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_sq_lite_database__raw_query_with_factory_cancellation_signal.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_sq_lite_database__raw_query_with_factory_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidDatabase.Cursor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidDatabase.Cursor::from_jobject(obj)
  }
}

///|
let m_sq_lite_database__release_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"releaseMemory", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#releaseMemory()>
pub fn SQLiteDatabase::release_memory() -> Int32 {
  let value = m_sq_lite_database__release_memory.invoke_static_i32_0()
  value
}

///|
let m_sq_lite_database__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"replace", b"(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#replace(java.lang.String,%20java.lang.String,%20android.content.ContentValues)>
pub fn[T : @AndroidContent.IsContentValues] SQLiteDatabase::replace(
  self : SQLiteDatabase,
  table : String,
  null_column_hack : String?,
  initial_values : T?,
) -> Int64 {
  let args = m_sq_lite_database__replace.borrow_args(3)
  args.set_string(0, table)
  args.set_string_opt(1, null_column_hack)
  let held2 = match initial_values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_sq_lite_database__replace.invoke_i64(self.0, args)
  args.drop_locals()
  m_sq_lite_database__replace.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_sq_lite_database__replace_or_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"replaceOrThrow", b"(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#replaceOrThrow(java.lang.String,%20java.lang.String,%20android.content.ContentValues)>
pub fn[T : @AndroidContent.IsContentValues] SQLiteDatabase::replace_or_throw(
  self : SQLiteDatabase,
  table : String,
  null_column_hack : String?,
  initial_values : T?,
) -> Int64 {
  let args = m_sq_lite_database__replace_or_throw.borrow_args(3)
  args.set_string(0, table)
  args.set_string_opt(1, null_column_hack)
  let held2 = match initial_values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_sq_lite_database__replace_or_throw.invoke_i64(self.0, args)
  args.drop_locals()
  m_sq_lite_database__replace_or_throw.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_sq_lite_database__set_custom_aggregate_function : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"setCustomAggregateFunction", b"(Ljava/lang/String;Ljava/util/function/BinaryOperator;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/util/function/BinaryOperator<Ljava/lang/String;>;)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#setCustomAggregateFunction(java.lang.String,%20java.util.function.BinaryOperator)>
pub fn[T : @JavaUtilFunction.IsBinaryOperator] SQLiteDatabase::set_custom_aggregate_function(
  self : SQLiteDatabase,
  function_name : String,
  aggregate_function : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_sq_lite_database__set_custom_aggregate_function.borrow_args(2)
  args.set_string(0, function_name)
  let held1 = aggregate_function.as_binary_operator().as_jobject()
  args.set_obj(1, held1)
  m_sq_lite_database__set_custom_aggregate_function.invoke_void(self.0, args)
  args.drop_locals()
  m_sq_lite_database__set_custom_aggregate_function.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn SQLiteDatabase::set_custom_aggregate_function_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sq_lite_database__set_custom_scalar_function : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"setCustomScalarFunction", b"(Ljava/lang/String;Ljava/util/function/UnaryOperator;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/util/function/UnaryOperator<Ljava/lang/String;>;)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#setCustomScalarFunction(java.lang.String,%20java.util.function.UnaryOperator)>
pub fn[T : @JavaUtilFunction.IsUnaryOperator] SQLiteDatabase::set_custom_scalar_function(
  self : SQLiteDatabase,
  function_name : String,
  scalar_function : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_sq_lite_database__set_custom_scalar_function.borrow_args(2)
  args.set_string(0, function_name)
  let held1 = scalar_function.as_unary_operator().as_jobject()
  args.set_obj(1, held1)
  m_sq_lite_database__set_custom_scalar_function.invoke_void(self.0, args)
  args.drop_locals()
  m_sq_lite_database__set_custom_scalar_function.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn SQLiteDatabase::set_custom_scalar_function_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sq_lite_database__set_foreign_key_constraints_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"setForeignKeyConstraintsEnabled",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#setForeignKeyConstraintsEnabled(boolean)>
pub fn SQLiteDatabase::set_foreign_key_constraints_enabled(
  self : SQLiteDatabase,
  enable : Bool,
) -> Unit {
  m_sq_lite_database__set_foreign_key_constraints_enabled.invoke_void_bool(
    self.0,
    enable,
  )
}

///|
let m_sq_lite_database__set_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"setLocale", b"(Ljava/util/Locale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#setLocale(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] SQLiteDatabase::set_locale(
  self : SQLiteDatabase,
  locale : T,
) -> Unit {
  m_sq_lite_database__set_locale.invoke_void_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
}

///|
let m_sq_lite_database__set_locking_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"setLockingEnabled", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#setLockingEnabled(boolean)>
pub fn SQLiteDatabase::set_locking_enabled(
  self : SQLiteDatabase,
  locking_enabled : Bool,
) -> Unit {
  m_sq_lite_database__set_locking_enabled.invoke_void_bool(
    self.0,
    locking_enabled,
  )
}

///|
let m_sq_lite_database__set_max_sql_cache_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"setMaxSqlCacheSize", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#setMaxSqlCacheSize(int)>
pub fn SQLiteDatabase::set_max_sql_cache_size(
  self : SQLiteDatabase,
  cache_size : Int32,
) -> Unit {
  m_sq_lite_database__set_max_sql_cache_size.invoke_void_i32(self.0, cache_size)
}

///|
let m_sq_lite_database__set_maximum_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"setMaximumSize", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#setMaximumSize(long)>
pub fn SQLiteDatabase::set_maximum_size(
  self : SQLiteDatabase,
  num_bytes : Int64,
) -> Int64 {
  let args = m_sq_lite_database__set_maximum_size.borrow_args(1)
  args.set_i64(0, num_bytes)
  let value = m_sq_lite_database__set_maximum_size.invoke_i64(self.0, args)
  m_sq_lite_database__set_maximum_size.release_args()
  value
}

///|
let m_sq_lite_database__set_page_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"setPageSize", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#setPageSize(long)>
pub fn SQLiteDatabase::set_page_size(
  self : SQLiteDatabase,
  num_bytes : Int64,
) -> Unit {
  m_sq_lite_database__set_page_size.invoke_void_i64(self.0, num_bytes)
}

///|
let m_sq_lite_database__set_transaction_successful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"setTransactionSuccessful", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#setTransactionSuccessful()>
pub fn SQLiteDatabase::set_transaction_successful(
  self : SQLiteDatabase,
) -> Unit {
  m_sq_lite_database__set_transaction_successful.invoke_void_0(self.0)
}

///|
let m_sq_lite_database__set_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"setVersion", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#setVersion(int)>
pub fn SQLiteDatabase::set_version(
  self : SQLiteDatabase,
  version : Int32,
) -> Unit {
  m_sq_lite_database__set_version.invoke_void_i32(self.0, version)
}

///|
let m_sq_lite_database__synced_tables : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"getSyncedTables", b"()Ljava/util/Map;",
  false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#getSyncedTables()>
pub fn SQLiteDatabase::synced_tables(
  self : SQLiteDatabase,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.JString]? {
  let value = m_sq_lite_database__synced_tables.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_sq_lite_database__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#toString()>
pub fn SQLiteDatabase::to_string_(self : SQLiteDatabase) -> String? {
  let value = m_sq_lite_database__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_sq_lite_database__total_changed_row_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"getTotalChangedRowCount", b"()J",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#getTotalChangedRowCount()>
pub fn SQLiteDatabase::total_changed_row_count(
  self : SQLiteDatabase,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sq_lite_database__total_changed_row_count.invoke_i64_0(self.0)
  value
}

///|
pub fn SQLiteDatabase::total_changed_row_count_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_database__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"update", b"(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#update(java.lang.String,%20android.content.ContentValues,%20java.lang.String,%20java.lang.String[])>
pub fn[T : @AndroidContent.IsContentValues] SQLiteDatabase::update(
  self : SQLiteDatabase,
  table : String,
  values : T?,
  where_clause : String?,
  where_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Int32 {
  let args = m_sq_lite_database__update.borrow_args(4)
  args.set_string(0, table)
  let held1 = match values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string_opt(2, where_clause)
  let held3 = match where_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_sq_lite_database__update.invoke_i32(self.0, args)
  args.drop_locals()
  m_sq_lite_database__update.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_sq_lite_database__update_with_on_conflict : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"updateWithOnConflict", b"(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;I)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#updateWithOnConflict(java.lang.String,%20android.content.ContentValues,%20java.lang.String,%20java.lang.String[],%20int)>
pub fn[T : @AndroidContent.IsContentValues] SQLiteDatabase::update_with_on_conflict(
  self : SQLiteDatabase,
  table : String,
  values : T?,
  where_clause : String?,
  where_args : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  conflict_algorithm : Int32,
) -> Int32 {
  let args = m_sq_lite_database__update_with_on_conflict.borrow_args(5)
  args.set_string(0, table)
  let held1 = match values {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_content_values().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string_opt(2, where_clause)
  let held3 = match where_args {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  args.set_i32(4, conflict_algorithm)
  let value = m_sq_lite_database__update_with_on_conflict.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_sq_lite_database__update_with_on_conflict.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_sq_lite_database__validate_sql : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"validateSql", b"(Ljava/lang/String;Landroid/os/CancellationSignal;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#validateSql(java.lang.String,%20android.os.CancellationSignal)>
pub fn[T : @AndroidOs.IsCancellationSignal] SQLiteDatabase::validate_sql(
  self : SQLiteDatabase,
  sql : String,
  cancellation_signal : T?,
) -> Unit {
  let args = m_sq_lite_database__validate_sql.borrow_args(2)
  args.set_string(0, sql)
  let held1 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(1, held1)
  m_sq_lite_database__validate_sql.invoke_void(self.0, args)
  args.drop_locals()
  m_sq_lite_database__validate_sql.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_sq_lite_database__version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"getVersion", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#getVersion()>
pub fn SQLiteDatabase::version(self : SQLiteDatabase) -> Int32 {
  let value = m_sq_lite_database__version.invoke_i32_0(self.0)
  value
}

///|
let m_sq_lite_database__yield_if_contended : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"yieldIfContended", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#yieldIfContended()>
pub fn SQLiteDatabase::yield_if_contended(self : SQLiteDatabase) -> Bool {
  let value = m_sq_lite_database__yield_if_contended.invoke_bool_0(self.0)
  value
}

///|
let m_sq_lite_database__yield_if_contended_safely : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"yieldIfContendedSafely", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#yieldIfContendedSafely()>
pub fn SQLiteDatabase::yield_if_contended_safely(self : SQLiteDatabase) -> Bool {
  let value = m_sq_lite_database__yield_if_contended_safely.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_sq_lite_database__yield_if_contended_safely_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabase", b"yieldIfContendedSafely", b"(J)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabase#yieldIfContendedSafely(long)>
pub fn SQLiteDatabase::yield_if_contended_safely_long(
  self : SQLiteDatabase,
  sleep_after_yield_delay : Int64,
) -> Bool {
  let args = m_sq_lite_database__yield_if_contended_safely_long.borrow_args(1)
  args.set_i64(0, sleep_after_yield_delay)
  let value = m_sq_lite_database__yield_if_contended_safely_long.invoke_bool(
    self.0,
    args,
  )
  m_sq_lite_database__yield_if_contended_safely_long.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteDatabase::cast(
  obj : T,
) -> SQLiteDatabase? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#onAllReferencesReleasedFromContainer()>
pub fn SQLiteDatabase::on_all_references_released_from_container(
  self : SQLiteDatabase,
) -> Unit {
  self.as_sq_lite_closable().on_all_references_released_from_container()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#acquireReference()>
pub fn SQLiteDatabase::acquire_reference(self : SQLiteDatabase) -> Unit {
  self.as_sq_lite_closable().acquire_reference()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#releaseReference()>
pub fn SQLiteDatabase::release_reference(self : SQLiteDatabase) -> Unit {
  self.as_sq_lite_closable().release_reference()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#releaseReferenceFromContainer()>
pub fn SQLiteDatabase::release_reference_from_container(
  self : SQLiteDatabase,
) -> Unit {
  self.as_sq_lite_closable().release_reference_from_container()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#close()>
pub fn SQLiteDatabase::close(self : SQLiteDatabase) -> Unit {
  self.as_sq_lite_closable().close()
}
