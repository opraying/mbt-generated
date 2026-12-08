///|
/// Docs: <https://developer.android.com/reference/java/security/InvalidKeyException>
/// java: java.security.InvalidKeyException
pub struct InvalidKeyException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InvalidKeyException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InvalidKeyException with fn from_jobject(
  obj,
) {
  InvalidKeyException(obj)
}

///|
pub impl @JniRuntime.JavaObject for InvalidKeyException with fn static_class_name() {
  Some(b"java/security/InvalidKeyException")
}

///|
pub impl Eq for InvalidKeyException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InvalidKeyException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InvalidKeyException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InvalidKeyException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InvalidKeyException with Eq::{equal, not_equal}

///|
pub extend InvalidKeyException with Hash::{hash_combine, hash}

///|
pub extend InvalidKeyException with Show::{output, to_string}

///|
pub impl @debug.Debug for InvalidKeyException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InvalidKeyException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InvalidKeyException with @debug.Debug::{to_repr}

///|
pub(open) trait IsInvalidKeyException {
  fn as_invalid_key_exception(Self) -> InvalidKeyException
}

///|
pub impl IsInvalidKeyException for InvalidKeyException with fn as_invalid_key_exception(
  self,
) {
  self
}

///|
pub extend InvalidKeyException with IsInvalidKeyException::{
  as_invalid_key_exception,
}

///|
pub fn InvalidKeyException::as_serializable(
  self : InvalidKeyException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn InvalidKeyException::as_exception(
  self : InvalidKeyException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn InvalidKeyException::as_object(
  self : InvalidKeyException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn InvalidKeyException::as_throwable(
  self : InvalidKeyException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsGeneralSecurityException for InvalidKeyException with fn as_general_security_exception(
  self,
) {
  GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend InvalidKeyException with IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
pub impl IsKeyException for InvalidKeyException with fn as_key_exception(self) {
  KeyException::from_jobject(self.0)
}

///|
pub extend InvalidKeyException with IsKeyException::{as_key_exception}

///|
let m_invalid_key_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/InvalidKeyException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/InvalidKeyException#InvalidKeyException()>
pub fn InvalidKeyException::new() -> InvalidKeyException {
  let made = m_invalid_key_exception__new.invoke_new_0()
  match made {
    Some(obj) => InvalidKeyException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidKeyException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_invalid_key_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/InvalidKeyException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/InvalidKeyException#InvalidKeyException(java.lang.String)>
pub fn InvalidKeyException::new_string(msg : String) -> InvalidKeyException {
  let args = m_invalid_key_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_invalid_key_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_invalid_key_exception__new_string.release_args()
  match made {
    Some(obj) => InvalidKeyException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidKeyException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_invalid_key_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/InvalidKeyException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/InvalidKeyException#InvalidKeyException(java.lang.String,%20java.lang.Throwable)>
pub fn InvalidKeyException::new_string_throwable(
  message : String,
  cause : @JniRuntime.JObject,
) -> InvalidKeyException {
  let args = m_invalid_key_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_jobject()
  args.set_obj(1, held1)
  let made = m_invalid_key_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_invalid_key_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => InvalidKeyException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidKeyException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_invalid_key_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/InvalidKeyException", b"<init>", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/InvalidKeyException#InvalidKeyException(java.lang.Throwable)>
pub fn InvalidKeyException::new_throwable(
  cause : @JniRuntime.JObject,
) -> InvalidKeyException {
  let made = m_invalid_key_exception__new_throwable.invoke_new_obj(
    cause.as_jobject(),
  )
  match made {
    Some(obj) => InvalidKeyException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidKeyException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InvalidKeyException::cast(
  obj : T,
) -> InvalidKeyException? {
  @JniRuntime.cast(obj.as_jobject())
}
