///|
/// Docs: <https://developer.android.com/reference/java/security/NoSuchAlgorithmException>
/// java: java.security.NoSuchAlgorithmException
pub struct NoSuchAlgorithmException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NoSuchAlgorithmException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NoSuchAlgorithmException with fn from_jobject(
  obj,
) {
  NoSuchAlgorithmException(obj)
}

///|
pub impl @JniRuntime.JavaObject for NoSuchAlgorithmException with fn static_class_name() {
  Some(b"java/security/NoSuchAlgorithmException")
}

///|
pub impl Eq for NoSuchAlgorithmException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NoSuchAlgorithmException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NoSuchAlgorithmException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NoSuchAlgorithmException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NoSuchAlgorithmException with Eq::{equal, not_equal}

///|
pub extend NoSuchAlgorithmException with Hash::{hash_combine, hash}

///|
pub extend NoSuchAlgorithmException with Show::{output, to_string}

///|
pub impl @debug.Debug for NoSuchAlgorithmException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NoSuchAlgorithmException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NoSuchAlgorithmException with @debug.Debug::{to_repr}

///|
pub(open) trait IsNoSuchAlgorithmException {
  fn as_no_such_algorithm_exception(Self) -> NoSuchAlgorithmException
}

///|
pub impl IsNoSuchAlgorithmException for NoSuchAlgorithmException with fn as_no_such_algorithm_exception(
  self,
) {
  self
}

///|
pub extend NoSuchAlgorithmException with IsNoSuchAlgorithmException::{
  as_no_such_algorithm_exception,
}

///|
pub fn NoSuchAlgorithmException::as_serializable(
  self : NoSuchAlgorithmException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn NoSuchAlgorithmException::as_exception(
  self : NoSuchAlgorithmException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn NoSuchAlgorithmException::as_object(
  self : NoSuchAlgorithmException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn NoSuchAlgorithmException::as_throwable(
  self : NoSuchAlgorithmException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsGeneralSecurityException for NoSuchAlgorithmException with fn as_general_security_exception(
  self,
) {
  GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend NoSuchAlgorithmException with IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
let m_no_such_algorithm_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/NoSuchAlgorithmException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/NoSuchAlgorithmException#NoSuchAlgorithmException()>
pub fn NoSuchAlgorithmException::new() -> NoSuchAlgorithmException {
  let made = m_no_such_algorithm_exception__new.invoke_new_0()
  match made {
    Some(obj) => NoSuchAlgorithmException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchAlgorithmException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_no_such_algorithm_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/NoSuchAlgorithmException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/NoSuchAlgorithmException#NoSuchAlgorithmException(java.lang.String)>
pub fn NoSuchAlgorithmException::new_string(
  msg : String,
) -> NoSuchAlgorithmException {
  let args = m_no_such_algorithm_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_no_such_algorithm_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_no_such_algorithm_exception__new_string.release_args()
  match made {
    Some(obj) => NoSuchAlgorithmException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchAlgorithmException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_no_such_algorithm_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/NoSuchAlgorithmException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/NoSuchAlgorithmException#NoSuchAlgorithmException(java.lang.String,%20java.lang.Throwable)>
pub fn NoSuchAlgorithmException::new_string_throwable(
  message : String,
  cause : @JniRuntime.JObject,
) -> NoSuchAlgorithmException {
  let args = m_no_such_algorithm_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_jobject()
  args.set_obj(1, held1)
  let made = m_no_such_algorithm_exception__new_string_throwable.invoke_new(
    args,
  )
  args.drop_locals()
  m_no_such_algorithm_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NoSuchAlgorithmException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchAlgorithmException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_no_such_algorithm_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/NoSuchAlgorithmException", b"<init>", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/NoSuchAlgorithmException#NoSuchAlgorithmException(java.lang.Throwable)>
pub fn NoSuchAlgorithmException::new_throwable(
  cause : @JniRuntime.JObject,
) -> NoSuchAlgorithmException {
  let made = m_no_such_algorithm_exception__new_throwable.invoke_new_obj(
    cause.as_jobject(),
  )
  match made {
    Some(obj) => NoSuchAlgorithmException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchAlgorithmException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NoSuchAlgorithmException::cast(
  obj : T,
) -> NoSuchAlgorithmException? {
  @JniRuntime.cast(obj.as_jobject())
}
