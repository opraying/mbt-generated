///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/TrustManagerFactorySpi>
/// java: javax.net.ssl.TrustManagerFactorySpi
pub struct TrustManagerFactorySpi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustManagerFactorySpi with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustManagerFactorySpi with fn from_jobject(
  obj,
) {
  TrustManagerFactorySpi(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustManagerFactorySpi with fn static_class_name() {
  Some(b"javax/net/ssl/TrustManagerFactorySpi")
}

///|
pub impl Eq for TrustManagerFactorySpi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TrustManagerFactorySpi with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustManagerFactorySpi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustManagerFactorySpi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustManagerFactorySpi with Eq::{equal, not_equal}

///|
pub extend TrustManagerFactorySpi with Hash::{hash_combine, hash}

///|
pub extend TrustManagerFactorySpi with Show::{output, to_string}

///|
pub impl @debug.Debug for TrustManagerFactorySpi with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TrustManagerFactorySpi",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustManagerFactorySpi with @debug.Debug::{to_repr}

///|
pub(open) trait IsTrustManagerFactorySpi {
  fn as_trust_manager_factory_spi(Self) -> TrustManagerFactorySpi
}

///|
pub impl IsTrustManagerFactorySpi for TrustManagerFactorySpi with fn as_trust_manager_factory_spi(
  self,
) {
  self
}

///|
pub extend TrustManagerFactorySpi with IsTrustManagerFactorySpi::{
  as_trust_manager_factory_spi,
}

///|
pub impl @JavaLang.IsObject for TrustManagerFactorySpi with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustManagerFactorySpi with @JavaLang.IsObject::{as_object}

///|
let m_trust_manager_factory_spi__engine_get_trust_managers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/TrustManagerFactorySpi", b"engineGetTrustManagers", b"()[Ljavax/net/ssl/TrustManager;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/TrustManagerFactorySpi#engineGetTrustManagers()>
pub fn TrustManagerFactorySpi::engine_get_trust_managers(
  self : TrustManagerFactorySpi,
) -> @JniRuntime.JObjectArray[TrustManager]? {
  let value = m_trust_manager_factory_spi__engine_get_trust_managers.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_trust_manager_factory_spi__engine_init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/TrustManagerFactorySpi", b"engineInit", b"(Ljava/security/KeyStore;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/TrustManagerFactorySpi#engineInit(java.security.KeyStore)>
pub fn[T : @JavaSecurity.IsKeyStore] TrustManagerFactorySpi::engine_init(
  self : TrustManagerFactorySpi,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  m_trust_manager_factory_spi__engine_init.invoke_void_obj(
    self.0,
    arg0.as_key_store().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_trust_manager_factory_spi__engine_init_manager_factory_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/TrustManagerFactorySpi", b"engineInit", b"(Ljavax/net/ssl/ManagerFactoryParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/TrustManagerFactorySpi#engineInit(javax.net.ssl.ManagerFactoryParameters)>
pub fn[T : IsManagerFactoryParameters] TrustManagerFactorySpi::engine_init_manager_factory_parameters(
  self : TrustManagerFactorySpi,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  m_trust_manager_factory_spi__engine_init_manager_factory_parameters.invoke_void_obj(
    self.0,
    arg0.as_manager_factory_parameters().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_trust_manager_factory_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/TrustManagerFactorySpi", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/TrustManagerFactorySpi#TrustManagerFactorySpi()>
pub fn TrustManagerFactorySpi::new() -> TrustManagerFactorySpi {
  let made = m_trust_manager_factory_spi__new.invoke_new_0()
  match made {
    Some(obj) => TrustManagerFactorySpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TrustManagerFactorySpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TrustManagerFactorySpi::cast(
  obj : T,
) -> TrustManagerFactorySpi? {
  @JniRuntime.cast(obj.as_jobject())
}
