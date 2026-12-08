///|
/// Docs: <https://developer.android.com/reference/java/security/PrivilegedActionException>
/// java: java.security.PrivilegedActionException
pub struct PrivilegedActionException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrivilegedActionException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrivilegedActionException with fn from_jobject(
  obj,
) {
  PrivilegedActionException(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrivilegedActionException with fn static_class_name() {
  Some(b"java/security/PrivilegedActionException")
}

///|
pub impl Eq for PrivilegedActionException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrivilegedActionException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrivilegedActionException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrivilegedActionException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrivilegedActionException with Eq::{equal, not_equal}

///|
pub extend PrivilegedActionException with Hash::{hash_combine, hash}

///|
pub extend PrivilegedActionException with Show::{output, to_string}

///|
pub impl @debug.Debug for PrivilegedActionException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrivilegedActionException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrivilegedActionException with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrivilegedActionException {
  fn as_privileged_action_exception(Self) -> PrivilegedActionException
}

///|
pub impl IsPrivilegedActionException for PrivilegedActionException with fn as_privileged_action_exception(
  self,
) {
  self
}

///|
pub extend PrivilegedActionException with IsPrivilegedActionException::{
  as_privileged_action_exception,
}

///|
pub fn PrivilegedActionException::as_serializable(
  self : PrivilegedActionException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn PrivilegedActionException::as_exception(
  self : PrivilegedActionException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn PrivilegedActionException::as_object(
  self : PrivilegedActionException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn PrivilegedActionException::as_throwable(
  self : PrivilegedActionException,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_privileged_action_exception__cause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PrivilegedActionException", b"getCause", b"()Ljava/lang/Throwable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PrivilegedActionException#getCause()>
pub fn PrivilegedActionException::cause(
  self : PrivilegedActionException,
) -> @JniRuntime.JObject? {
  let value = m_privileged_action_exception__cause.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_privileged_action_exception__exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PrivilegedActionException", b"getException", b"()Ljava/lang/Exception;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PrivilegedActionException#getException()>
pub fn PrivilegedActionException::exception(
  self : PrivilegedActionException,
) -> @JniRuntime.JObject? {
  let value = m_privileged_action_exception__exception.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_privileged_action_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PrivilegedActionException", b"<init>", b"(Ljava/lang/Exception;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PrivilegedActionException#PrivilegedActionException(java.lang.Exception)>
pub fn PrivilegedActionException::new(
  exception : @JniRuntime.JObject,
) -> PrivilegedActionException {
  let made = m_privileged_action_exception__new.invoke_new_obj(
    exception.as_jobject(),
  )
  match made {
    Some(obj) => PrivilegedActionException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrivilegedActionException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_privileged_action_exception__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PrivilegedActionException", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PrivilegedActionException#toString()>
pub fn PrivilegedActionException::to_string_(
  self : PrivilegedActionException,
) -> String? {
  let value = m_privileged_action_exception__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PrivilegedActionException::cast(
  obj : T,
) -> PrivilegedActionException? {
  @JniRuntime.cast(obj.as_jobject())
}
