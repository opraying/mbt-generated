///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/TrustManagerFactory>
/// java: javax.net.ssl.TrustManagerFactory
pub struct TrustManagerFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustManagerFactory with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustManagerFactory with fn from_jobject(
  obj,
) {
  TrustManagerFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustManagerFactory with fn static_class_name() {
  Some(b"javax/net/ssl/TrustManagerFactory")
}

///|
pub impl Eq for TrustManagerFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TrustManagerFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustManagerFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustManagerFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustManagerFactory with Eq::{equal, not_equal}

///|
pub extend TrustManagerFactory with Hash::{hash_combine, hash}

///|
pub extend TrustManagerFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for TrustManagerFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TrustManagerFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustManagerFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsTrustManagerFactory {
  fn as_trust_manager_factory(Self) -> TrustManagerFactory
}

///|
pub impl IsTrustManagerFactory for TrustManagerFactory with fn as_trust_manager_factory(
  self,
) {
  self
}

///|
pub extend TrustManagerFactory with IsTrustManagerFactory::{
  as_trust_manager_factory,
}

///|
pub impl @JavaLang.IsObject for TrustManagerFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustManagerFactory with @JavaLang.IsObject::{as_object}

///|
let m_trust_manager_factory__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/TrustManagerFactory", b"getAlgorithm", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/TrustManagerFactory#getAlgorithm()>
pub fn TrustManagerFactory::algorithm(self : TrustManagerFactory) -> String? {
  let value = m_trust_manager_factory__algorithm.invoke_string_0(self.0)
  value
}

///|
let m_trust_manager_factory__default_algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/TrustManagerFactory", b"getDefaultAlgorithm", b"()Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/TrustManagerFactory#getDefaultAlgorithm()>
pub fn TrustManagerFactory::default_algorithm() -> String? {
  let value = m_trust_manager_factory__default_algorithm.invoke_static_string_0()
  value
}

///|
let m_trust_manager_factory__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/TrustManagerFactory", b"getInstance", b"(Ljava/lang/String;)Ljavax/net/ssl/TrustManagerFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/TrustManagerFactory#getInstance(java.lang.String)>
pub fn TrustManagerFactory::get_instance(
  algorithm : String,
) -> TrustManagerFactory? raise @JniRuntime.JniError {
  let args = m_trust_manager_factory__get_instance.borrow_args(1)
  args.set_string(0, algorithm)
  let value = m_trust_manager_factory__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_trust_manager_factory__get_instance.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(TrustManagerFactory::from_jobject(obj))
  }
}

///|
let m_trust_manager_factory__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/TrustManagerFactory", b"getInstance", b"(Ljava/lang/String;Ljava/security/Provider;)Ljavax/net/ssl/TrustManagerFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/TrustManagerFactory#getInstance(java.lang.String,%20java.security.Provider)>
pub fn[T : @JavaSecurity.IsProvider] TrustManagerFactory::get_instance_provider(
  algorithm : String,
  provider : T,
) -> TrustManagerFactory? raise @JniRuntime.JniError {
  let args = m_trust_manager_factory__get_instance_provider.borrow_args(2)
  args.set_string(0, algorithm)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let value = m_trust_manager_factory__get_instance_provider.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_trust_manager_factory__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(TrustManagerFactory::from_jobject(obj))
  }
}

///|
let m_trust_manager_factory__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/TrustManagerFactory", b"getInstance", b"(Ljava/lang/String;Ljava/lang/String;)Ljavax/net/ssl/TrustManagerFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/TrustManagerFactory#getInstance(java.lang.String,%20java.lang.String)>
pub fn TrustManagerFactory::get_instance_string(
  algorithm : String,
  provider : String,
) -> TrustManagerFactory? raise @JniRuntime.JniError {
  let args = m_trust_manager_factory__get_instance_string.borrow_args(2)
  args.set_string(0, algorithm)
  args.set_string(1, provider)
  let value = m_trust_manager_factory__get_instance_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_trust_manager_factory__get_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(TrustManagerFactory::from_jobject(obj))
  }
}

///|
let m_trust_manager_factory__init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/TrustManagerFactory", b"init", b"(Ljava/security/KeyStore;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/TrustManagerFactory#init(java.security.KeyStore)>
pub fn[T : @JavaSecurity.IsKeyStore] TrustManagerFactory::init(
  self : TrustManagerFactory,
  ks : T,
) -> Unit raise @JniRuntime.JniError {
  m_trust_manager_factory__init.invoke_void_obj(
    self.0,
    ks.as_key_store().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_trust_manager_factory__init_manager_factory_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/TrustManagerFactory", b"init", b"(Ljavax/net/ssl/ManagerFactoryParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/TrustManagerFactory#init(javax.net.ssl.ManagerFactoryParameters)>
pub fn[T : IsManagerFactoryParameters] TrustManagerFactory::init_manager_factory_parameters(
  self : TrustManagerFactory,
  spec : T,
) -> Unit raise @JniRuntime.JniError {
  m_trust_manager_factory__init_manager_factory_parameters.invoke_void_obj(
    self.0,
    spec.as_manager_factory_parameters().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_trust_manager_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/TrustManagerFactory", b"<init>", b"(Ljavax/net/ssl/TrustManagerFactorySpi;Ljava/security/Provider;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/TrustManagerFactory#TrustManagerFactory(javax.net.ssl.TrustManagerFactorySpi,%20java.security.Provider,%20java.lang.String)>
pub fn[T0 : IsTrustManagerFactorySpi, T1 : @JavaSecurity.IsProvider] TrustManagerFactory::new(
  factory_spi : T0,
  provider : T1,
  algorithm : String,
) -> TrustManagerFactory {
  let args = m_trust_manager_factory__new.borrow_args(3)
  let held0 = factory_spi.as_trust_manager_factory_spi().as_jobject()
  args.set_obj(0, held0)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, algorithm)
  let made = m_trust_manager_factory__new.invoke_new(args)
  args.drop_locals()
  m_trust_manager_factory__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TrustManagerFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TrustManagerFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_trust_manager_factory__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/TrustManagerFactory", b"getProvider", b"()Ljava/security/Provider;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/TrustManagerFactory#getProvider()>
pub fn TrustManagerFactory::provider(
  self : TrustManagerFactory,
) -> @JavaSecurity.Provider? {
  let value = m_trust_manager_factory__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Provider::from_jobject(obj))
  }
}

///|
let m_trust_manager_factory__trust_managers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/TrustManagerFactory", b"getTrustManagers", b"()[Ljavax/net/ssl/TrustManager;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/TrustManagerFactory#getTrustManagers()>
pub fn TrustManagerFactory::trust_managers(
  self : TrustManagerFactory,
) -> @JniRuntime.JObjectArray[TrustManager]? {
  let value = m_trust_manager_factory__trust_managers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TrustManagerFactory::cast(
  obj : T,
) -> TrustManagerFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
