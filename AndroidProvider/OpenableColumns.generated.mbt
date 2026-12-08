///|
/// These are standard columns for openable URIs.
/// Docs: <https://developer.android.com/reference/android/provider/OpenableColumns>
/// java: android.provider.OpenableColumns
pub struct OpenableColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OpenableColumns with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OpenableColumns with fn from_jobject(obj) {
  OpenableColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for OpenableColumns with fn static_class_name() {
  Some(b"android/provider/OpenableColumns")
}

///|
pub impl Eq for OpenableColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OpenableColumns with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OpenableColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OpenableColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OpenableColumns with Eq::{equal, not_equal}

///|
pub extend OpenableColumns with Hash::{hash_combine, hash}

///|
pub extend OpenableColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for OpenableColumns with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OpenableColumns",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OpenableColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsOpenableColumns {
  fn as_openable_columns(Self) -> OpenableColumns
}

///|
pub impl IsOpenableColumns for OpenableColumns with fn as_openable_columns(self) {
  self
}

///|
pub extend OpenableColumns with IsOpenableColumns::{as_openable_columns}

///|
pub impl @JavaLang.IsObject for OpenableColumns with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OpenableColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/OpenableColumns#DISPLAY_NAME>
pub const OpenableColumns_DISPLAY_NAME : String = "_display_name"

///|
/// Docs: <https://developer.android.com/reference/android/provider/OpenableColumns#SIZE>
pub const OpenableColumns_SIZE : String = "_size"

///|
pub fn[T : @JniRuntime.JavaObject] OpenableColumns::cast(
  obj : T,
) -> OpenableColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
