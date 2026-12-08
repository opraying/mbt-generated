///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLPermission>
/// java: javax.net.ssl.SSLPermission
pub struct SSLPermission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLPermission with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLPermission with fn from_jobject(obj) {
  SSLPermission(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLPermission with fn static_class_name() {
  Some(b"javax/net/ssl/SSLPermission")
}

///|
pub impl Eq for SSLPermission with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLPermission with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLPermission with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLPermission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLPermission with Eq::{equal, not_equal}

///|
pub extend SSLPermission with Hash::{hash_combine, hash}

///|
pub extend SSLPermission with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLPermission with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SSLPermission",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SSLPermission with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLPermission {
  fn as_ssl_permission(Self) -> SSLPermission
}

///|
pub impl IsSSLPermission for SSLPermission with fn as_ssl_permission(self) {
  self
}

///|
pub extend SSLPermission with IsSSLPermission::{as_ssl_permission}

///|
pub impl @JavaIo.IsSerializable for SSLPermission with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SSLPermission with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for SSLPermission with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLPermission with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecurity.IsBasicPermission for SSLPermission with fn as_basic_permission(
  self,
) {
  @JavaSecurity.BasicPermission::from_jobject(self.0)
}

///|
pub extend SSLPermission with @JavaSecurity.IsBasicPermission::{
  as_basic_permission,
}

///|
pub impl @JavaSecurity.IsGuard for SSLPermission with fn as_guard(self) {
  @JavaSecurity.Guard::from_jobject(self.0)
}

///|
pub extend SSLPermission with @JavaSecurity.IsGuard::{as_guard}

///|
pub impl @JavaSecurity.IsPermission for SSLPermission with fn as_permission(
  self,
) {
  @JavaSecurity.Permission::from_jobject(self.0)
}

///|
pub extend SSLPermission with @JavaSecurity.IsPermission::{as_permission}

///|
let m_ssl_permission__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLPermission", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLPermission#SSLPermission(java.lang.String)>
pub fn SSLPermission::new(name : String) -> SSLPermission {
  let args = m_ssl_permission__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_ssl_permission__new.invoke_new(args)
  args.drop_locals()
  m_ssl_permission__new.release_args()
  match made {
    Some(obj) => SSLPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLPermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ssl_permission__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLPermission", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLPermission#SSLPermission(java.lang.String,%20java.lang.String)>
pub fn SSLPermission::new_string(
  name : String,
  actions : String,
) -> SSLPermission {
  let args = m_ssl_permission__new_string.borrow_args(2)
  args.set_string(0, name)
  args.set_string(1, actions)
  let made = m_ssl_permission__new_string.invoke_new(args)
  args.drop_locals()
  m_ssl_permission__new_string.release_args()
  match made {
    Some(obj) => SSLPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLPermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLPermission::cast(
  obj : T,
) -> SSLPermission? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#implies(java.security.Permission)>
pub fn[T : @JavaSecurity.IsPermission] SSLPermission::implies(
  self : SSLPermission,
  p : T,
) -> Bool {
  self.as_basic_permission().implies(p)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#getActions()>
pub fn SSLPermission::actions(self : SSLPermission) -> String? {
  self.as_basic_permission().actions()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#getName()>
pub fn SSLPermission::name(self : SSLPermission) -> String? {
  self.as_permission().name()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#newPermissionCollection()>
pub fn SSLPermission::new_permission_collection(
  self : SSLPermission,
) -> @JavaSecurity.PermissionCollection? {
  self.as_permission().new_permission_collection()
}
