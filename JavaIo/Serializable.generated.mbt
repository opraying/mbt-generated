///|
/// Docs: <https://developer.android.com/reference/java/io/Serializable>
/// java: java.io.Serializable
pub struct Serializable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Serializable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Serializable with fn from_jobject(obj) {
  Serializable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Serializable with fn static_class_name() {
  Some(b"java/io/Serializable")
}

///|
pub impl Eq for Serializable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Serializable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Serializable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Serializable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Serializable with Eq::{equal, not_equal}

///|
pub extend Serializable with Hash::{hash_combine, hash}

///|
pub extend Serializable with Show::{output, to_string}

///|
pub impl @debug.Debug for Serializable with fn to_repr(self) {
  @debug.Repr::opaque_("Serializable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Serializable with @debug.Debug::{to_repr}

///|
pub(open) trait IsSerializable {
  fn as_serializable(Self) -> Serializable
}

///|
pub impl IsSerializable for Serializable with fn as_serializable(self) {
  self
}

///|
pub extend Serializable with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for Serializable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Serializable with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Serializable::cast(obj : T) -> Serializable? {
  @JniRuntime.cast(obj.as_jobject())
}
