///|
/// The `Void` class is an uninstantiable placeholder class to hold a reference to the `Class` object representing the Java keyword void.
/// Docs: <https://developer.android.com/reference/java/lang/Void>
/// java: java.lang.Void
pub struct Void(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Void with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Void with fn from_jobject(obj) {
  Void(obj)
}

///|
pub impl @JniRuntime.JavaObject for Void with fn static_class_name() {
  Some(b"java/lang/Void")
}

///|
pub impl Eq for Void with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Void with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Void with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Void with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Void with Eq::{equal, not_equal}

///|
pub extend Void with Hash::{hash_combine, hash}

///|
pub extend Void with Show::{output, to_string}

///|
pub impl @debug.Debug for Void with fn to_repr(self) {
  @debug.Repr::opaque_("Void", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Void with @debug.Debug::{to_repr}

///|
pub(open) trait IsVoid {
  fn as_void(Self) -> Void
}

///|
pub impl IsVoid for Void with fn as_void(self) {
  self
}

///|
pub extend Void with IsVoid::{as_void}

///|
pub impl IsObject for Void with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Void with IsObject::{as_object}

///|
let f_void__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Void", b"TYPE", b"Ljava/lang/Class;", true,
)

///|
/// signature: Ljava/lang/Class<Ljava/lang/Void;>;
/// Docs: <https://developer.android.com/reference/java/lang/Void#TYPE>
pub fn Void::get_type() -> Class[@JniRuntime.JObject]? {
  match f_void__type.get_static_obj() {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Void::cast(obj : T) -> Void? {
  @JniRuntime.cast(obj.as_jobject())
}
