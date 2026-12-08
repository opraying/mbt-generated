///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable>
/// java: android.database.sqlite.SQLiteClosable
pub struct SQLiteClosable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteClosable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteClosable with fn from_jobject(obj) {
  SQLiteClosable(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteClosable with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteClosable")
}

///|
pub impl Eq for SQLiteClosable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteClosable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteClosable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteClosable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteClosable with Eq::{equal, not_equal}

///|
pub extend SQLiteClosable with Hash::{hash_combine, hash}

///|
pub extend SQLiteClosable with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteClosable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SQLiteClosable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteClosable with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteClosable {
  fn as_sq_lite_closable(Self) -> SQLiteClosable
}

///|
pub impl IsSQLiteClosable for SQLiteClosable with fn as_sq_lite_closable(self) {
  self
}

///|
pub extend SQLiteClosable with IsSQLiteClosable::{as_sq_lite_closable}

///|
pub impl @JavaIo.IsCloseable for SQLiteClosable with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend SQLiteClosable with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for SQLiteClosable with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend SQLiteClosable with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for SQLiteClosable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteClosable with @JavaLang.IsObject::{as_object}

///|
let m_sq_lite_closable__acquire_reference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteClosable", b"acquireReference", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#acquireReference()>
pub fn SQLiteClosable::acquire_reference(self : SQLiteClosable) -> Unit {
  m_sq_lite_closable__acquire_reference.invoke_void_0(self.0)
}

///|
let m_sq_lite_closable__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteClosable", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#close()>
pub fn SQLiteClosable::close(self : SQLiteClosable) -> Unit {
  m_sq_lite_closable__close.invoke_void_0(self.0)
}

///|
let m_sq_lite_closable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteClosable", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#SQLiteClosable()>
pub fn SQLiteClosable::new() -> SQLiteClosable {
  let made = m_sq_lite_closable__new.invoke_new_0()
  match made {
    Some(obj) => SQLiteClosable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteClosable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sq_lite_closable__on_all_references_released : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteClosable", b"onAllReferencesReleased", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#onAllReferencesReleased()>
pub fn SQLiteClosable::on_all_references_released(
  self : SQLiteClosable,
) -> Unit {
  m_sq_lite_closable__on_all_references_released.invoke_void_0(self.0)
}

///|
let m_sq_lite_closable__on_all_references_released_from_container : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteClosable", b"onAllReferencesReleasedFromContainer",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#onAllReferencesReleasedFromContainer()>
pub fn SQLiteClosable::on_all_references_released_from_container(
  self : SQLiteClosable,
) -> Unit {
  m_sq_lite_closable__on_all_references_released_from_container.invoke_void_0(
    self.0,
  )
}

///|
let m_sq_lite_closable__release_reference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteClosable", b"releaseReference", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#releaseReference()>
pub fn SQLiteClosable::release_reference(self : SQLiteClosable) -> Unit {
  m_sq_lite_closable__release_reference.invoke_void_0(self.0)
}

///|
let m_sq_lite_closable__release_reference_from_container : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteClosable", b"releaseReferenceFromContainer", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteClosable#releaseReferenceFromContainer()>
pub fn SQLiteClosable::release_reference_from_container(
  self : SQLiteClosable,
) -> Unit {
  m_sq_lite_closable__release_reference_from_container.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteClosable::cast(
  obj : T,
) -> SQLiteClosable? {
  @JniRuntime.cast(obj.as_jobject())
}
