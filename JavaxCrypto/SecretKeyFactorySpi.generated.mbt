///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SecretKeyFactorySpi>
/// java: javax.crypto.SecretKeyFactorySpi
pub struct SecretKeyFactorySpi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SecretKeyFactorySpi with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SecretKeyFactorySpi with fn from_jobject(
  obj,
) {
  SecretKeyFactorySpi(obj)
}

///|
pub impl @JniRuntime.JavaObject for SecretKeyFactorySpi with fn static_class_name() {
  Some(b"javax/crypto/SecretKeyFactorySpi")
}

///|
pub impl Eq for SecretKeyFactorySpi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SecretKeyFactorySpi with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SecretKeyFactorySpi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SecretKeyFactorySpi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SecretKeyFactorySpi with Eq::{equal, not_equal}

///|
pub extend SecretKeyFactorySpi with Hash::{hash_combine, hash}

///|
pub extend SecretKeyFactorySpi with Show::{output, to_string}

///|
pub impl @debug.Debug for SecretKeyFactorySpi with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SecretKeyFactorySpi",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SecretKeyFactorySpi with @debug.Debug::{to_repr}

///|
pub(open) trait IsSecretKeyFactorySpi {
  fn as_secret_key_factory_spi(Self) -> SecretKeyFactorySpi
}

///|
pub impl IsSecretKeyFactorySpi for SecretKeyFactorySpi with fn as_secret_key_factory_spi(
  self,
) {
  self
}

///|
pub extend SecretKeyFactorySpi with IsSecretKeyFactorySpi::{
  as_secret_key_factory_spi,
}

///|
pub impl @JavaLang.IsObject for SecretKeyFactorySpi with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SecretKeyFactorySpi with @JavaLang.IsObject::{as_object}

///|
let m_secret_key_factory_spi__engine_generate_secret : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SecretKeyFactorySpi", b"engineGenerateSecret", b"(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SecretKeyFactorySpi#engineGenerateSecret(java.security.spec.KeySpec)>
pub fn[T : @JavaSecuritySpec.IsKeySpec] SecretKeyFactorySpi::engine_generate_secret(
  self : SecretKeyFactorySpi,
  arg0 : T,
) -> SecretKey? raise @JniRuntime.JniError {
  let value = m_secret_key_factory_spi__engine_generate_secret.invoke_obj_obj(
    self.0,
    arg0.as_key_spec().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SecretKey::from_jobject(obj))
  }
}

///|
let m_secret_key_factory_spi__engine_get_key_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SecretKeyFactorySpi", b"engineGetKeySpec", b"(Ljavax/crypto/SecretKey;Ljava/lang/Class;)Ljava/security/spec/KeySpec;",
  false,
)

///|
/// signature: (Ljavax/crypto/SecretKey;Ljava/lang/Class<*>;)Ljava/security/spec/KeySpec;
/// Docs: <https://developer.android.com/reference/javax/crypto/SecretKeyFactorySpi#engineGetKeySpec(javax.crypto.SecretKey,%20java.lang.Class)>
pub fn[T0 : IsSecretKey, T1 : @JavaLang.IsClass] SecretKeyFactorySpi::engine_get_key_spec(
  self : SecretKeyFactorySpi,
  arg0 : T0,
  arg1 : T1,
) -> @JavaSecuritySpec.KeySpec? raise @JniRuntime.JniError {
  let value = m_secret_key_factory_spi__engine_get_key_spec.invoke_obj_obj_obj(
    self.0,
    arg0.as_secret_key().as_jobject(),
    arg1.as_class().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecuritySpec.KeySpec::from_jobject(obj))
  }
}

///|
let m_secret_key_factory_spi__engine_translate_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SecretKeyFactorySpi", b"engineTranslateKey", b"(Ljavax/crypto/SecretKey;)Ljavax/crypto/SecretKey;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SecretKeyFactorySpi#engineTranslateKey(javax.crypto.SecretKey)>
pub fn[T : IsSecretKey] SecretKeyFactorySpi::engine_translate_key(
  self : SecretKeyFactorySpi,
  arg0 : T,
) -> SecretKey? raise @JniRuntime.JniError {
  let value = m_secret_key_factory_spi__engine_translate_key.invoke_obj_obj(
    self.0,
    arg0.as_secret_key().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SecretKey::from_jobject(obj))
  }
}

///|
let m_secret_key_factory_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SecretKeyFactorySpi", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SecretKeyFactorySpi#SecretKeyFactorySpi()>
pub fn SecretKeyFactorySpi::new() -> SecretKeyFactorySpi {
  let made = m_secret_key_factory_spi__new.invoke_new_0()
  match made {
    Some(obj) => SecretKeyFactorySpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecretKeyFactorySpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SecretKeyFactorySpi::cast(
  obj : T,
) -> SecretKeyFactorySpi? {
  @JniRuntime.cast(obj.as_jobject())
}
