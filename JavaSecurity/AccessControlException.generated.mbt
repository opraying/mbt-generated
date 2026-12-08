///|
/// Docs: <https://developer.android.com/reference/java/security/AccessControlException>
/// java: java.security.AccessControlException
pub struct AccessControlException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessControlException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessControlException with fn from_jobject(
  obj,
) {
  AccessControlException(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessControlException with fn static_class_name() {
  Some(b"java/security/AccessControlException")
}

///|
pub impl Eq for AccessControlException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccessControlException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessControlException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessControlException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessControlException with Eq::{equal, not_equal}

///|
pub extend AccessControlException with Hash::{hash_combine, hash}

///|
pub extend AccessControlException with Show::{output, to_string}

///|
pub impl @debug.Debug for AccessControlException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AccessControlException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessControlException with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessControlException {
  fn as_access_control_exception(Self) -> AccessControlException
}

///|
pub impl IsAccessControlException for AccessControlException with fn as_access_control_exception(
  self,
) {
  self
}

///|
pub extend AccessControlException with IsAccessControlException::{
  as_access_control_exception,
}

///|
pub fn AccessControlException::as_serializable(
  self : AccessControlException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn AccessControlException::as_exception(
  self : AccessControlException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn AccessControlException::as_object(
  self : AccessControlException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn AccessControlException::as_runtime_exception(
  self : AccessControlException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn AccessControlException::as_security_exception(
  self : AccessControlException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn AccessControlException::as_throwable(
  self : AccessControlException,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_access_control_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AccessControlException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AccessControlException#AccessControlException(java.lang.String)>
pub fn AccessControlException::new(s : String) -> AccessControlException {
  let args = m_access_control_exception__new.borrow_args(1)
  args.set_string(0, s)
  let made = m_access_control_exception__new.invoke_new(args)
  args.drop_locals()
  m_access_control_exception__new.release_args()
  match made {
    Some(obj) => AccessControlException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessControlException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_access_control_exception__new_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AccessControlException", b"<init>", b"(Ljava/lang/String;Ljava/security/Permission;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AccessControlException#AccessControlException(java.lang.String,%20java.security.Permission)>
pub fn[T : IsPermission] AccessControlException::new_permission(
  s : String,
  p : T,
) -> AccessControlException {
  let args = m_access_control_exception__new_permission.borrow_args(2)
  args.set_string(0, s)
  let held1 = p.as_permission().as_jobject()
  args.set_obj(1, held1)
  let made = m_access_control_exception__new_permission.invoke_new(args)
  args.drop_locals()
  m_access_control_exception__new_permission.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AccessControlException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessControlException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_access_control_exception__permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AccessControlException", b"getPermission", b"()Ljava/security/Permission;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AccessControlException#getPermission()>
pub fn AccessControlException::permission(
  self : AccessControlException,
) -> Permission? {
  let value = m_access_control_exception__permission.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Permission::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessControlException::cast(
  obj : T,
) -> AccessControlException? {
  @JniRuntime.cast(obj.as_jobject())
}
