///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram>
/// java: android.database.sqlite.SQLiteProgram
pub struct SQLiteProgram(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteProgram with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteProgram with fn from_jobject(obj) {
  SQLiteProgram(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteProgram with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteProgram")
}

///|
pub impl Eq for SQLiteProgram with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteProgram with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteProgram with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteProgram with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteProgram with Eq::{equal, not_equal}

///|
pub extend SQLiteProgram with Hash::{hash_combine, hash}

///|
pub extend SQLiteProgram with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteProgram with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SQLiteProgram",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteProgram with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteProgram {
  fn as_sq_lite_program(Self) -> SQLiteProgram
}

///|
pub impl IsSQLiteProgram for SQLiteProgram with fn as_sq_lite_program(self) {
  self
}

///|
pub extend SQLiteProgram with IsSQLiteProgram::{as_sq_lite_program}

///|
pub impl IsSQLiteClosable for SQLiteProgram with fn as_sq_lite_closable(self) {
  SQLiteClosable::from_jobject(self.0)
}

///|
pub extend SQLiteProgram with IsSQLiteClosable::{as_sq_lite_closable}

///|
pub impl @JavaIo.IsCloseable for SQLiteProgram with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend SQLiteProgram with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for SQLiteProgram with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend SQLiteProgram with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for SQLiteProgram with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteProgram with @JavaLang.IsObject::{as_object}

///|
let m_sq_lite_program__bind_all_args_as_strings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteProgram", b"bindAllArgsAsStrings", b"([Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindAllArgsAsStrings(java.lang.String[])>
pub fn SQLiteProgram::bind_all_args_as_strings(
  self : SQLiteProgram,
  bind_args : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  m_sq_lite_program__bind_all_args_as_strings.invoke_void_obj(
    self.0,
    bind_args.as_jobject(),
  )
}

///|
let m_sq_lite_program__bind_blob : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteProgram", b"bindBlob", b"(I[B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindBlob(int,%20byte[])>
pub fn SQLiteProgram::bind_blob(
  self : SQLiteProgram,
  index : Int32,
  value : @JniRuntime.JByteArray,
) -> Unit {
  m_sq_lite_program__bind_blob.invoke_void_i32_obj(
    self.0,
    index,
    value.as_jobject(),
  )
}

///|
let m_sq_lite_program__bind_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteProgram", b"bindDouble", b"(ID)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindDouble(int,%20double)>
pub fn SQLiteProgram::bind_double(
  self : SQLiteProgram,
  index : Int32,
  value : Double,
) -> Unit {
  let args = m_sq_lite_program__bind_double.borrow_args(2)
  args.set_i32(0, index)
  args.set_f64(1, value)
  m_sq_lite_program__bind_double.invoke_void(self.0, args)
  m_sq_lite_program__bind_double.release_args()
}

///|
let m_sq_lite_program__bind_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteProgram", b"bindLong", b"(IJ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindLong(int,%20long)>
pub fn SQLiteProgram::bind_long(
  self : SQLiteProgram,
  index : Int32,
  value : Int64,
) -> Unit {
  let args = m_sq_lite_program__bind_long.borrow_args(2)
  args.set_i32(0, index)
  args.set_i64(1, value)
  m_sq_lite_program__bind_long.invoke_void(self.0, args)
  m_sq_lite_program__bind_long.release_args()
}

///|
let m_sq_lite_program__bind_null : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteProgram", b"bindNull", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindNull(int)>
pub fn SQLiteProgram::bind_null(self : SQLiteProgram, index : Int32) -> Unit {
  m_sq_lite_program__bind_null.invoke_void_i32(self.0, index)
}

///|
let m_sq_lite_program__bind_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteProgram", b"bindString", b"(ILjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#bindString(int,%20java.lang.String)>
pub fn SQLiteProgram::bind_string(
  self : SQLiteProgram,
  index : Int32,
  value : String,
) -> Unit {
  let args = m_sq_lite_program__bind_string.borrow_args(2)
  args.set_i32(0, index)
  args.set_string(1, value)
  m_sq_lite_program__bind_string.invoke_void(self.0, args)
  args.drop_locals()
  m_sq_lite_program__bind_string.release_args()
}

///|
let m_sq_lite_program__clear_bindings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteProgram", b"clearBindings", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#clearBindings()>
pub fn SQLiteProgram::clear_bindings(self : SQLiteProgram) -> Unit {
  m_sq_lite_program__clear_bindings.invoke_void_0(self.0)
}

///|
let m_sq_lite_program__on_all_references_released : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteProgram", b"onAllReferencesReleased", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#onAllReferencesReleased()>
pub fn SQLiteProgram::on_all_references_released(self : SQLiteProgram) -> Unit {
  m_sq_lite_program__on_all_references_released.invoke_void_0(self.0)
}

///|
let m_sq_lite_program__unique_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteProgram", b"getUniqueId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteProgram#getUniqueId()>
pub fn SQLiteProgram::unique_id(self : SQLiteProgram) -> Int32 {
  let value = m_sq_lite_program__unique_id.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteProgram::cast(
  obj : T,
) -> SQLiteProgram? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#onAllReferencesReleasedFromContainer()>
pub fn SQLiteProgram::on_all_references_released_from_container(
  self : SQLiteProgram,
) -> Unit {
  self.as_sq_lite_closable().on_all_references_released_from_container()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#acquireReference()>
pub fn SQLiteProgram::acquire_reference(self : SQLiteProgram) -> Unit {
  self.as_sq_lite_closable().acquire_reference()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#releaseReference()>
pub fn SQLiteProgram::release_reference(self : SQLiteProgram) -> Unit {
  self.as_sq_lite_closable().release_reference()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#releaseReferenceFromContainer()>
pub fn SQLiteProgram::release_reference_from_container(
  self : SQLiteProgram,
) -> Unit {
  self.as_sq_lite_closable().release_reference_from_container()
}

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#close()>
pub fn SQLiteProgram::close(self : SQLiteProgram) -> Unit {
  self.as_sq_lite_closable().close()
}
