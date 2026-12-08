///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SecretKeyFactory>
/// java: javax.crypto.SecretKeyFactory
pub struct SecretKeyFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SecretKeyFactory with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SecretKeyFactory with fn from_jobject(obj) {
  SecretKeyFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for SecretKeyFactory with fn static_class_name() {
  Some(b"javax/crypto/SecretKeyFactory")
}

///|
pub impl Eq for SecretKeyFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SecretKeyFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SecretKeyFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SecretKeyFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SecretKeyFactory with Eq::{equal, not_equal}

///|
pub extend SecretKeyFactory with Hash::{hash_combine, hash}

///|
pub extend SecretKeyFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for SecretKeyFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SecretKeyFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SecretKeyFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsSecretKeyFactory {
  fn as_secret_key_factory(Self) -> SecretKeyFactory
}

///|
pub impl IsSecretKeyFactory for SecretKeyFactory with fn as_secret_key_factory(
  self,
) {
  self
}

///|
pub extend SecretKeyFactory with IsSecretKeyFactory::{as_secret_key_factory}

///|
pub impl @JavaLang.IsObject for SecretKeyFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SecretKeyFactory with @JavaLang.IsObject::{as_object}

///|
let m_secret_key_factory__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SecretKeyFactory", b"getAlgorithm", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SecretKeyFactory#getAlgorithm()>
pub fn SecretKeyFactory::algorithm(self : SecretKeyFactory) -> String? {
  let value = m_secret_key_factory__algorithm.invoke_string_0(self.0)
  value
}

///|
let m_secret_key_factory__generate_secret : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SecretKeyFactory", b"generateSecret", b"(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SecretKeyFactory#generateSecret(java.security.spec.KeySpec)>
pub fn[T : @JavaSecuritySpec.IsKeySpec] SecretKeyFactory::generate_secret(
  self : SecretKeyFactory,
  key_spec : T,
) -> SecretKey? raise @JniRuntime.JniError {
  let value = m_secret_key_factory__generate_secret.invoke_obj_obj(
    self.0,
    key_spec.as_key_spec().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SecretKey::from_jobject(obj))
  }
}

///|
let m_secret_key_factory__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SecretKeyFactory", b"getInstance", b"(Ljava/lang/String;)Ljavax/crypto/SecretKeyFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SecretKeyFactory#getInstance(java.lang.String)>
pub fn SecretKeyFactory::get_instance(
  algorithm : String,
) -> SecretKeyFactory? raise @JniRuntime.JniError {
  let args = m_secret_key_factory__get_instance.borrow_args(1)
  args.set_string(0, algorithm)
  let value = m_secret_key_factory__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_secret_key_factory__get_instance.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SecretKeyFactory::from_jobject(obj))
  }
}

///|
let m_secret_key_factory__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SecretKeyFactory", b"getInstance", b"(Ljava/lang/String;Ljava/security/Provider;)Ljavax/crypto/SecretKeyFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SecretKeyFactory#getInstance(java.lang.String,%20java.security.Provider)>
pub fn[T : @JavaSecurity.IsProvider] SecretKeyFactory::get_instance_provider(
  algorithm : String,
  provider : T,
) -> SecretKeyFactory? raise @JniRuntime.JniError {
  let args = m_secret_key_factory__get_instance_provider.borrow_args(2)
  args.set_string(0, algorithm)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let value = m_secret_key_factory__get_instance_provider.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_secret_key_factory__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SecretKeyFactory::from_jobject(obj))
  }
}

///|
let m_secret_key_factory__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SecretKeyFactory", b"getInstance", b"(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/SecretKeyFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SecretKeyFactory#getInstance(java.lang.String,%20java.lang.String)>
pub fn SecretKeyFactory::get_instance_string(
  algorithm : String,
  provider : String,
) -> SecretKeyFactory? raise @JniRuntime.JniError {
  let args = m_secret_key_factory__get_instance_string.borrow_args(2)
  args.set_string(0, algorithm)
  args.set_string(1, provider)
  let value = m_secret_key_factory__get_instance_string.invoke_static_obj(args)
  args.drop_locals()
  m_secret_key_factory__get_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SecretKeyFactory::from_jobject(obj))
  }
}

///|
let m_secret_key_factory__get_key_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SecretKeyFactory", b"getKeySpec", b"(Ljavax/crypto/SecretKey;Ljava/lang/Class;)Ljava/security/spec/KeySpec;",
  false,
)

///|
/// signature: (Ljavax/crypto/SecretKey;Ljava/lang/Class<*>;)Ljava/security/spec/KeySpec;
/// Docs: <https://developer.android.com/reference/javax/crypto/SecretKeyFactory#getKeySpec(javax.crypto.SecretKey,%20java.lang.Class)>
pub fn[T0 : IsSecretKey, T1 : @JavaLang.IsClass] SecretKeyFactory::get_key_spec(
  self : SecretKeyFactory,
  key : T0,
  key_spec : T1,
) -> @JavaSecuritySpec.KeySpec? raise @JniRuntime.JniError {
  let value = m_secret_key_factory__get_key_spec.invoke_obj_obj_obj(
    self.0,
    key.as_secret_key().as_jobject(),
    key_spec.as_class().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecuritySpec.KeySpec::from_jobject(obj))
  }
}

///|
let m_secret_key_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SecretKeyFactory", b"<init>", b"(Ljavax/crypto/SecretKeyFactorySpi;Ljava/security/Provider;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SecretKeyFactory#SecretKeyFactory(javax.crypto.SecretKeyFactorySpi,%20java.security.Provider,%20java.lang.String)>
pub fn[T0 : IsSecretKeyFactorySpi, T1 : @JavaSecurity.IsProvider] SecretKeyFactory::new(
  key_fac_spi : T0,
  provider : T1,
  algorithm : String,
) -> SecretKeyFactory {
  let args = m_secret_key_factory__new.borrow_args(3)
  let held0 = key_fac_spi.as_secret_key_factory_spi().as_jobject()
  args.set_obj(0, held0)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, algorithm)
  let made = m_secret_key_factory__new.invoke_new(args)
  args.drop_locals()
  m_secret_key_factory__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SecretKeyFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecretKeyFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_secret_key_factory__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SecretKeyFactory", b"getProvider", b"()Ljava/security/Provider;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SecretKeyFactory#getProvider()>
pub fn SecretKeyFactory::provider(
  self : SecretKeyFactory,
) -> @JavaSecurity.Provider? {
  let value = m_secret_key_factory__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Provider::from_jobject(obj))
  }
}

///|
let m_secret_key_factory__translate_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SecretKeyFactory", b"translateKey", b"(Ljavax/crypto/SecretKey;)Ljavax/crypto/SecretKey;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SecretKeyFactory#translateKey(javax.crypto.SecretKey)>
pub fn[T : IsSecretKey] SecretKeyFactory::translate_key(
  self : SecretKeyFactory,
  key : T,
) -> SecretKey? raise @JniRuntime.JniError {
  let value = m_secret_key_factory__translate_key.invoke_obj_obj(
    self.0,
    key.as_secret_key().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SecretKey::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SecretKeyFactory::cast(
  obj : T,
) -> SecretKeyFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
