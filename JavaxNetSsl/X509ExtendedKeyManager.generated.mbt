///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509ExtendedKeyManager>
/// java: javax.net.ssl.X509ExtendedKeyManager
pub struct X509ExtendedKeyManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for X509ExtendedKeyManager with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for X509ExtendedKeyManager with fn from_jobject(
  obj,
) {
  X509ExtendedKeyManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for X509ExtendedKeyManager with fn static_class_name() {
  Some(b"javax/net/ssl/X509ExtendedKeyManager")
}

///|
pub impl Eq for X509ExtendedKeyManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for X509ExtendedKeyManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for X509ExtendedKeyManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend X509ExtendedKeyManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend X509ExtendedKeyManager with Eq::{equal, not_equal}

///|
pub extend X509ExtendedKeyManager with Hash::{hash_combine, hash}

///|
pub extend X509ExtendedKeyManager with Show::{output, to_string}

///|
pub impl @debug.Debug for X509ExtendedKeyManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "X509ExtendedKeyManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend X509ExtendedKeyManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsX509ExtendedKeyManager {
  fn as_x509extended_key_manager(Self) -> X509ExtendedKeyManager
}

///|
pub impl IsX509ExtendedKeyManager for X509ExtendedKeyManager with fn as_x509extended_key_manager(
  self,
) {
  self
}

///|
pub extend X509ExtendedKeyManager with IsX509ExtendedKeyManager::{
  as_x509extended_key_manager,
}

///|
pub impl @JavaLang.IsObject for X509ExtendedKeyManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend X509ExtendedKeyManager with @JavaLang.IsObject::{as_object}

///|
pub impl IsKeyManager for X509ExtendedKeyManager with fn as_key_manager(self) {
  KeyManager::from_jobject(self.0)
}

///|
pub extend X509ExtendedKeyManager with IsKeyManager::{as_key_manager}

///|
pub impl IsX509KeyManager for X509ExtendedKeyManager with fn as_x509key_manager(
  self,
) {
  X509KeyManager::from_jobject(self.0)
}

///|
pub extend X509ExtendedKeyManager with IsX509KeyManager::{as_x509key_manager}

///|
let m_x509extended_key_manager__choose_engine_client_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/X509ExtendedKeyManager", b"chooseEngineClientAlias", b"([Ljava/lang/String;[Ljava/security/Principal;Ljavax/net/ssl/SSLEngine;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509ExtendedKeyManager#chooseEngineClientAlias(java.lang.String[],%20java.security.Principal[],%20javax.net.ssl.SSLEngine)>
pub fn[T : IsSSLEngine] X509ExtendedKeyManager::choose_engine_client_alias(
  self : X509ExtendedKeyManager,
  key_type : @JniRuntime.JObjectArray[@JavaLang.JString],
  issuers : @JniRuntime.JObjectArray[@JavaSecurity.Principal],
  engine : T,
) -> String? {
  let args = m_x509extended_key_manager__choose_engine_client_alias.borrow_args(
    3,
  )
  let held0 = key_type.as_jobject()
  args.set_obj(0, held0)
  let held1 = issuers.as_jobject()
  args.set_obj(1, held1)
  let held2 = engine.as_ssl_engine().as_jobject()
  args.set_obj(2, held2)
  let value = m_x509extended_key_manager__choose_engine_client_alias.invoke_string(
    self.0,
    args,
  )
  m_x509extended_key_manager__choose_engine_client_alias.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_x509extended_key_manager__choose_engine_server_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/X509ExtendedKeyManager", b"chooseEngineServerAlias", b"(Ljava/lang/String;[Ljava/security/Principal;Ljavax/net/ssl/SSLEngine;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509ExtendedKeyManager#chooseEngineServerAlias(java.lang.String,%20java.security.Principal[],%20javax.net.ssl.SSLEngine)>
pub fn[T : IsSSLEngine] X509ExtendedKeyManager::choose_engine_server_alias(
  self : X509ExtendedKeyManager,
  key_type : String,
  issuers : @JniRuntime.JObjectArray[@JavaSecurity.Principal],
  engine : T,
) -> String? {
  let args = m_x509extended_key_manager__choose_engine_server_alias.borrow_args(
    3,
  )
  args.set_string(0, key_type)
  let held1 = issuers.as_jobject()
  args.set_obj(1, held1)
  let held2 = engine.as_ssl_engine().as_jobject()
  args.set_obj(2, held2)
  let value = m_x509extended_key_manager__choose_engine_server_alias.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_x509extended_key_manager__choose_engine_server_alias.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_x509extended_key_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/X509ExtendedKeyManager", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509ExtendedKeyManager#X509ExtendedKeyManager()>
pub fn X509ExtendedKeyManager::new() -> X509ExtendedKeyManager {
  let made = m_x509extended_key_manager__new.invoke_new_0()
  match made {
    Some(obj) => X509ExtendedKeyManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      X509ExtendedKeyManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] X509ExtendedKeyManager::cast(
  obj : T,
) -> X509ExtendedKeyManager? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509KeyManager#getClientAliases(java.lang.String,%20java.security.Principal[])>
pub fn X509ExtendedKeyManager::get_client_aliases(
  self : X509ExtendedKeyManager,
  arg0 : String,
  arg1 : @JniRuntime.JObjectArray[@JavaSecurity.Principal],
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_x509key_manager().get_client_aliases(arg0, arg1)
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509KeyManager#chooseClientAlias(java.lang.String[],%20java.security.Principal[],%20java.net.Socket)>
pub fn[T : @JavaNet.IsSocket] X509ExtendedKeyManager::choose_client_alias(
  self : X509ExtendedKeyManager,
  arg0 : @JniRuntime.JObjectArray[@JavaLang.JString],
  arg1 : @JniRuntime.JObjectArray[@JavaSecurity.Principal],
  arg2 : T,
) -> String? {
  self.as_x509key_manager().choose_client_alias(arg0, arg1, arg2)
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509KeyManager#getServerAliases(java.lang.String,%20java.security.Principal[])>
pub fn X509ExtendedKeyManager::get_server_aliases(
  self : X509ExtendedKeyManager,
  arg0 : String,
  arg1 : @JniRuntime.JObjectArray[@JavaSecurity.Principal],
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_x509key_manager().get_server_aliases(arg0, arg1)
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509KeyManager#chooseServerAlias(java.lang.String,%20java.security.Principal[],%20java.net.Socket)>
pub fn[T : @JavaNet.IsSocket] X509ExtendedKeyManager::choose_server_alias(
  self : X509ExtendedKeyManager,
  arg0 : String,
  arg1 : @JniRuntime.JObjectArray[@JavaSecurity.Principal],
  arg2 : T,
) -> String? {
  self.as_x509key_manager().choose_server_alias(arg0, arg1, arg2)
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509KeyManager#getCertificateChain(java.lang.String)>
pub fn X509ExtendedKeyManager::get_certificate_chain(
  self : X509ExtendedKeyManager,
  arg0 : String,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.X509Certificate]? {
  self.as_x509key_manager().get_certificate_chain(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509KeyManager#getPrivateKey(java.lang.String)>
pub fn X509ExtendedKeyManager::get_private_key(
  self : X509ExtendedKeyManager,
  key_str : String,
) -> @JavaSecurity.PrivateKey? {
  self.as_x509key_manager().get_private_key(key_str)
}
