///|
/// Docs: <https://developer.android.com/reference/java/net/NetPermission>
/// java: java.net.NetPermission
pub struct NetPermission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NetPermission with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NetPermission with fn from_jobject(obj) {
  NetPermission(obj)
}

///|
pub impl @JniRuntime.JavaObject for NetPermission with fn static_class_name() {
  Some(b"java/net/NetPermission")
}

///|
pub impl Eq for NetPermission with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NetPermission with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NetPermission with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NetPermission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NetPermission with Eq::{equal, not_equal}

///|
pub extend NetPermission with Hash::{hash_combine, hash}

///|
pub extend NetPermission with Show::{output, to_string}

///|
pub impl @debug.Debug for NetPermission with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NetPermission",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NetPermission with @debug.Debug::{to_repr}

///|
pub(open) trait IsNetPermission {
  fn as_net_permission(Self) -> NetPermission
}

///|
pub impl IsNetPermission for NetPermission with fn as_net_permission(self) {
  self
}

///|
pub extend NetPermission with IsNetPermission::{as_net_permission}

///|
pub impl @JavaIo.IsSerializable for NetPermission with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NetPermission with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for NetPermission with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NetPermission with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecurity.IsBasicPermission for NetPermission with fn as_basic_permission(
  self,
) {
  @JavaSecurity.BasicPermission::from_jobject(self.0)
}

///|
pub extend NetPermission with @JavaSecurity.IsBasicPermission::{
  as_basic_permission,
}

///|
pub impl @JavaSecurity.IsGuard for NetPermission with fn as_guard(self) {
  @JavaSecurity.Guard::from_jobject(self.0)
}

///|
pub extend NetPermission with @JavaSecurity.IsGuard::{as_guard}

///|
pub impl @JavaSecurity.IsPermission for NetPermission with fn as_permission(
  self,
) {
  @JavaSecurity.Permission::from_jobject(self.0)
}

///|
pub extend NetPermission with @JavaSecurity.IsPermission::{as_permission}

///|
let m_net_permission__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetPermission", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetPermission#NetPermission(java.lang.String)>
pub fn NetPermission::new(name : String) -> NetPermission {
  let args = m_net_permission__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_net_permission__new.invoke_new(args)
  args.drop_locals()
  m_net_permission__new.release_args()
  match made {
    Some(obj) => NetPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NetPermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_net_permission__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/NetPermission", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/NetPermission#NetPermission(java.lang.String,%20java.lang.String)>
pub fn NetPermission::new_string(
  name : String,
  actions : String,
) -> NetPermission {
  let args = m_net_permission__new_string.borrow_args(2)
  args.set_string(0, name)
  args.set_string(1, actions)
  let made = m_net_permission__new_string.invoke_new(args)
  args.drop_locals()
  m_net_permission__new_string.release_args()
  match made {
    Some(obj) => NetPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NetPermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NetPermission::cast(
  obj : T,
) -> NetPermission? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#implies(java.security.Permission)>
pub fn[T : @JavaSecurity.IsPermission] NetPermission::implies(
  self : NetPermission,
  p : T,
) -> Bool {
  self.as_basic_permission().implies(p)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#getActions()>
pub fn NetPermission::actions(self : NetPermission) -> String? {
  self.as_basic_permission().actions()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#getName()>
pub fn NetPermission::name(self : NetPermission) -> String? {
  self.as_permission().name()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#newPermissionCollection()>
pub fn NetPermission::new_permission_collection(
  self : NetPermission,
) -> @JavaSecurity.PermissionCollection? {
  self.as_permission().new_permission_collection()
}
