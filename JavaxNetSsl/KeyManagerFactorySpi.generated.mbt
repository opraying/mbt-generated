///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyManagerFactorySpi>
/// java: javax.net.ssl.KeyManagerFactorySpi
pub struct KeyManagerFactorySpi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyManagerFactorySpi with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyManagerFactorySpi with fn from_jobject(
  obj,
) {
  KeyManagerFactorySpi(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyManagerFactorySpi with fn static_class_name() {
  Some(b"javax/net/ssl/KeyManagerFactorySpi")
}

///|
pub impl Eq for KeyManagerFactorySpi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyManagerFactorySpi with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyManagerFactorySpi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyManagerFactorySpi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyManagerFactorySpi with Eq::{equal, not_equal}

///|
pub extend KeyManagerFactorySpi with Hash::{hash_combine, hash}

///|
pub extend KeyManagerFactorySpi with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyManagerFactorySpi with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyManagerFactorySpi",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyManagerFactorySpi with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyManagerFactorySpi {
  fn as_key_manager_factory_spi(Self) -> KeyManagerFactorySpi
}

///|
pub impl IsKeyManagerFactorySpi for KeyManagerFactorySpi with fn as_key_manager_factory_spi(
  self,
) {
  self
}

///|
pub extend KeyManagerFactorySpi with IsKeyManagerFactorySpi::{
  as_key_manager_factory_spi,
}

///|
pub impl @JavaLang.IsObject for KeyManagerFactorySpi with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyManagerFactorySpi with @JavaLang.IsObject::{as_object}

///|
let m_key_manager_factory_spi__engine_get_key_managers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/KeyManagerFactorySpi", b"engineGetKeyManagers", b"()[Ljavax/net/ssl/KeyManager;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyManagerFactorySpi#engineGetKeyManagers()>
pub fn KeyManagerFactorySpi::engine_get_key_managers(
  self : KeyManagerFactorySpi,
) -> @JniRuntime.JObjectArray[KeyManager]? {
  let value = m_key_manager_factory_spi__engine_get_key_managers.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_key_manager_factory_spi__engine_init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/KeyManagerFactorySpi", b"engineInit", b"(Ljavax/net/ssl/ManagerFactoryParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyManagerFactorySpi#engineInit(javax.net.ssl.ManagerFactoryParameters)>
pub fn[T : IsManagerFactoryParameters] KeyManagerFactorySpi::engine_init(
  self : KeyManagerFactorySpi,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  m_key_manager_factory_spi__engine_init.invoke_void_obj(
    self.0,
    arg0.as_manager_factory_parameters().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_key_manager_factory_spi__engine_init_key_store_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/KeyManagerFactorySpi", b"engineInit", b"(Ljava/security/KeyStore;[C)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyManagerFactorySpi#engineInit(java.security.KeyStore,%20char[])>
pub fn[T : @JavaSecurity.IsKeyStore] KeyManagerFactorySpi::engine_init_key_store_array_char(
  self : KeyManagerFactorySpi,
  arg0 : T,
  arg1 : @JniRuntime.JCharArray,
) -> Unit raise @JniRuntime.JniError {
  m_key_manager_factory_spi__engine_init_key_store_array_char.invoke_void_obj_obj(
    self.0,
    arg0.as_key_store().as_jobject(),
    arg1.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_key_manager_factory_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/KeyManagerFactorySpi", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyManagerFactorySpi#KeyManagerFactorySpi()>
pub fn KeyManagerFactorySpi::new() -> KeyManagerFactorySpi {
  let made = m_key_manager_factory_spi__new.invoke_new_0()
  match made {
    Some(obj) => KeyManagerFactorySpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyManagerFactorySpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyManagerFactorySpi::cast(
  obj : T,
) -> KeyManagerFactorySpi? {
  @JniRuntime.cast(obj.as_jobject())
}
