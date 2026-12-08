///|
/// java: java.security.spec.EncodedKeySpec
/// shell: name only
pub struct EncodedKeySpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EncodedKeySpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EncodedKeySpec with fn from_jobject(obj) {
  EncodedKeySpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for EncodedKeySpec with fn static_class_name() {
  Some(b"java/security/spec/EncodedKeySpec")
}

///|
pub impl Eq for EncodedKeySpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EncodedKeySpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EncodedKeySpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EncodedKeySpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EncodedKeySpec with Eq::{equal, not_equal}

///|
pub extend EncodedKeySpec with Hash::{hash_combine, hash}

///|
pub extend EncodedKeySpec with Show::{output, to_string}

///|
pub impl @debug.Debug for EncodedKeySpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EncodedKeySpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EncodedKeySpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsEncodedKeySpec {
  fn as_encoded_key_spec(Self) -> EncodedKeySpec
}

///|
pub impl IsEncodedKeySpec for EncodedKeySpec with fn as_encoded_key_spec(self) {
  self
}

///|
pub extend EncodedKeySpec with IsEncodedKeySpec::{as_encoded_key_spec}

///|
pub impl IsKeySpec for EncodedKeySpec with fn as_key_spec(self) {
  KeySpec::from_jobject(self.0)
}

///|
pub extend EncodedKeySpec with IsKeySpec::{as_key_spec}
