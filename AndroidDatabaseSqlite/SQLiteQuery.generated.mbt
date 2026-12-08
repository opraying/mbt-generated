///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQuery>
/// java: android.database.sqlite.SQLiteQuery
pub struct SQLiteQuery(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteQuery with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteQuery with fn from_jobject(obj) {
  SQLiteQuery(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteQuery with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteQuery")
}

///|
pub impl Eq for SQLiteQuery with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteQuery with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteQuery with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteQuery with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteQuery with Eq::{equal, not_equal}

///|
pub extend SQLiteQuery with Hash::{hash_combine, hash}

///|
pub extend SQLiteQuery with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteQuery with fn to_repr(self) {
  @debug.Repr::opaque_("SQLiteQuery", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SQLiteQuery with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteQuery {
  fn as_sq_lite_query(Self) -> SQLiteQuery
}

///|
pub impl IsSQLiteQuery for SQLiteQuery with fn as_sq_lite_query(self) {
  self
}

///|
pub extend SQLiteQuery with IsSQLiteQuery::{as_sq_lite_query}

///|
pub impl IsSQLiteClosable for SQLiteQuery with fn as_sq_lite_closable(self) {
  SQLiteClosable::from_jobject(self.0)
}

///|
pub extend SQLiteQuery with IsSQLiteClosable::{as_sq_lite_closable}

///|
pub impl IsSQLiteProgram for SQLiteQuery with fn as_sq_lite_program(self) {
  SQLiteProgram::from_jobject(self.0)
}

///|
pub extend SQLiteQuery with IsSQLiteProgram::{as_sq_lite_program}

///|
pub impl @JavaIo.IsCloseable for SQLiteQuery with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend SQLiteQuery with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for SQLiteQuery with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend SQLiteQuery with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for SQLiteQuery with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteQuery with @JavaLang.IsObject::{as_object}

///|
let m_sq_lite_query__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteQuery", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteQuery#toString()>
pub fn SQLiteQuery::to_string_(self : SQLiteQuery) -> String? {
  let value = m_sq_lite_query__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteQuery::cast(obj : T) -> SQLiteQuery? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#getUniqueId()>
pub fn SQLiteQuery::unique_id(self : SQLiteQuery) -> Int32 {
  self.as_sq_lite_program().unique_id()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindNull(int)>
pub fn SQLiteQuery::bind_null(self : SQLiteQuery, index : Int32) -> Unit {
  self.as_sq_lite_program().bind_null(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindLong(int,%20long)>
pub fn SQLiteQuery::bind_long(
  self : SQLiteQuery,
  index : Int32,
  value : Int64,
) -> Unit {
  self.as_sq_lite_program().bind_long(index, value)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindDouble(int,%20double)>
pub fn SQLiteQuery::bind_double(
  self : SQLiteQuery,
  index : Int32,
  value : Double,
) -> Unit {
  self.as_sq_lite_program().bind_double(index, value)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindString(int,%20java.lang.String)>
pub fn SQLiteQuery::bind_string(
  self : SQLiteQuery,
  index : Int32,
  value : String,
) -> Unit {
  self.as_sq_lite_program().bind_string(index, value)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindBlob(int,%20byte[])>
pub fn SQLiteQuery::bind_blob(
  self : SQLiteQuery,
  index : Int32,
  value : @JniRuntime.JByteArray,
) -> Unit {
  self.as_sq_lite_program().bind_blob(index, value)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#clearBindings()>
pub fn SQLiteQuery::clear_bindings(self : SQLiteQuery) -> Unit {
  self.as_sq_lite_program().clear_bindings()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindAllArgsAsStrings(java.lang.String[])>
pub fn SQLiteQuery::bind_all_args_as_strings(
  self : SQLiteQuery,
  bind_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  self.as_sq_lite_program().bind_all_args_as_strings(bind_args)
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#onAllReferencesReleased()>
pub fn SQLiteQuery::on_all_references_released(self : SQLiteQuery) -> Unit {
  self.as_sq_lite_program().on_all_references_released()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#onAllReferencesReleasedFromContainer()>
pub fn SQLiteQuery::on_all_references_released_from_container(
  self : SQLiteQuery,
) -> Unit {
  self.as_sq_lite_closable().on_all_references_released_from_container()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#acquireReference()>
pub fn SQLiteQuery::acquire_reference(self : SQLiteQuery) -> Unit {
  self.as_sq_lite_closable().acquire_reference()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#releaseReference()>
pub fn SQLiteQuery::release_reference(self : SQLiteQuery) -> Unit {
  self.as_sq_lite_closable().release_reference()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#releaseReferenceFromContainer()>
pub fn SQLiteQuery::release_reference_from_container(
  self : SQLiteQuery,
) -> Unit {
  self.as_sq_lite_closable().release_reference_from_container()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#close()>
pub fn SQLiteQuery::close(self : SQLiteQuery) -> Unit {
  self.as_sq_lite_closable().close()
}
