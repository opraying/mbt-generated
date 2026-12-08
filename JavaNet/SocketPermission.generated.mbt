///|
/// Docs: <https://developer.android.com/reference/java/net/SocketPermission>
/// java: java.net.SocketPermission
pub struct SocketPermission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SocketPermission with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SocketPermission with fn from_jobject(obj) {
  SocketPermission(obj)
}

///|
pub impl @JniRuntime.JavaObject for SocketPermission with fn static_class_name() {
  Some(b"java/net/SocketPermission")
}

///|
pub impl Eq for SocketPermission with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SocketPermission with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SocketPermission with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SocketPermission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SocketPermission with Eq::{equal, not_equal}

///|
pub extend SocketPermission with Hash::{hash_combine, hash}

///|
pub extend SocketPermission with Show::{output, to_string}

///|
pub impl @debug.Debug for SocketPermission with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SocketPermission",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SocketPermission with @debug.Debug::{to_repr}

///|
pub(open) trait IsSocketPermission {
  fn as_socket_permission(Self) -> SocketPermission
}

///|
pub impl IsSocketPermission for SocketPermission with fn as_socket_permission(
  self,
) {
  self
}

///|
pub extend SocketPermission with IsSocketPermission::{as_socket_permission}

///|
pub impl @JavaIo.IsSerializable for SocketPermission with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SocketPermission with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for SocketPermission with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SocketPermission with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecurity.IsGuard for SocketPermission with fn as_guard(self) {
  @JavaSecurity.Guard::from_jobject(self.0)
}

///|
pub extend SocketPermission with @JavaSecurity.IsGuard::{as_guard}

///|
pub impl @JavaSecurity.IsPermission for SocketPermission with fn as_permission(
  self,
) {
  @JavaSecurity.Permission::from_jobject(self.0)
}

///|
pub extend SocketPermission with @JavaSecurity.IsPermission::{as_permission}

///|
let m_socket_permission__actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketPermission", b"getActions", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketPermission#getActions()>
pub fn SocketPermission::actions(self : SocketPermission) -> String? {
  let value = m_socket_permission__actions.invoke_string_0(self.0)
  value
}

///|
let m_socket_permission__implies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketPermission", b"implies", b"(Ljava/security/Permission;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketPermission#implies(java.security.Permission)>
pub fn[T : @JavaSecurity.IsPermission] SocketPermission::implies(
  self : SocketPermission,
  p : T,
) -> Bool {
  let value = m_socket_permission__implies.invoke_bool_obj(
    self.0,
    p.as_permission().as_jobject(),
  )
  value
}

///|
let m_socket_permission__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketPermission", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketPermission#SocketPermission(java.lang.String,%20java.lang.String)>
pub fn SocketPermission::new(
  host : String,
  action : String,
) -> SocketPermission {
  let args = m_socket_permission__new.borrow_args(2)
  args.set_string(0, host)
  args.set_string(1, action)
  let made = m_socket_permission__new.invoke_new(args)
  args.drop_locals()
  m_socket_permission__new.release_args()
  match made {
    Some(obj) => SocketPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SocketPermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SocketPermission::cast(
  obj : T,
) -> SocketPermission? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#getName()>
pub fn SocketPermission::name(self : SocketPermission) -> String? {
  self.as_permission().name()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#newPermissionCollection()>
pub fn SocketPermission::new_permission_collection(
  self : SocketPermission,
) -> @JavaSecurity.PermissionCollection? {
  self.as_permission().new_permission_collection()
}
