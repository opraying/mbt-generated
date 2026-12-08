///|
/// A class implements the `Cloneable` interface to indicate to the `java.lang.Object#clone()` method that it is legal for that method to make a field-for-field copy of instances of that
/// Docs: <https://developer.android.com/reference/java/lang/Cloneable>
/// java: java.lang.Cloneable
pub struct Cloneable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Cloneable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Cloneable with fn from_jobject(obj) {
  Cloneable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Cloneable with fn static_class_name() {
  Some(b"java/lang/Cloneable")
}

///|
pub impl Eq for Cloneable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Cloneable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Cloneable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Cloneable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Cloneable with Eq::{equal, not_equal}

///|
pub extend Cloneable with Hash::{hash_combine, hash}

///|
pub extend Cloneable with Show::{output, to_string}

///|
pub impl @debug.Debug for Cloneable with fn to_repr(self) {
  @debug.Repr::opaque_("Cloneable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Cloneable with @debug.Debug::{to_repr}

///|
pub(open) trait IsCloneable {
  fn as_cloneable(Self) -> Cloneable
}

///|
pub impl IsCloneable for Cloneable with fn as_cloneable(self) {
  self
}

///|
pub extend Cloneable with IsCloneable::{as_cloneable}

///|
pub impl IsObject for Cloneable with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Cloneable with IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Cloneable::cast(obj : T) -> Cloneable? {
  @JniRuntime.cast(obj.as_jobject())
}
