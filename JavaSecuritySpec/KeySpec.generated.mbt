///|
/// java: java.security.spec.KeySpec
/// shell: name only
pub struct KeySpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeySpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeySpec with fn from_jobject(obj) {
  KeySpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeySpec with fn static_class_name() {
  Some(b"java/security/spec/KeySpec")
}

///|
pub impl Eq for KeySpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeySpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeySpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeySpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeySpec with Eq::{equal, not_equal}

///|
pub extend KeySpec with Hash::{hash_combine, hash}

///|
pub extend KeySpec with Show::{output, to_string}

///|
pub impl @debug.Debug for KeySpec with fn to_repr(self) {
  @debug.Repr::opaque_("KeySpec", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend KeySpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeySpec {
  fn as_key_spec(Self) -> KeySpec
}

///|
pub impl IsKeySpec for KeySpec with fn as_key_spec(self) {
  self
}

///|
pub extend KeySpec with IsKeySpec::{as_key_spec}
