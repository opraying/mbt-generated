///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.LoadStoreParameter>
/// java: java.security.KeyStore$LoadStoreParameter
pub struct KeyStore_LoadStoreParameter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyStore_LoadStoreParameter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_LoadStoreParameter with fn from_jobject(
  obj,
) {
  KeyStore_LoadStoreParameter(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_LoadStoreParameter with fn static_class_name() {
  Some(b"java/security/KeyStore$LoadStoreParameter")
}

///|
pub impl Eq for KeyStore_LoadStoreParameter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyStore_LoadStoreParameter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyStore_LoadStoreParameter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyStore_LoadStoreParameter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyStore_LoadStoreParameter with Eq::{equal, not_equal}

///|
pub extend KeyStore_LoadStoreParameter with Hash::{hash_combine, hash}

///|
pub extend KeyStore_LoadStoreParameter with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyStore_LoadStoreParameter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyStore_LoadStoreParameter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyStore_LoadStoreParameter with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyStore_LoadStoreParameter {
  fn as_key_store_load_store_parameter(Self) -> KeyStore_LoadStoreParameter
}

///|
pub impl IsKeyStore_LoadStoreParameter for KeyStore_LoadStoreParameter with fn as_key_store_load_store_parameter(
  self,
) {
  self
}

///|
pub extend KeyStore_LoadStoreParameter with IsKeyStore_LoadStoreParameter::{
  as_key_store_load_store_parameter,
}

///|
pub fn KeyStore_LoadStoreParameter::as_object(
  self : KeyStore_LoadStoreParameter,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_key_store_load_store_parameter__protection_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$LoadStoreParameter", b"getProtectionParameter", b"()Ljava/security/KeyStore$ProtectionParameter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.LoadStoreParameter#getProtectionParameter()>
pub fn KeyStore_LoadStoreParameter::protection_parameter(
  self : KeyStore_LoadStoreParameter,
) -> KeyStore_ProtectionParameter? {
  let value = m_key_store_load_store_parameter__protection_parameter.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(KeyStore_ProtectionParameter::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyStore_LoadStoreParameter::cast(
  obj : T,
) -> KeyStore_LoadStoreParameter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.security.KeyStore$LoadStoreParameter.getProtectionParameter`.
pub fn KeyStore_LoadStoreParameter::implement(
  protection_parameter : () -> KeyStore_ProtectionParameter? raise?,
) -> KeyStore_LoadStoreParameter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"java/security/KeyStore$LoadStoreParameter"],
    (__sig, _args) => {
      if __sig ==
        "getProtectionParameter()Ljava/security/KeyStore$ProtectionParameter;" {
        match protection_parameter() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  KeyStore_LoadStoreParameter::from_jobject(__proxy)
}
