///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteStatement>
/// java: android.database.sqlite.SQLiteStatement
pub struct SQLiteStatement(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteStatement with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteStatement with fn from_jobject(obj) {
  SQLiteStatement(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteStatement with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteStatement")
}

///|
pub impl Eq for SQLiteStatement with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteStatement with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteStatement with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteStatement with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteStatement with Eq::{equal, not_equal}

///|
pub extend SQLiteStatement with Hash::{hash_combine, hash}

///|
pub extend SQLiteStatement with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteStatement with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SQLiteStatement",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteStatement with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteStatement {
  fn as_sq_lite_statement(Self) -> SQLiteStatement
}

///|
pub impl IsSQLiteStatement for SQLiteStatement with fn as_sq_lite_statement(
  self,
) {
  self
}

///|
pub extend SQLiteStatement with IsSQLiteStatement::{as_sq_lite_statement}

///|
pub impl IsSQLiteClosable for SQLiteStatement with fn as_sq_lite_closable(self) {
  SQLiteClosable::from_jobject(self.0)
}

///|
pub extend SQLiteStatement with IsSQLiteClosable::{as_sq_lite_closable}

///|
pub impl IsSQLiteProgram for SQLiteStatement with fn as_sq_lite_program(self) {
  SQLiteProgram::from_jobject(self.0)
}

///|
pub extend SQLiteStatement with IsSQLiteProgram::{as_sq_lite_program}

///|
pub impl @JavaIo.IsCloseable for SQLiteStatement with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend SQLiteStatement with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for SQLiteStatement with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend SQLiteStatement with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for SQLiteStatement with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteStatement with @JavaLang.IsObject::{as_object}

///|
let m_sq_lite_statement__execute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteStatement", b"execute", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteStatement#execute()>
pub fn SQLiteStatement::execute(self : SQLiteStatement) -> Unit {
  m_sq_lite_statement__execute.invoke_void_0(self.0)
}

///|
let m_sq_lite_statement__execute_insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteStatement", b"executeInsert", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteStatement#executeInsert()>
pub fn SQLiteStatement::execute_insert(self : SQLiteStatement) -> Int64 {
  let value = m_sq_lite_statement__execute_insert.invoke_i64_0(self.0)
  value
}

///|
let m_sq_lite_statement__execute_update_delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteStatement", b"executeUpdateDelete", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteStatement#executeUpdateDelete()>
pub fn SQLiteStatement::execute_update_delete(self : SQLiteStatement) -> Int32 {
  let value = m_sq_lite_statement__execute_update_delete.invoke_i32_0(self.0)
  value
}

///|
let m_sq_lite_statement__simple_query_for_blob_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteStatement", b"simpleQueryForBlobFileDescriptor",
  b"()Landroid/os/ParcelFileDescriptor;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteStatement#simpleQueryForBlobFileDescriptor()>
pub fn SQLiteStatement::simple_query_for_blob_file_descriptor(
  self : SQLiteStatement,
) -> @AndroidOs.ParcelFileDescriptor? {
  let value = m_sq_lite_statement__simple_query_for_blob_file_descriptor.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_sq_lite_statement__simple_query_for_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteStatement", b"simpleQueryForLong", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteStatement#simpleQueryForLong()>
pub fn SQLiteStatement::simple_query_for_long(self : SQLiteStatement) -> Int64 {
  let value = m_sq_lite_statement__simple_query_for_long.invoke_i64_0(self.0)
  value
}

///|
let m_sq_lite_statement__simple_query_for_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteStatement", b"simpleQueryForString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteStatement#simpleQueryForString()>
pub fn SQLiteStatement::simple_query_for_string(
  self : SQLiteStatement,
) -> String? {
  let value = m_sq_lite_statement__simple_query_for_string.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_sq_lite_statement__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteStatement", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteStatement#toString()>
pub fn SQLiteStatement::to_string_(self : SQLiteStatement) -> String? {
  let value = m_sq_lite_statement__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteStatement::cast(
  obj : T,
) -> SQLiteStatement? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#getUniqueId()>
pub fn SQLiteStatement::unique_id(self : SQLiteStatement) -> Int32 {
  self.as_sq_lite_program().unique_id()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindNull(int)>
pub fn SQLiteStatement::bind_null(
  self : SQLiteStatement,
  index : Int32,
) -> Unit {
  self.as_sq_lite_program().bind_null(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindLong(int,%20long)>
pub fn SQLiteStatement::bind_long(
  self : SQLiteStatement,
  index : Int32,
  value : Int64,
) -> Unit {
  self.as_sq_lite_program().bind_long(index, value)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindDouble(int,%20double)>
pub fn SQLiteStatement::bind_double(
  self : SQLiteStatement,
  index : Int32,
  value : Double,
) -> Unit {
  self.as_sq_lite_program().bind_double(index, value)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindString(int,%20java.lang.String)>
pub fn SQLiteStatement::bind_string(
  self : SQLiteStatement,
  index : Int32,
  value : String,
) -> Unit {
  self.as_sq_lite_program().bind_string(index, value)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindBlob(int,%20byte[])>
pub fn SQLiteStatement::bind_blob(
  self : SQLiteStatement,
  index : Int32,
  value : @JniRuntime.JByteArray,
) -> Unit {
  self.as_sq_lite_program().bind_blob(index, value)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#clearBindings()>
pub fn SQLiteStatement::clear_bindings(self : SQLiteStatement) -> Unit {
  self.as_sq_lite_program().clear_bindings()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindAllArgsAsStrings(java.lang.String[])>
pub fn SQLiteStatement::bind_all_args_as_strings(
  self : SQLiteStatement,
  bind_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  self.as_sq_lite_program().bind_all_args_as_strings(bind_args)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#onAllReferencesReleased()>
pub fn SQLiteStatement::on_all_references_released(
  self : SQLiteStatement,
) -> Unit {
  self.as_sq_lite_program().on_all_references_released()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#onAllReferencesReleasedFromContainer()>
pub fn SQLiteStatement::on_all_references_released_from_container(
  self : SQLiteStatement,
) -> Unit {
  self.as_sq_lite_closable().on_all_references_released_from_container()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#acquireReference()>
pub fn SQLiteStatement::acquire_reference(self : SQLiteStatement) -> Unit {
  self.as_sq_lite_closable().acquire_reference()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#releaseReference()>
pub fn SQLiteStatement::release_reference(self : SQLiteStatement) -> Unit {
  self.as_sq_lite_closable().release_reference()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#releaseReferenceFromContainer()>
pub fn SQLiteStatement::release_reference_from_container(
  self : SQLiteStatement,
) -> Unit {
  self.as_sq_lite_closable().release_reference_from_container()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#close()>
pub fn SQLiteStatement::close(self : SQLiteStatement) -> Unit {
  self.as_sq_lite_closable().close()
}
