///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureException>
/// java: java.security.SignatureException
pub struct SignatureException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SignatureException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SignatureException with fn from_jobject(obj) {
  SignatureException(obj)
}

///|
pub impl @JniRuntime.JavaObject for SignatureException with fn static_class_name() {
  Some(b"java/security/SignatureException")
}

///|
pub impl Eq for SignatureException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SignatureException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SignatureException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SignatureException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SignatureException with Eq::{equal, not_equal}

///|
pub extend SignatureException with Hash::{hash_combine, hash}

///|
pub extend SignatureException with Show::{output, to_string}

///|
pub impl @debug.Debug for SignatureException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SignatureException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SignatureException with @debug.Debug::{to_repr}

///|
pub(open) trait IsSignatureException {
  fn as_signature_exception(Self) -> SignatureException
}

///|
pub impl IsSignatureException for SignatureException with fn as_signature_exception(
  self,
) {
  self
}

///|
pub extend SignatureException with IsSignatureException::{
  as_signature_exception,
}

///|
pub fn SignatureException::as_serializable(
  self : SignatureException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn SignatureException::as_exception(
  self : SignatureException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn SignatureException::as_object(
  self : SignatureException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn SignatureException::as_throwable(
  self : SignatureException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsGeneralSecurityException for SignatureException with fn as_general_security_exception(
  self,
) {
  GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend SignatureException with IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
let m_signature_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureException#SignatureException()>
pub fn SignatureException::new() -> SignatureException {
  let made = m_signature_exception__new.invoke_new_0()
  match made {
    Some(obj) => SignatureException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SignatureException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_signature_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureException#SignatureException(java.lang.String)>
pub fn SignatureException::new_string(msg : String) -> SignatureException {
  let args = m_signature_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_signature_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_signature_exception__new_string.release_args()
  match made {
    Some(obj) => SignatureException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SignatureException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_signature_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureException#SignatureException(java.lang.String,%20java.lang.Throwable)>
pub fn SignatureException::new_string_throwable(
  message : String,
  cause : @JniRuntime.JObject,
) -> SignatureException {
  let args = m_signature_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_jobject()
  args.set_obj(1, held1)
  let made = m_signature_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_signature_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SignatureException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SignatureException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_signature_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureException", b"<init>", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureException#SignatureException(java.lang.Throwable)>
pub fn SignatureException::new_throwable(
  cause : @JniRuntime.JObject,
) -> SignatureException {
  let made = m_signature_exception__new_throwable.invoke_new_obj(
    cause.as_jobject(),
  )
  match made {
    Some(obj) => SignatureException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SignatureException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SignatureException::cast(
  obj : T,
) -> SignatureException? {
  @JniRuntime.cast(obj.as_jobject())
}
