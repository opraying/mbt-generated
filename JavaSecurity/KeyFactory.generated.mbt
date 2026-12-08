///|
/// Docs: <https://developer.android.com/reference/java/security/KeyFactory>
/// java: java.security.KeyFactory
pub struct KeyFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyFactory with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyFactory with fn from_jobject(obj) {
  KeyFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyFactory with fn static_class_name() {
  Some(b"java/security/KeyFactory")
}

///|
pub impl Eq for KeyFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyFactory with Eq::{equal, not_equal}

///|
pub extend KeyFactory with Hash::{hash_combine, hash}

///|
pub extend KeyFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyFactory with fn to_repr(self) {
  @debug.Repr::opaque_("KeyFactory", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend KeyFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyFactory {
  fn as_key_factory(Self) -> KeyFactory
}

///|
pub impl IsKeyFactory for KeyFactory with fn as_key_factory(self) {
  self
}

///|
pub extend KeyFactory with IsKeyFactory::{as_key_factory}

///|
pub fn KeyFactory::as_object(self : KeyFactory) -> @JniRuntime.JObject {
  self.0
}

///|
let m_key_factory__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyFactory", b"getAlgorithm", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyFactory#getAlgorithm()>
pub fn KeyFactory::algorithm(self : KeyFactory) -> String? {
  let value = m_key_factory__algorithm.invoke_string_0(self.0)
  value
}

///|
let m_key_factory__generate_private : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyFactory", b"generatePrivate", b"(Ljava/security/spec/KeySpec;)Ljava/security/PrivateKey;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyFactory#generatePrivate(java.security.spec.KeySpec)>
pub fn[T : @JavaSecuritySpec.IsKeySpec] KeyFactory::generate_private(
  self : KeyFactory,
  key_spec : T,
) -> PrivateKey? raise @JniRuntime.JniError {
  let value = m_key_factory__generate_private.invoke_obj_obj(
    self.0,
    key_spec.as_key_spec().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(PrivateKey::from_jobject(obj))
  }
}

///|
let m_key_factory__generate_public : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyFactory", b"generatePublic", b"(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyFactory#generatePublic(java.security.spec.KeySpec)>
pub fn[T : @JavaSecuritySpec.IsKeySpec] KeyFactory::generate_public(
  self : KeyFactory,
  key_spec : T,
) -> PublicKey? raise @JniRuntime.JniError {
  let value = m_key_factory__generate_public.invoke_obj_obj(
    self.0,
    key_spec.as_key_spec().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(PublicKey::from_jobject(obj))
  }
}

///|
let m_key_factory__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyFactory", b"getInstance", b"(Ljava/lang/String;)Ljava/security/KeyFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyFactory#getInstance(java.lang.String)>
pub fn KeyFactory::get_instance(
  algorithm : String,
) -> KeyFactory? raise @JniRuntime.JniError {
  let args = m_key_factory__get_instance.borrow_args(1)
  args.set_string(0, algorithm)
  let value = m_key_factory__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_key_factory__get_instance.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyFactory::from_jobject(obj))
  }
}

///|
let m_key_factory__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyFactory", b"getInstance", b"(Ljava/lang/String;Ljava/security/Provider;)Ljava/security/KeyFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyFactory#getInstance(java.lang.String,%20java.security.Provider)>
pub fn[T : IsProvider] KeyFactory::get_instance_provider(
  algorithm : String,
  provider : T,
) -> KeyFactory? raise @JniRuntime.JniError {
  let args = m_key_factory__get_instance_provider.borrow_args(2)
  args.set_string(0, algorithm)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let value = m_key_factory__get_instance_provider.invoke_static_obj(args)
  args.drop_locals()
  m_key_factory__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyFactory::from_jobject(obj))
  }
}

///|
let m_key_factory__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyFactory", b"getInstance", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/security/KeyFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyFactory#getInstance(java.lang.String,%20java.lang.String)>
pub fn KeyFactory::get_instance_string(
  algorithm : String,
  provider : String,
) -> KeyFactory? raise @JniRuntime.JniError {
  let args = m_key_factory__get_instance_string.borrow_args(2)
  args.set_string(0, algorithm)
  args.set_string(1, provider)
  let value = m_key_factory__get_instance_string.invoke_static_obj(args)
  args.drop_locals()
  m_key_factory__get_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyFactory::from_jobject(obj))
  }
}

///|
let m_key_factory__get_key_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyFactory", b"getKeySpec", b"(Ljava/security/Key;Ljava/lang/Class;)Ljava/security/spec/KeySpec;",
  false,
)

///|
/// signature: <T::Ljava/security/spec/KeySpec;>(Ljava/security/Key;Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/java/security/KeyFactory#getKeySpec(java.security.Key,%20java.lang.Class)>
pub fn[W : IsKey] KeyFactory::get_key_spec(
  self : KeyFactory,
  key : W,
  key_spec : @JniRuntime.JObject,
) -> @JavaSecuritySpec.KeySpec? raise @JniRuntime.JniError {
  let value = m_key_factory__get_key_spec.invoke_obj_obj_obj(
    self.0,
    key.as_key().as_jobject(),
    key_spec.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecuritySpec.KeySpec::from_jobject(obj))
  }
}

///|
let m_key_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyFactory", b"<init>", b"(Ljava/security/KeyFactorySpi;Ljava/security/Provider;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyFactory#KeyFactory(java.security.KeyFactorySpi,%20java.security.Provider,%20java.lang.String)>
pub fn[T0 : IsKeyFactorySpi, T1 : IsProvider] KeyFactory::new(
  key_fac_spi : T0,
  provider : T1,
  algorithm : String,
) -> KeyFactory {
  let args = m_key_factory__new.borrow_args(3)
  let held0 = key_fac_spi.as_key_factory_spi().as_jobject()
  args.set_obj(0, held0)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, algorithm)
  let made = m_key_factory__new.invoke_new(args)
  args.drop_locals()
  m_key_factory__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => KeyFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_factory__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyFactory", b"getProvider", b"()Ljava/security/Provider;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyFactory#getProvider()>
pub fn KeyFactory::provider(self : KeyFactory) -> Provider? {
  let value = m_key_factory__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Provider::from_jobject(obj))
  }
}

///|
let m_key_factory__translate_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyFactory", b"translateKey", b"(Ljava/security/Key;)Ljava/security/Key;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyFactory#translateKey(java.security.Key)>
pub fn[T : IsKey] KeyFactory::translate_key(
  self : KeyFactory,
  key : T,
) -> Key? raise @JniRuntime.JniError {
  let value = m_key_factory__translate_key.invoke_obj_obj(
    self.0,
    key.as_key().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Key::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyFactory::cast(obj : T) -> KeyFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
