///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement>
/// java: android.database.sqlite.SQLiteRawStatement
pub struct SQLiteRawStatement(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteRawStatement with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteRawStatement with fn from_jobject(obj) {
  SQLiteRawStatement(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteRawStatement with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteRawStatement")
}

///|
pub impl Eq for SQLiteRawStatement with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteRawStatement with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteRawStatement with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteRawStatement with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteRawStatement with Eq::{equal, not_equal}

///|
pub extend SQLiteRawStatement with Hash::{hash_combine, hash}

///|
pub extend SQLiteRawStatement with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteRawStatement with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SQLiteRawStatement",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteRawStatement with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteRawStatement {
  fn as_sq_lite_raw_statement(Self) -> SQLiteRawStatement
}

///|
pub impl IsSQLiteRawStatement for SQLiteRawStatement with fn as_sq_lite_raw_statement(
  self,
) {
  self
}

///|
pub extend SQLiteRawStatement with IsSQLiteRawStatement::{
  as_sq_lite_raw_statement,
}

///|
pub impl @JavaIo.IsCloseable for SQLiteRawStatement with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend SQLiteRawStatement with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for SQLiteRawStatement with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend SQLiteRawStatement with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for SQLiteRawStatement with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteRawStatement with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#SQLITE_DATA_TYPE_BLOB>
pub const SQLiteRawStatement_SQLITE_DATA_TYPE_BLOB : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#SQLITE_DATA_TYPE_FLOAT>
pub const SQLiteRawStatement_SQLITE_DATA_TYPE_FLOAT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#SQLITE_DATA_TYPE_INTEGER>
pub const SQLiteRawStatement_SQLITE_DATA_TYPE_INTEGER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#SQLITE_DATA_TYPE_NULL>
pub const SQLiteRawStatement_SQLITE_DATA_TYPE_NULL : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#SQLITE_DATA_TYPE_TEXT>
pub const SQLiteRawStatement_SQLITE_DATA_TYPE_TEXT : Int32 = 3

///|
let m_sq_lite_raw_statement__bind_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"bindBlob", b"(I[B)V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#bindBlob(int,%20byte[])>
pub fn SQLiteRawStatement::bind_blob(
  self : SQLiteRawStatement,
  parameter_index : Int32,
  value : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_sq_lite_raw_statement__bind_blob.invoke_void_i32_obj(
    self.0,
    parameter_index,
    value.as_jobject(),
  )
}

///|
pub fn SQLiteRawStatement::bind_blob_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__bind_blob_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"bindBlob", b"(I[BII)V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#bindBlob(int,%20byte[],%20int,%20int)>
pub fn SQLiteRawStatement::bind_blob_int_int(
  self : SQLiteRawStatement,
  parameter_index : Int32,
  value : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_sq_lite_raw_statement__bind_blob_int_int.borrow_args(4)
  args.set_i32(0, parameter_index)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  m_sq_lite_raw_statement__bind_blob_int_int.invoke_void(self.0, args)
  m_sq_lite_raw_statement__bind_blob_int_int.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn SQLiteRawStatement::bind_blob_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__bind_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"bindDouble", b"(ID)V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#bindDouble(int,%20double)>
pub fn SQLiteRawStatement::bind_double(
  self : SQLiteRawStatement,
  parameter_index : Int32,
  value : Double,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_sq_lite_raw_statement__bind_double.borrow_args(2)
  args.set_i32(0, parameter_index)
  args.set_f64(1, value)
  m_sq_lite_raw_statement__bind_double.invoke_void(self.0, args)
  m_sq_lite_raw_statement__bind_double.release_args()
}

///|
pub fn SQLiteRawStatement::bind_double_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__bind_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"bindInt", b"(II)V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#bindInt(int,%20int)>
pub fn SQLiteRawStatement::bind_int(
  self : SQLiteRawStatement,
  parameter_index : Int32,
  value : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_sq_lite_raw_statement__bind_int.invoke_void_i32_i32(
    self.0,
    parameter_index,
    value,
  )
}

///|
pub fn SQLiteRawStatement::bind_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__bind_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"bindLong", b"(IJ)V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#bindLong(int,%20long)>
pub fn SQLiteRawStatement::bind_long(
  self : SQLiteRawStatement,
  parameter_index : Int32,
  value : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_sq_lite_raw_statement__bind_long.borrow_args(2)
  args.set_i32(0, parameter_index)
  args.set_i64(1, value)
  m_sq_lite_raw_statement__bind_long.invoke_void(self.0, args)
  m_sq_lite_raw_statement__bind_long.release_args()
}

///|
pub fn SQLiteRawStatement::bind_long_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__bind_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"bindNull", b"(I)V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#bindNull(int)>
pub fn SQLiteRawStatement::bind_null(
  self : SQLiteRawStatement,
  parameter_index : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_sq_lite_raw_statement__bind_null.invoke_void_i32(self.0, parameter_index)
}

///|
pub fn SQLiteRawStatement::bind_null_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__bind_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"bindText", b"(ILjava/lang/String;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#bindText(int,%20java.lang.String)>
pub fn SQLiteRawStatement::bind_text(
  self : SQLiteRawStatement,
  parameter_index : Int32,
  value : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_sq_lite_raw_statement__bind_text.borrow_args(2)
  args.set_i32(0, parameter_index)
  args.set_string(1, value)
  m_sq_lite_raw_statement__bind_text.invoke_void(self.0, args)
  args.drop_locals()
  m_sq_lite_raw_statement__bind_text.release_args()
}

///|
pub fn SQLiteRawStatement::bind_text_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__clear_bindings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"clearBindings", b"()V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#clearBindings()>
pub fn SQLiteRawStatement::clear_bindings(
  self : SQLiteRawStatement,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_sq_lite_raw_statement__clear_bindings.invoke_void_0(self.0)
}

///|
pub fn SQLiteRawStatement::clear_bindings_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"close", b"()V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#close()>
pub fn SQLiteRawStatement::close(
  self : SQLiteRawStatement,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_sq_lite_raw_statement__close.invoke_void_0(self.0)
}

///|
pub fn SQLiteRawStatement::close_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__get_column_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"getColumnBlob", b"(I)[B", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#getColumnBlob(int)>
pub fn SQLiteRawStatement::get_column_blob(
  self : SQLiteRawStatement,
  column_index : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sq_lite_raw_statement__get_column_blob.invoke_obj_i32(
    self.0,
    column_index,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn SQLiteRawStatement::get_column_blob_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__get_column_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"getColumnDouble", b"(I)D", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#getColumnDouble(int)>
pub fn SQLiteRawStatement::get_column_double(
  self : SQLiteRawStatement,
  column_index : Int32,
) -> Double raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sq_lite_raw_statement__get_column_double.invoke_f64_i32(
    self.0,
    column_index,
  )
  value
}

///|
pub fn SQLiteRawStatement::get_column_double_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__get_column_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"getColumnInt", b"(I)I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#getColumnInt(int)>
pub fn SQLiteRawStatement::get_column_int(
  self : SQLiteRawStatement,
  column_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sq_lite_raw_statement__get_column_int.invoke_i32_i32(
    self.0,
    column_index,
  )
  value
}

///|
pub fn SQLiteRawStatement::get_column_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__get_column_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"getColumnLength", b"(I)I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#getColumnLength(int)>
pub fn SQLiteRawStatement::get_column_length(
  self : SQLiteRawStatement,
  column_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sq_lite_raw_statement__get_column_length.invoke_i32_i32(
    self.0,
    column_index,
  )
  value
}

///|
pub fn SQLiteRawStatement::get_column_length_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__get_column_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"getColumnLong", b"(I)J", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#getColumnLong(int)>
pub fn SQLiteRawStatement::get_column_long(
  self : SQLiteRawStatement,
  column_index : Int32,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sq_lite_raw_statement__get_column_long.invoke_i64_i32(
    self.0,
    column_index,
  )
  value
}

///|
pub fn SQLiteRawStatement::get_column_long_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__get_column_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"getColumnName", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#getColumnName(int)>
pub fn SQLiteRawStatement::get_column_name(
  self : SQLiteRawStatement,
  column_index : Int32,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sq_lite_raw_statement__get_column_name.invoke_string_i32(
    self.0,
    column_index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn SQLiteRawStatement::get_column_name_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__get_column_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"getColumnText", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#getColumnText(int)>
pub fn SQLiteRawStatement::get_column_text(
  self : SQLiteRawStatement,
  column_index : Int32,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sq_lite_raw_statement__get_column_text.invoke_string_i32(
    self.0,
    column_index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn SQLiteRawStatement::get_column_text_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__get_column_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"getColumnType", b"(I)I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#getColumnType(int)>
pub fn SQLiteRawStatement::get_column_type(
  self : SQLiteRawStatement,
  column_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sq_lite_raw_statement__get_column_type.invoke_i32_i32(
    self.0,
    column_index,
  )
  value
}

///|
pub fn SQLiteRawStatement::get_column_type_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__get_parameter_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"getParameterIndex", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#getParameterIndex(java.lang.String)>
pub fn SQLiteRawStatement::get_parameter_index(
  self : SQLiteRawStatement,
  name : String,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_sq_lite_raw_statement__get_parameter_index.borrow_args(1)
  args.set_string(0, name)
  let value = m_sq_lite_raw_statement__get_parameter_index.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_sq_lite_raw_statement__get_parameter_index.release_args()
  value
}

///|
pub fn SQLiteRawStatement::get_parameter_index_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__get_parameter_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"getParameterName", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#getParameterName(int)>
pub fn SQLiteRawStatement::get_parameter_name(
  self : SQLiteRawStatement,
  parameter_index : Int32,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sq_lite_raw_statement__get_parameter_name.invoke_string_i32(
    self.0,
    parameter_index,
  )
  value
}

///|
pub fn SQLiteRawStatement::get_parameter_name_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__is_open : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"isOpen", b"()Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#isOpen()>
pub fn SQLiteRawStatement::is_open(
  self : SQLiteRawStatement,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sq_lite_raw_statement__is_open.invoke_bool_0(self.0)
  value
}

///|
pub fn SQLiteRawStatement::is_open_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__parameter_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"getParameterCount", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#getParameterCount()>
pub fn SQLiteRawStatement::parameter_count(
  self : SQLiteRawStatement,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sq_lite_raw_statement__parameter_count.invoke_i32_0(self.0)
  value
}

///|
pub fn SQLiteRawStatement::parameter_count_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__read_column_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"readColumnBlob", b"(I[BIII)I",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#readColumnBlob(int,%20byte[],%20int,%20int,%20int)>
pub fn SQLiteRawStatement::read_column_blob(
  self : SQLiteRawStatement,
  column_index : Int32,
  buffer : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
  src_offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_sq_lite_raw_statement__read_column_blob.borrow_args(5)
  args.set_i32(0, column_index)
  let held1 = buffer.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  args.set_i32(4, src_offset)
  let value = m_sq_lite_raw_statement__read_column_blob.invoke_i32(self.0, args)
  m_sq_lite_raw_statement__read_column_blob.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn SQLiteRawStatement::read_column_blob_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"reset", b"()V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#reset()>
pub fn SQLiteRawStatement::reset(
  self : SQLiteRawStatement,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_sq_lite_raw_statement__reset.invoke_void_0(self.0)
}

///|
pub fn SQLiteRawStatement::reset_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__result_column_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"getResultColumnCount", b"()I",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#getResultColumnCount()>
pub fn SQLiteRawStatement::result_column_count(
  self : SQLiteRawStatement,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sq_lite_raw_statement__result_column_count.invoke_i32_0(self.0)
  value
}

///|
pub fn SQLiteRawStatement::result_column_count_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__step : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"step", b"()Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#step()>
pub fn SQLiteRawStatement::step(
  self : SQLiteRawStatement,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sq_lite_raw_statement__step.invoke_bool_0(self.0)
  value
}

///|
pub fn SQLiteRawStatement::step_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_sq_lite_raw_statement__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteRawStatement", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteRawStatement#toString()>
pub fn SQLiteRawStatement::to_string_(
  self : SQLiteRawStatement,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_sq_lite_raw_statement__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn SQLiteRawStatement::to_string__available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteRawStatement::cast(
  obj : T,
) -> SQLiteRawStatement? {
  @JniRuntime.cast(obj.as_jobject())
}
