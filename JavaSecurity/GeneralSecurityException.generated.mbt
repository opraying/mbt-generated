///|
/// Docs: <https://developer.android.com/reference/java/security/GeneralSecurityException>
/// java: java.security.GeneralSecurityException
pub struct GeneralSecurityException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GeneralSecurityException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GeneralSecurityException with fn from_jobject(
  obj,
) {
  GeneralSecurityException(obj)
}

///|
pub impl @JniRuntime.JavaObject for GeneralSecurityException with fn static_class_name() {
  Some(b"java/security/GeneralSecurityException")
}

///|
pub impl Eq for GeneralSecurityException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GeneralSecurityException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GeneralSecurityException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GeneralSecurityException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GeneralSecurityException with Eq::{equal, not_equal}

///|
pub extend GeneralSecurityException with Hash::{hash_combine, hash}

///|
pub extend GeneralSecurityException with Show::{output, to_string}

///|
pub impl @debug.Debug for GeneralSecurityException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GeneralSecurityException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GeneralSecurityException with @debug.Debug::{to_repr}

///|
pub(open) trait IsGeneralSecurityException {
  fn as_general_security_exception(Self) -> GeneralSecurityException
}

///|
pub impl IsGeneralSecurityException for GeneralSecurityException with fn as_general_security_exception(
  self,
) {
  self
}

///|
pub extend GeneralSecurityException with IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
pub fn GeneralSecurityException::as_serializable(
  self : GeneralSecurityException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn GeneralSecurityException::as_exception(
  self : GeneralSecurityException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn GeneralSecurityException::as_object(
  self : GeneralSecurityException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn GeneralSecurityException::as_throwable(
  self : GeneralSecurityException,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_general_security_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/GeneralSecurityException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/GeneralSecurityException#GeneralSecurityException()>
pub fn GeneralSecurityException::new() -> GeneralSecurityException {
  let made = m_general_security_exception__new.invoke_new_0()
  match made {
    Some(obj) => GeneralSecurityException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GeneralSecurityException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_general_security_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/GeneralSecurityException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/GeneralSecurityException#GeneralSecurityException(java.lang.String)>
pub fn GeneralSecurityException::new_string(
  msg : String,
) -> GeneralSecurityException {
  let args = m_general_security_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_general_security_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_general_security_exception__new_string.release_args()
  match made {
    Some(obj) => GeneralSecurityException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GeneralSecurityException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_general_security_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/GeneralSecurityException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/GeneralSecurityException#GeneralSecurityException(java.lang.String,%20java.lang.Throwable)>
pub fn GeneralSecurityException::new_string_throwable(
  message : String,
  cause : @JniRuntime.JObject,
) -> GeneralSecurityException {
  let args = m_general_security_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_jobject()
  args.set_obj(1, held1)
  let made = m_general_security_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_general_security_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => GeneralSecurityException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GeneralSecurityException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_general_security_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/GeneralSecurityException", b"<init>", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/GeneralSecurityException#GeneralSecurityException(java.lang.Throwable)>
pub fn GeneralSecurityException::new_throwable(
  cause : @JniRuntime.JObject,
) -> GeneralSecurityException {
  let made = m_general_security_exception__new_throwable.invoke_new_obj(
    cause.as_jobject(),
  )
  match made {
    Some(obj) => GeneralSecurityException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GeneralSecurityException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] GeneralSecurityException::cast(
  obj : T,
) -> GeneralSecurityException? {
  @JniRuntime.cast(obj.as_jobject())
}
