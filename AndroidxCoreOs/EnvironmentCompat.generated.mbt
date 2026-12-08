///|
/// Helper for accessing features in `Environment`.
/// Docs: <https://developer.android.com/reference/androidx/core/os/EnvironmentCompat>
/// java: androidx.core.os.EnvironmentCompat
pub struct EnvironmentCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EnvironmentCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EnvironmentCompat with fn from_jobject(obj) {
  EnvironmentCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for EnvironmentCompat with fn static_class_name() {
  Some(b"androidx/core/os/EnvironmentCompat")
}

///|
pub impl Eq for EnvironmentCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EnvironmentCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EnvironmentCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EnvironmentCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EnvironmentCompat with Eq::{equal, not_equal}

///|
pub extend EnvironmentCompat with Hash::{hash_combine, hash}

///|
pub extend EnvironmentCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for EnvironmentCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EnvironmentCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EnvironmentCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsEnvironmentCompat {
  fn as_environment_compat(Self) -> EnvironmentCompat
}

///|
pub impl IsEnvironmentCompat for EnvironmentCompat with fn as_environment_compat(
  self,
) {
  self
}

///|
pub extend EnvironmentCompat with IsEnvironmentCompat::{as_environment_compat}

///|
pub impl @JavaLang.IsObject for EnvironmentCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EnvironmentCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/EnvironmentCompat#MEDIA_UNKNOWN>
pub const EnvironmentCompat_MEDIA_UNKNOWN : String = "unknown"

///|
let m_environment_compat__get_storage_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/EnvironmentCompat", b"getStorageState", b"(Ljava/io/File;)Ljava/lang/String;",
  true,
)

///|
/// Returns the current state of the storage device that provides the given path.
/// Docs: <https://developer.android.com/reference/androidx/core/os/EnvironmentCompat#getStorageState(java.io.File)>
pub fn[T : @JavaIo.IsFile] EnvironmentCompat::get_storage_state(
  path : T,
) -> String {
  let value = m_environment_compat__get_storage_state.invoke_static_string_obj(
    path.as_file().as_jobject(),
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
pub fn[T : @JniRuntime.JavaObject] EnvironmentCompat::cast(
  obj : T,
) -> EnvironmentCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
