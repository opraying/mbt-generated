///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.ProtectionParameter>
/// java: java.security.KeyStore$ProtectionParameter
pub struct KeyStore_ProtectionParameter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyStore_ProtectionParameter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_ProtectionParameter with fn from_jobject(
  obj,
) {
  KeyStore_ProtectionParameter(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_ProtectionParameter with fn static_class_name() {
  Some(b"java/security/KeyStore$ProtectionParameter")
}

///|
pub impl Eq for KeyStore_ProtectionParameter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyStore_ProtectionParameter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyStore_ProtectionParameter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyStore_ProtectionParameter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyStore_ProtectionParameter with Eq::{equal, not_equal}

///|
pub extend KeyStore_ProtectionParameter with Hash::{hash_combine, hash}

///|
pub extend KeyStore_ProtectionParameter with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyStore_ProtectionParameter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyStore_ProtectionParameter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyStore_ProtectionParameter with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyStore_ProtectionParameter {
  fn as_key_store_protection_parameter(Self) -> KeyStore_ProtectionParameter
}

///|
pub impl IsKeyStore_ProtectionParameter for KeyStore_ProtectionParameter with fn as_key_store_protection_parameter(
  self,
) {
  self
}

///|
pub extend KeyStore_ProtectionParameter with IsKeyStore_ProtectionParameter::{
  as_key_store_protection_parameter,
}

///|
pub fn KeyStore_ProtectionParameter::as_object(
  self : KeyStore_ProtectionParameter,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyStore_ProtectionParameter::cast(
  obj : T,
) -> KeyStore_ProtectionParameter? {
  @JniRuntime.cast(obj.as_jobject())
}
