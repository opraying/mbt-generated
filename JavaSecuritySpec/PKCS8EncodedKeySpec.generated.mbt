///|
/// java: java.security.spec.PKCS8EncodedKeySpec
/// shell: name only
pub struct PKCS8EncodedKeySpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PKCS8EncodedKeySpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PKCS8EncodedKeySpec with fn from_jobject(
  obj,
) {
  PKCS8EncodedKeySpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for PKCS8EncodedKeySpec with fn static_class_name() {
  Some(b"java/security/spec/PKCS8EncodedKeySpec")
}

///|
pub impl Eq for PKCS8EncodedKeySpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PKCS8EncodedKeySpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PKCS8EncodedKeySpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PKCS8EncodedKeySpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PKCS8EncodedKeySpec with Eq::{equal, not_equal}

///|
pub extend PKCS8EncodedKeySpec with Hash::{hash_combine, hash}

///|
pub extend PKCS8EncodedKeySpec with Show::{output, to_string}

///|
pub impl @debug.Debug for PKCS8EncodedKeySpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PKCS8EncodedKeySpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PKCS8EncodedKeySpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsPKCS8EncodedKeySpec {
  fn as_pkcs8encoded_key_spec(Self) -> PKCS8EncodedKeySpec
}

///|
pub impl IsPKCS8EncodedKeySpec for PKCS8EncodedKeySpec with fn as_pkcs8encoded_key_spec(
  self,
) {
  self
}

///|
pub extend PKCS8EncodedKeySpec with IsPKCS8EncodedKeySpec::{
  as_pkcs8encoded_key_spec,
}

///|
pub impl IsEncodedKeySpec for PKCS8EncodedKeySpec with fn as_encoded_key_spec(
  self,
) {
  EncodedKeySpec::from_jobject(self.0)
}

///|
pub extend PKCS8EncodedKeySpec with IsEncodedKeySpec::{as_encoded_key_spec}

///|
pub impl IsKeySpec for PKCS8EncodedKeySpec with fn as_key_spec(self) {
  KeySpec::from_jobject(self.0)
}

///|
pub extend PKCS8EncodedKeySpec with IsKeySpec::{as_key_spec}
