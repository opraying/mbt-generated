///|
/// Legacy security code; do not use.
/// Docs: <https://developer.android.com/reference/java/lang/RuntimePermission>
/// java: java.lang.RuntimePermission
pub struct RuntimePermission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RuntimePermission with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RuntimePermission with fn from_jobject(obj) {
  RuntimePermission(obj)
}

///|
pub impl @JniRuntime.JavaObject for RuntimePermission with fn static_class_name() {
  Some(b"java/lang/RuntimePermission")
}

///|
pub impl Eq for RuntimePermission with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RuntimePermission with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RuntimePermission with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RuntimePermission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RuntimePermission with Eq::{equal, not_equal}

///|
pub extend RuntimePermission with Hash::{hash_combine, hash}

///|
pub extend RuntimePermission with Show::{output, to_string}

///|
pub impl @debug.Debug for RuntimePermission with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RuntimePermission",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RuntimePermission with @debug.Debug::{to_repr}

///|
pub(open) trait IsRuntimePermission {
  fn as_runtime_permission(Self) -> RuntimePermission
}

///|
pub impl IsRuntimePermission for RuntimePermission with fn as_runtime_permission(
  self,
) {
  self
}

///|
pub extend RuntimePermission with IsRuntimePermission::{as_runtime_permission}

///|
pub fn RuntimePermission::as_serializable(
  self : RuntimePermission,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsObject for RuntimePermission with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend RuntimePermission with IsObject::{as_object}

///|
pub impl @JavaSecurity.IsBasicPermission for RuntimePermission with fn as_basic_permission(
  self,
) {
  @JavaSecurity.BasicPermission::from_jobject(self.0)
}

///|
pub extend RuntimePermission with @JavaSecurity.IsBasicPermission::{
  as_basic_permission,
}

///|
pub impl @JavaSecurity.IsGuard for RuntimePermission with fn as_guard(self) {
  @JavaSecurity.Guard::from_jobject(self.0)
}

///|
pub extend RuntimePermission with @JavaSecurity.IsGuard::{as_guard}

///|
pub impl @JavaSecurity.IsPermission for RuntimePermission with fn as_permission(
  self,
) {
  @JavaSecurity.Permission::from_jobject(self.0)
}

///|
pub extend RuntimePermission with @JavaSecurity.IsPermission::{as_permission}

///|
let m_runtime_permission__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/RuntimePermission", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/RuntimePermission#RuntimePermission(java.lang.String)>
pub fn RuntimePermission::new(name : String) -> RuntimePermission {
  let args = m_runtime_permission__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_runtime_permission__new.invoke_new(args)
  args.drop_locals()
  m_runtime_permission__new.release_args()
  match made {
    Some(obj) => RuntimePermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RuntimePermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_runtime_permission__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/RuntimePermission", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/RuntimePermission#RuntimePermission(java.lang.String,%20java.lang.String)>
pub fn RuntimePermission::new_string(
  name : String,
  actions : String,
) -> RuntimePermission {
  let args = m_runtime_permission__new_string.borrow_args(2)
  args.set_string(0, name)
  args.set_string(1, actions)
  let made = m_runtime_permission__new_string.invoke_new(args)
  args.drop_locals()
  m_runtime_permission__new_string.release_args()
  match made {
    Some(obj) => RuntimePermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RuntimePermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RuntimePermission::cast(
  obj : T,
) -> RuntimePermission? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#implies(java.security.Permission)>
pub fn[T : @JavaSecurity.IsPermission] RuntimePermission::implies(
  self : RuntimePermission,
  p : T,
) -> Bool {
  self.as_basic_permission().implies(p)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#getActions()>
pub fn RuntimePermission::actions(self : RuntimePermission) -> String? {
  self.as_basic_permission().actions()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#getName()>
pub fn RuntimePermission::name(self : RuntimePermission) -> String? {
  self.as_permission().name()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#newPermissionCollection()>
pub fn RuntimePermission::new_permission_collection(
  self : RuntimePermission,
) -> @JavaSecurity.PermissionCollection? {
  self.as_permission().new_permission_collection()
}
