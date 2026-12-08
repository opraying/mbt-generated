///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data_Kt>
/// java: androidx.work.Data_Kt
pub struct Data_Kt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Data_Kt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Data_Kt with fn from_jobject(obj) {
  Data_Kt(obj)
}

///|
pub impl @JniRuntime.JavaObject for Data_Kt with fn static_class_name() {
  Some(b"androidx/work/Data_Kt")
}

///|
pub impl Eq for Data_Kt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Data_Kt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Data_Kt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Data_Kt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Data_Kt with Eq::{equal, not_equal}

///|
pub extend Data_Kt with Hash::{hash_combine, hash}

///|
pub extend Data_Kt with Show::{output, to_string}

///|
pub impl @debug.Debug for Data_Kt with fn to_repr(self) {
  @debug.Repr::opaque_("Data_Kt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Data_Kt with @debug.Debug::{to_repr}

///|
pub(open) trait IsData_Kt {
  fn as_data_kt(Self) -> Data_Kt
}

///|
pub impl IsData_Kt for Data_Kt with fn as_data_kt(self) {
  self
}

///|
pub extend Data_Kt with IsData_Kt::{as_data_kt}

///|
pub impl @JavaLang.IsObject for Data_Kt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Data_Kt with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Data_Kt::cast(obj : T) -> Data_Kt? {
  @JniRuntime.cast(obj.as_jobject())
}
