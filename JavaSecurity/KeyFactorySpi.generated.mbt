///|
/// Docs: <https://developer.android.com/reference/java/security/KeyFactorySpi>
/// java: java.security.KeyFactorySpi
pub struct KeyFactorySpi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyFactorySpi with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyFactorySpi with fn from_jobject(obj) {
  KeyFactorySpi(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyFactorySpi with fn static_class_name() {
  Some(b"java/security/KeyFactorySpi")
}

///|
pub impl Eq for KeyFactorySpi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyFactorySpi with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyFactorySpi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyFactorySpi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyFactorySpi with Eq::{equal, not_equal}

///|
pub extend KeyFactorySpi with Hash::{hash_combine, hash}

///|
pub extend KeyFactorySpi with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyFactorySpi with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyFactorySpi",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyFactorySpi with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyFactorySpi {
  fn as_key_factory_spi(Self) -> KeyFactorySpi
}

///|
pub impl IsKeyFactorySpi for KeyFactorySpi with fn as_key_factory_spi(self) {
  self
}

///|
pub extend KeyFactorySpi with IsKeyFactorySpi::{as_key_factory_spi}

///|
pub fn KeyFactorySpi::as_object(self : KeyFactorySpi) -> @JniRuntime.JObject {
  self.0
}

///|
let m_key_factory_spi__engine_generate_private : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyFactorySpi", b"engineGeneratePrivate", b"(Ljava/security/spec/KeySpec;)Ljava/security/PrivateKey;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyFactorySpi#engineGeneratePrivate(java.security.spec.KeySpec)>
pub fn[T : @JavaSecuritySpec.IsKeySpec] KeyFactorySpi::engine_generate_private(
  self : KeyFactorySpi,
  arg0 : T,
) -> PrivateKey? raise @JniRuntime.JniError {
  let value = m_key_factory_spi__engine_generate_private.invoke_obj_obj(
    self.0,
    arg0.as_key_spec().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(PrivateKey::from_jobject(obj))
  }
}

///|
let m_key_factory_spi__engine_generate_public : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyFactorySpi", b"engineGeneratePublic", b"(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyFactorySpi#engineGeneratePublic(java.security.spec.KeySpec)>
pub fn[T : @JavaSecuritySpec.IsKeySpec] KeyFactorySpi::engine_generate_public(
  self : KeyFactorySpi,
  arg0 : T,
) -> PublicKey? raise @JniRuntime.JniError {
  let value = m_key_factory_spi__engine_generate_public.invoke_obj_obj(
    self.0,
    arg0.as_key_spec().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(PublicKey::from_jobject(obj))
  }
}

///|
let m_key_factory_spi__engine_get_key_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyFactorySpi", b"engineGetKeySpec", b"(Ljava/security/Key;Ljava/lang/Class;)Ljava/security/spec/KeySpec;",
  false,
)

///|
/// signature: <T::Ljava/security/spec/KeySpec;>(Ljava/security/Key;Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/java/security/KeyFactorySpi#engineGetKeySpec(java.security.Key,%20java.lang.Class)>
pub fn[W : IsKey] KeyFactorySpi::engine_get_key_spec(
  self : KeyFactorySpi,
  arg0 : W,
  arg1 : @JniRuntime.JObject,
) -> @JavaSecuritySpec.KeySpec? raise @JniRuntime.JniError {
  let value = m_key_factory_spi__engine_get_key_spec.invoke_obj_obj_obj(
    self.0,
    arg0.as_key().as_jobject(),
    arg1.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecuritySpec.KeySpec::from_jobject(obj))
  }
}

///|
let m_key_factory_spi__engine_translate_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyFactorySpi", b"engineTranslateKey", b"(Ljava/security/Key;)Ljava/security/Key;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyFactorySpi#engineTranslateKey(java.security.Key)>
pub fn[T : IsKey] KeyFactorySpi::engine_translate_key(
  self : KeyFactorySpi,
  arg0 : T,
) -> Key? raise @JniRuntime.JniError {
  let value = m_key_factory_spi__engine_translate_key.invoke_obj_obj(
    self.0,
    arg0.as_key().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Key::from_jobject(obj))
  }
}

///|
let m_key_factory_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyFactorySpi", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyFactorySpi#KeyFactorySpi()>
pub fn KeyFactorySpi::new() -> KeyFactorySpi {
  let made = m_key_factory_spi__new.invoke_new_0()
  match made {
    Some(obj) => KeyFactorySpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyFactorySpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyFactorySpi::cast(
  obj : T,
) -> KeyFactorySpi? {
  @JniRuntime.cast(obj.as_jobject())
}
