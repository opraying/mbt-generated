///|
/// Docs: <https://developer.android.com/reference/java/security/InvalidAlgorithmParameterException>
/// java: java.security.InvalidAlgorithmParameterException
pub struct InvalidAlgorithmParameterException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InvalidAlgorithmParameterException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InvalidAlgorithmParameterException with fn from_jobject(
  obj,
) {
  InvalidAlgorithmParameterException(obj)
}

///|
pub impl @JniRuntime.JavaObject for InvalidAlgorithmParameterException with fn static_class_name() {
  Some(b"java/security/InvalidAlgorithmParameterException")
}

///|
pub impl Eq for InvalidAlgorithmParameterException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InvalidAlgorithmParameterException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InvalidAlgorithmParameterException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InvalidAlgorithmParameterException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InvalidAlgorithmParameterException with Eq::{equal, not_equal}

///|
pub extend InvalidAlgorithmParameterException with Hash::{hash_combine, hash}

///|
pub extend InvalidAlgorithmParameterException with Show::{output, to_string}

///|
pub impl @debug.Debug for InvalidAlgorithmParameterException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "InvalidAlgorithmParameterException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InvalidAlgorithmParameterException with @debug.Debug::{to_repr}

///|
pub(open) trait IsInvalidAlgorithmParameterException {
  fn as_invalid_algorithm_parameter_exception(Self) -> InvalidAlgorithmParameterException
}

///|
pub impl IsInvalidAlgorithmParameterException for InvalidAlgorithmParameterException with fn as_invalid_algorithm_parameter_exception(
  self,
) {
  self
}

///|
pub extend InvalidAlgorithmParameterException with IsInvalidAlgorithmParameterException::{
  as_invalid_algorithm_parameter_exception,
}

///|
pub fn InvalidAlgorithmParameterException::as_serializable(
  self : InvalidAlgorithmParameterException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn InvalidAlgorithmParameterException::as_exception(
  self : InvalidAlgorithmParameterException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn InvalidAlgorithmParameterException::as_object(
  self : InvalidAlgorithmParameterException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn InvalidAlgorithmParameterException::as_throwable(
  self : InvalidAlgorithmParameterException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsGeneralSecurityException for InvalidAlgorithmParameterException with fn as_general_security_exception(
  self,
) {
  GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend InvalidAlgorithmParameterException with IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
let m_invalid_algorithm_parameter_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/InvalidAlgorithmParameterException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/InvalidAlgorithmParameterException#InvalidAlgorithmParameterException()>
pub fn InvalidAlgorithmParameterException::new() -> InvalidAlgorithmParameterException {
  let made = m_invalid_algorithm_parameter_exception__new.invoke_new_0()
  match made {
    Some(obj) => InvalidAlgorithmParameterException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidAlgorithmParameterException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_invalid_algorithm_parameter_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/InvalidAlgorithmParameterException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/InvalidAlgorithmParameterException#InvalidAlgorithmParameterException(java.lang.String)>
pub fn InvalidAlgorithmParameterException::new_string(
  msg : String,
) -> InvalidAlgorithmParameterException {
  let args = m_invalid_algorithm_parameter_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_invalid_algorithm_parameter_exception__new_string.invoke_new(
    args,
  )
  args.drop_locals()
  m_invalid_algorithm_parameter_exception__new_string.release_args()
  match made {
    Some(obj) => InvalidAlgorithmParameterException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidAlgorithmParameterException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_invalid_algorithm_parameter_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/InvalidAlgorithmParameterException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/InvalidAlgorithmParameterException#InvalidAlgorithmParameterException(java.lang.String,%20java.lang.Throwable)>
pub fn InvalidAlgorithmParameterException::new_string_throwable(
  message : String,
  cause : @JniRuntime.JObject,
) -> InvalidAlgorithmParameterException {
  let args = m_invalid_algorithm_parameter_exception__new_string_throwable.borrow_args(
    2,
  )
  args.set_string(0, message)
  let held1 = cause.as_jobject()
  args.set_obj(1, held1)
  let made = m_invalid_algorithm_parameter_exception__new_string_throwable.invoke_new(
    args,
  )
  args.drop_locals()
  m_invalid_algorithm_parameter_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => InvalidAlgorithmParameterException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidAlgorithmParameterException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_invalid_algorithm_parameter_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/InvalidAlgorithmParameterException", b"<init>", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/InvalidAlgorithmParameterException#InvalidAlgorithmParameterException(java.lang.Throwable)>
pub fn InvalidAlgorithmParameterException::new_throwable(
  cause : @JniRuntime.JObject,
) -> InvalidAlgorithmParameterException {
  let made = m_invalid_algorithm_parameter_exception__new_throwable.invoke_new_obj(
    cause.as_jobject(),
  )
  match made {
    Some(obj) => InvalidAlgorithmParameterException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidAlgorithmParameterException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InvalidAlgorithmParameterException::cast(
  obj : T,
) -> InvalidAlgorithmParameterException? {
  @JniRuntime.cast(obj.as_jobject())
}
