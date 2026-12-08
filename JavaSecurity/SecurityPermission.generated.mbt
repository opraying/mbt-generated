///|
/// Docs: <https://developer.android.com/reference/java/security/SecurityPermission>
/// java: java.security.SecurityPermission
pub struct SecurityPermission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SecurityPermission with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SecurityPermission with fn from_jobject(obj) {
  SecurityPermission(obj)
}

///|
pub impl @JniRuntime.JavaObject for SecurityPermission with fn static_class_name() {
  Some(b"java/security/SecurityPermission")
}

///|
pub impl Eq for SecurityPermission with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SecurityPermission with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SecurityPermission with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SecurityPermission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SecurityPermission with Eq::{equal, not_equal}

///|
pub extend SecurityPermission with Hash::{hash_combine, hash}

///|
pub extend SecurityPermission with Show::{output, to_string}

///|
pub impl @debug.Debug for SecurityPermission with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SecurityPermission",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SecurityPermission with @debug.Debug::{to_repr}

///|
pub(open) trait IsSecurityPermission {
  fn as_security_permission(Self) -> SecurityPermission
}

///|
pub impl IsSecurityPermission for SecurityPermission with fn as_security_permission(
  self,
) {
  self
}

///|
pub extend SecurityPermission with IsSecurityPermission::{
  as_security_permission,
}

///|
pub fn SecurityPermission::as_serializable(
  self : SecurityPermission,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn SecurityPermission::as_object(
  self : SecurityPermission,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsBasicPermission for SecurityPermission with fn as_basic_permission(
  self,
) {
  BasicPermission::from_jobject(self.0)
}

///|
pub extend SecurityPermission with IsBasicPermission::{as_basic_permission}

///|
pub impl IsGuard for SecurityPermission with fn as_guard(self) {
  Guard::from_jobject(self.0)
}

///|
pub extend SecurityPermission with IsGuard::{as_guard}

///|
pub impl IsPermission for SecurityPermission with fn as_permission(self) {
  Permission::from_jobject(self.0)
}

///|
pub extend SecurityPermission with IsPermission::{as_permission}

///|
let m_security_permission__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecurityPermission", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecurityPermission#SecurityPermission(java.lang.String)>
pub fn SecurityPermission::new(name : String) -> SecurityPermission {
  let args = m_security_permission__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_security_permission__new.invoke_new(args)
  args.drop_locals()
  m_security_permission__new.release_args()
  match made {
    Some(obj) => SecurityPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecurityPermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_security_permission__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SecurityPermission", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SecurityPermission#SecurityPermission(java.lang.String,%20java.lang.String)>
pub fn SecurityPermission::new_string(
  name : String,
  actions : String,
) -> SecurityPermission {
  let args = m_security_permission__new_string.borrow_args(2)
  args.set_string(0, name)
  args.set_string(1, actions)
  let made = m_security_permission__new_string.invoke_new(args)
  args.drop_locals()
  m_security_permission__new_string.release_args()
  match made {
    Some(obj) => SecurityPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecurityPermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SecurityPermission::cast(
  obj : T,
) -> SecurityPermission? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#implies(java.security.Permission)>
pub fn[T : IsPermission] SecurityPermission::implies(
  self : SecurityPermission,
  p : T,
) -> Bool {
  self.as_basic_permission().implies(p)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#getActions()>
pub fn SecurityPermission::actions(self : SecurityPermission) -> String? {
  self.as_basic_permission().actions()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#checkGuard(java.lang.Object)>
pub fn SecurityPermission::check_guard(
  self : SecurityPermission,
  object : @JniRuntime.JObject,
) -> Unit {
  self.as_permission().check_guard(object)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#getName()>
pub fn SecurityPermission::name(self : SecurityPermission) -> String? {
  self.as_permission().name()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#newPermissionCollection()>
pub fn SecurityPermission::new_permission_collection(
  self : SecurityPermission,
) -> PermissionCollection? {
  self.as_permission().new_permission_collection()
}
