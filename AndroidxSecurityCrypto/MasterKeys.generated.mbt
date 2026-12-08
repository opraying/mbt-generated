///|
/// Convenient methods to create and obtain master keys in Android Keystore.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKeys>
/// java: androidx.security.crypto.MasterKeys
pub struct MasterKeys(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MasterKeys with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MasterKeys with fn from_jobject(obj) {
  MasterKeys(obj)
}

///|
pub impl @JniRuntime.JavaObject for MasterKeys with fn static_class_name() {
  Some(b"androidx/security/crypto/MasterKeys")
}

///|
pub impl Eq for MasterKeys with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MasterKeys with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MasterKeys with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MasterKeys with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MasterKeys with Eq::{equal, not_equal}

///|
pub extend MasterKeys with Hash::{hash_combine, hash}

///|
pub extend MasterKeys with Show::{output, to_string}

///|
pub impl @debug.Debug for MasterKeys with fn to_repr(self) {
  @debug.Repr::opaque_("MasterKeys", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MasterKeys with @debug.Debug::{to_repr}

///|
pub(open) trait IsMasterKeys {
  fn as_master_keys(Self) -> MasterKeys
}

///|
pub impl IsMasterKeys for MasterKeys with fn as_master_keys(self) {
  self
}

///|
pub extend MasterKeys with IsMasterKeys::{as_master_keys}

///|
pub impl @JavaLang.IsObject for MasterKeys with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MasterKeys with @JavaLang.IsObject::{as_object}

///|
let f_master_keys__aes256_gcm_spec : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/security/crypto/MasterKeys", b"AES256_GCM_SPEC", b"Landroid/security/keystore/KeyGenParameterSpec;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKeys#AES256_GCM_SPEC>
pub fn MasterKeys::get_aes256_gcm_spec() -> @AndroidSecurityKeystore.KeyGenParameterSpec? {
  match f_master_keys__aes256_gcm_spec.get_static_obj() {
    None => None
    Some(obj) =>
      Some(@AndroidSecurityKeystore.KeyGenParameterSpec::from_jobject(obj))
  }
}

///|
let m_master_keys__get_or_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/MasterKeys", b"getOrCreate", b"(Landroid/security/keystore/KeyGenParameterSpec;)Ljava/lang/String;",
  true,
)

///|
/// Creates or gets the master key provided
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKeys#getOrCreate(android.security.keystore.KeyGenParameterSpec)>
pub fn[T : @AndroidSecurityKeystore.IsKeyGenParameterSpec] MasterKeys::get_or_create(
  key_gen_parameter_spec : T,
) -> String raise @JniRuntime.JniError {
  let value = m_master_keys__get_or_create.invoke_static_string_obj(
    key_gen_parameter_spec.as_key_gen_parameter_spec().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MasterKeys::cast(obj : T) -> MasterKeys? {
  @JniRuntime.cast(obj.as_jobject())
}
