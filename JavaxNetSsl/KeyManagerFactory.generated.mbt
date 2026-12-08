///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyManagerFactory>
/// java: javax.net.ssl.KeyManagerFactory
pub struct KeyManagerFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyManagerFactory with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyManagerFactory with fn from_jobject(obj) {
  KeyManagerFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyManagerFactory with fn static_class_name() {
  Some(b"javax/net/ssl/KeyManagerFactory")
}

///|
pub impl Eq for KeyManagerFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyManagerFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyManagerFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyManagerFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyManagerFactory with Eq::{equal, not_equal}

///|
pub extend KeyManagerFactory with Hash::{hash_combine, hash}

///|
pub extend KeyManagerFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyManagerFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyManagerFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyManagerFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyManagerFactory {
  fn as_key_manager_factory(Self) -> KeyManagerFactory
}

///|
pub impl IsKeyManagerFactory for KeyManagerFactory with fn as_key_manager_factory(
  self,
) {
  self
}

///|
pub extend KeyManagerFactory with IsKeyManagerFactory::{as_key_manager_factory}

///|
pub impl @JavaLang.IsObject for KeyManagerFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyManagerFactory with @JavaLang.IsObject::{as_object}

///|
let m_key_manager_factory__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/KeyManagerFactory", b"getAlgorithm", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyManagerFactory#getAlgorithm()>
pub fn KeyManagerFactory::algorithm(self : KeyManagerFactory) -> String? {
  let value = m_key_manager_factory__algorithm.invoke_string_0(self.0)
  value
}

///|
let m_key_manager_factory__default_algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/KeyManagerFactory", b"getDefaultAlgorithm", b"()Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyManagerFactory#getDefaultAlgorithm()>
pub fn KeyManagerFactory::default_algorithm() -> String? {
  let value = m_key_manager_factory__default_algorithm.invoke_static_string_0()
  value
}

///|
let m_key_manager_factory__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/KeyManagerFactory", b"getInstance", b"(Ljava/lang/String;)Ljavax/net/ssl/KeyManagerFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyManagerFactory#getInstance(java.lang.String)>
pub fn KeyManagerFactory::get_instance(
  algorithm : String,
) -> KeyManagerFactory? raise @JniRuntime.JniError {
  let args = m_key_manager_factory__get_instance.borrow_args(1)
  args.set_string(0, algorithm)
  let value = m_key_manager_factory__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_key_manager_factory__get_instance.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyManagerFactory::from_jobject(obj))
  }
}

///|
let m_key_manager_factory__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/KeyManagerFactory", b"getInstance", b"(Ljava/lang/String;Ljava/security/Provider;)Ljavax/net/ssl/KeyManagerFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyManagerFactory#getInstance(java.lang.String,%20java.security.Provider)>
pub fn[T : @JavaSecurity.IsProvider] KeyManagerFactory::get_instance_provider(
  algorithm : String,
  provider : T,
) -> KeyManagerFactory? raise @JniRuntime.JniError {
  let args = m_key_manager_factory__get_instance_provider.borrow_args(2)
  args.set_string(0, algorithm)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let value = m_key_manager_factory__get_instance_provider.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_key_manager_factory__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyManagerFactory::from_jobject(obj))
  }
}

///|
let m_key_manager_factory__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/KeyManagerFactory", b"getInstance", b"(Ljava/lang/String;Ljava/lang/String;)Ljavax/net/ssl/KeyManagerFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyManagerFactory#getInstance(java.lang.String,%20java.lang.String)>
pub fn KeyManagerFactory::get_instance_string(
  algorithm : String,
  provider : String,
) -> KeyManagerFactory? raise @JniRuntime.JniError {
  let args = m_key_manager_factory__get_instance_string.borrow_args(2)
  args.set_string(0, algorithm)
  args.set_string(1, provider)
  let value = m_key_manager_factory__get_instance_string.invoke_static_obj(args)
  args.drop_locals()
  m_key_manager_factory__get_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(KeyManagerFactory::from_jobject(obj))
  }
}

///|
let m_key_manager_factory__init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/KeyManagerFactory", b"init", b"(Ljavax/net/ssl/ManagerFactoryParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyManagerFactory#init(javax.net.ssl.ManagerFactoryParameters)>
pub fn[T : IsManagerFactoryParameters] KeyManagerFactory::init(
  self : KeyManagerFactory,
  spec : T,
) -> Unit raise @JniRuntime.JniError {
  m_key_manager_factory__init.invoke_void_obj(
    self.0,
    spec.as_manager_factory_parameters().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_key_manager_factory__init_key_store_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/KeyManagerFactory", b"init", b"(Ljava/security/KeyStore;[C)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyManagerFactory#init(java.security.KeyStore,%20char[])>
pub fn[T : @JavaSecurity.IsKeyStore] KeyManagerFactory::init_key_store_array_char(
  self : KeyManagerFactory,
  ks : T,
  password : @JniRuntime.JCharArray,
) -> Unit raise @JniRuntime.JniError {
  m_key_manager_factory__init_key_store_array_char.invoke_void_obj_obj(
    self.0,
    ks.as_key_store().as_jobject(),
    password.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_key_manager_factory__key_managers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/KeyManagerFactory", b"getKeyManagers", b"()[Ljavax/net/ssl/KeyManager;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyManagerFactory#getKeyManagers()>
pub fn KeyManagerFactory::key_managers(
  self : KeyManagerFactory,
) -> @JniRuntime.JObjectArray[KeyManager]? {
  let value = m_key_manager_factory__key_managers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_key_manager_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/KeyManagerFactory", b"<init>", b"(Ljavax/net/ssl/KeyManagerFactorySpi;Ljava/security/Provider;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyManagerFactory#KeyManagerFactory(javax.net.ssl.KeyManagerFactorySpi,%20java.security.Provider,%20java.lang.String)>
pub fn[T0 : IsKeyManagerFactorySpi, T1 : @JavaSecurity.IsProvider] KeyManagerFactory::new(
  factory_spi : T0,
  provider : T1,
  algorithm : String,
) -> KeyManagerFactory {
  let args = m_key_manager_factory__new.borrow_args(3)
  let held0 = factory_spi.as_key_manager_factory_spi().as_jobject()
  args.set_obj(0, held0)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, algorithm)
  let made = m_key_manager_factory__new.invoke_new(args)
  args.drop_locals()
  m_key_manager_factory__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => KeyManagerFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyManagerFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_manager_factory__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/KeyManagerFactory", b"getProvider", b"()Ljava/security/Provider;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyManagerFactory#getProvider()>
pub fn KeyManagerFactory::provider(
  self : KeyManagerFactory,
) -> @JavaSecurity.Provider? {
  let value = m_key_manager_factory__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Provider::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyManagerFactory::cast(
  obj : T,
) -> KeyManagerFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
