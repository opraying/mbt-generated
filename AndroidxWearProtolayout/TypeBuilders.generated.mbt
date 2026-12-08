///|
/// Builders for extensible primitive types used by layout elements.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders>
/// java: androidx.wear.protolayout.TypeBuilders
pub struct TypeBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypeBuilders with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders with fn from_jobject(obj) {
  TypeBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TypeBuilders")
}

///|
pub impl Eq for TypeBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypeBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypeBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypeBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypeBuilders with Eq::{equal, not_equal}

///|
pub extend TypeBuilders with Hash::{hash_combine, hash}

///|
pub extend TypeBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for TypeBuilders with fn to_repr(self) {
  @debug.Repr::opaque_("TypeBuilders", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TypeBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeBuilders {
  fn as_type_builders(Self) -> TypeBuilders
}

///|
pub impl IsTypeBuilders for TypeBuilders with fn as_type_builders(self) {
  self
}

///|
pub extend TypeBuilders with IsTypeBuilders::{as_type_builders}

///|
pub impl @JavaLang.IsObject for TypeBuilders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypeBuilders with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] TypeBuilders::cast(obj : T) -> TypeBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
