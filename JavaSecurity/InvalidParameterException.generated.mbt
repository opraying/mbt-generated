///|
/// Docs: <https://developer.android.com/reference/java/security/InvalidParameterException>
/// java: java.security.InvalidParameterException
pub struct InvalidParameterException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InvalidParameterException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InvalidParameterException with fn from_jobject(
  obj,
) {
  InvalidParameterException(obj)
}

///|
pub impl @JniRuntime.JavaObject for InvalidParameterException with fn static_class_name() {
  Some(b"java/security/InvalidParameterException")
}

///|
pub impl Eq for InvalidParameterException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InvalidParameterException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InvalidParameterException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InvalidParameterException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InvalidParameterException with Eq::{equal, not_equal}

///|
pub extend InvalidParameterException with Hash::{hash_combine, hash}

///|
pub extend InvalidParameterException with Show::{output, to_string}

///|
pub impl @debug.Debug for InvalidParameterException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InvalidParameterException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InvalidParameterException with @debug.Debug::{to_repr}

///|
pub(open) trait IsInvalidParameterException {
  fn as_invalid_parameter_exception(Self) -> InvalidParameterException
}

///|
pub impl IsInvalidParameterException for InvalidParameterException with fn as_invalid_parameter_exception(
  self,
) {
  self
}

///|
pub extend InvalidParameterException with IsInvalidParameterException::{
  as_invalid_parameter_exception,
}

///|
pub fn InvalidParameterException::as_serializable(
  self : InvalidParameterException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn InvalidParameterException::as_exception(
  self : InvalidParameterException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn InvalidParameterException::as_illegal_argument_exception(
  self : InvalidParameterException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn InvalidParameterException::as_object(
  self : InvalidParameterException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn InvalidParameterException::as_runtime_exception(
  self : InvalidParameterException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn InvalidParameterException::as_throwable(
  self : InvalidParameterException,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_invalid_parameter_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/InvalidParameterException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/InvalidParameterException#InvalidParameterException()>
pub fn InvalidParameterException::new() -> InvalidParameterException {
  let made = m_invalid_parameter_exception__new.invoke_new_0()
  match made {
    Some(obj) => InvalidParameterException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidParameterException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_invalid_parameter_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/InvalidParameterException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/InvalidParameterException#InvalidParameterException(java.lang.String)>
pub fn InvalidParameterException::new_string(
  msg : String,
) -> InvalidParameterException {
  let args = m_invalid_parameter_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_invalid_parameter_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_invalid_parameter_exception__new_string.release_args()
  match made {
    Some(obj) => InvalidParameterException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidParameterException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InvalidParameterException::cast(
  obj : T,
) -> InvalidParameterException? {
  @JniRuntime.cast(obj.as_jobject())
}
