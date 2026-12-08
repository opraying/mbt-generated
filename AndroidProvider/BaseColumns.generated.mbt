///|
/// Docs: <https://developer.android.com/reference/android/provider/BaseColumns>
/// java: android.provider.BaseColumns
pub struct BaseColumns(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BaseColumns with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BaseColumns with fn from_jobject(obj) {
  BaseColumns(obj)
}

///|
pub impl @JniRuntime.JavaObject for BaseColumns with fn static_class_name() {
  Some(b"android/provider/BaseColumns")
}

///|
pub impl Eq for BaseColumns with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BaseColumns with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BaseColumns with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BaseColumns with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BaseColumns with Eq::{equal, not_equal}

///|
pub extend BaseColumns with Hash::{hash_combine, hash}

///|
pub extend BaseColumns with Show::{output, to_string}

///|
pub impl @debug.Debug for BaseColumns with fn to_repr(self) {
  @debug.Repr::opaque_("BaseColumns", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BaseColumns with @debug.Debug::{to_repr}

///|
pub(open) trait IsBaseColumns {
  fn as_base_columns(Self) -> BaseColumns
}

///|
pub impl IsBaseColumns for BaseColumns with fn as_base_columns(self) {
  self
}

///|
pub extend BaseColumns with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for BaseColumns with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BaseColumns with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/BaseColumns#_COUNT>
pub const BaseColumns__COUNT : String = "_count"

///|
/// Docs: <https://developer.android.com/reference/android/provider/BaseColumns#_ID>
pub const BaseColumns__ID : String = "_id"

///|
pub fn[T : @JniRuntime.JavaObject] BaseColumns::cast(obj : T) -> BaseColumns? {
  @JniRuntime.cast(obj.as_jobject())
}
