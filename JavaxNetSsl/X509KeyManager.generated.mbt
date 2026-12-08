///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509KeyManager>
/// java: javax.net.ssl.X509KeyManager
pub struct X509KeyManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for X509KeyManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for X509KeyManager with fn from_jobject(obj) {
  X509KeyManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for X509KeyManager with fn static_class_name() {
  Some(b"javax/net/ssl/X509KeyManager")
}

///|
pub impl Eq for X509KeyManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for X509KeyManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for X509KeyManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend X509KeyManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend X509KeyManager with Eq::{equal, not_equal}

///|
pub extend X509KeyManager with Hash::{hash_combine, hash}

///|
pub extend X509KeyManager with Show::{output, to_string}

///|
pub impl @debug.Debug for X509KeyManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "X509KeyManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend X509KeyManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsX509KeyManager {
  fn as_x509key_manager(Self) -> X509KeyManager
}

///|
pub impl IsX509KeyManager for X509KeyManager with fn as_x509key_manager(self) {
  self
}

///|
pub extend X509KeyManager with IsX509KeyManager::{as_x509key_manager}

///|
pub impl @JavaLang.IsObject for X509KeyManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend X509KeyManager with @JavaLang.IsObject::{as_object}

///|
pub impl IsKeyManager for X509KeyManager with fn as_key_manager(self) {
  KeyManager::from_jobject(self.0)
}

///|
pub extend X509KeyManager with IsKeyManager::{as_key_manager}

///|
let m_x509key_manager__choose_client_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/X509KeyManager", b"chooseClientAlias", b"([Ljava/lang/String;[Ljava/security/Principal;Ljava/net/Socket;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509KeyManager#chooseClientAlias(java.lang.String[],%20java.security.Principal[],%20java.net.Socket)>
pub fn[T : @JavaNet.IsSocket] X509KeyManager::choose_client_alias(
  self : X509KeyManager,
  arg0 : @JniRuntime.JObjectArray[@JavaLang.JString],
  arg1 : @JniRuntime.JObjectArray[@JavaSecurity.Principal],
  arg2 : T,
) -> String? {
  let args = m_x509key_manager__choose_client_alias.borrow_args(3)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_socket().as_jobject()
  args.set_obj(2, held2)
  let value = m_x509key_manager__choose_client_alias.invoke_string(self.0, args)
  m_x509key_manager__choose_client_alias.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_x509key_manager__choose_server_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/X509KeyManager", b"chooseServerAlias", b"(Ljava/lang/String;[Ljava/security/Principal;Ljava/net/Socket;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509KeyManager#chooseServerAlias(java.lang.String,%20java.security.Principal[],%20java.net.Socket)>
pub fn[T : @JavaNet.IsSocket] X509KeyManager::choose_server_alias(
  self : X509KeyManager,
  arg0 : String,
  arg1 : @JniRuntime.JObjectArray[@JavaSecurity.Principal],
  arg2 : T,
) -> String? {
  let args = m_x509key_manager__choose_server_alias.borrow_args(3)
  args.set_string(0, arg0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_socket().as_jobject()
  args.set_obj(2, held2)
  let value = m_x509key_manager__choose_server_alias.invoke_string(self.0, args)
  args.drop_locals()
  m_x509key_manager__choose_server_alias.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_x509key_manager__get_certificate_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/X509KeyManager", b"getCertificateChain", b"(Ljava/lang/String;)[Ljava/security/cert/X509Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509KeyManager#getCertificateChain(java.lang.String)>
pub fn X509KeyManager::get_certificate_chain(
  self : X509KeyManager,
  arg0 : String,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.X509Certificate]? {
  let args = m_x509key_manager__get_certificate_chain.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_x509key_manager__get_certificate_chain.invoke_obj(self.0, args)
  args.drop_locals()
  m_x509key_manager__get_certificate_chain.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_x509key_manager__get_client_aliases : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/X509KeyManager", b"getClientAliases", b"(Ljava/lang/String;[Ljava/security/Principal;)[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509KeyManager#getClientAliases(java.lang.String,%20java.security.Principal[])>
pub fn X509KeyManager::get_client_aliases(
  self : X509KeyManager,
  arg0 : String,
  arg1 : @JniRuntime.JObjectArray[@JavaSecurity.Principal],
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_x509key_manager__get_client_aliases.borrow_args(2)
  args.set_string(0, arg0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  let value = m_x509key_manager__get_client_aliases.invoke_obj(self.0, args)
  args.drop_locals()
  m_x509key_manager__get_client_aliases.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_x509key_manager__get_private_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/X509KeyManager", b"getPrivateKey", b"(Ljava/lang/String;)Ljava/security/PrivateKey;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509KeyManager#getPrivateKey(java.lang.String)>
pub fn X509KeyManager::get_private_key(
  self : X509KeyManager,
  key_str : String,
) -> @JavaSecurity.PrivateKey? {
  let args = m_x509key_manager__get_private_key.borrow_args(1)
  args.set_string(0, key_str)
  let value = m_x509key_manager__get_private_key.invoke_obj(self.0, args)
  args.drop_locals()
  m_x509key_manager__get_private_key.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.PrivateKey::from_jobject(obj))
  }
}

///|
let m_x509key_manager__get_server_aliases : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/X509KeyManager", b"getServerAliases", b"(Ljava/lang/String;[Ljava/security/Principal;)[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509KeyManager#getServerAliases(java.lang.String,%20java.security.Principal[])>
pub fn X509KeyManager::get_server_aliases(
  self : X509KeyManager,
  arg0 : String,
  arg1 : @JniRuntime.JObjectArray[@JavaSecurity.Principal],
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_x509key_manager__get_server_aliases.borrow_args(2)
  args.set_string(0, arg0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  let value = m_x509key_manager__get_server_aliases.invoke_obj(self.0, args)
  args.drop_locals()
  m_x509key_manager__get_server_aliases.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] X509KeyManager::cast(
  obj : T,
) -> X509KeyManager? {
  @JniRuntime.cast(obj.as_jobject())
}
