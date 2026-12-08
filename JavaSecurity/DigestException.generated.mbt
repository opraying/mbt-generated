///|
/// Docs: <https://developer.android.com/reference/java/security/DigestException>
/// java: java.security.DigestException
pub struct DigestException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DigestException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DigestException with fn from_jobject(obj) {
  DigestException(obj)
}

///|
pub impl @JniRuntime.JavaObject for DigestException with fn static_class_name() {
  Some(b"java/security/DigestException")
}

///|
pub impl Eq for DigestException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DigestException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DigestException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DigestException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DigestException with Eq::{equal, not_equal}

///|
pub extend DigestException with Hash::{hash_combine, hash}

///|
pub extend DigestException with Show::{output, to_string}

///|
pub impl @debug.Debug for DigestException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DigestException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DigestException with @debug.Debug::{to_repr}

///|
pub(open) trait IsDigestException {
  fn as_digest_exception(Self) -> DigestException
}

///|
pub impl IsDigestException for DigestException with fn as_digest_exception(self) {
  self
}

///|
pub extend DigestException with IsDigestException::{as_digest_exception}

///|
pub fn DigestException::as_serializable(
  self : DigestException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn DigestException::as_exception(
  self : DigestException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn DigestException::as_object(
  self : DigestException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn DigestException::as_throwable(
  self : DigestException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsGeneralSecurityException for DigestException with fn as_general_security_exception(
  self,
) {
  GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend DigestException with IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
let m_digest_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestException#DigestException()>
pub fn DigestException::new() -> DigestException {
  let made = m_digest_exception__new.invoke_new_0()
  match made {
    Some(obj) => DigestException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DigestException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_digest_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestException#DigestException(java.lang.String)>
pub fn DigestException::new_string(msg : String) -> DigestException {
  let args = m_digest_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_digest_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_digest_exception__new_string.release_args()
  match made {
    Some(obj) => DigestException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DigestException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_digest_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestException#DigestException(java.lang.String,%20java.lang.Throwable)>
pub fn DigestException::new_string_throwable(
  message : String,
  cause : @JniRuntime.JObject,
) -> DigestException {
  let args = m_digest_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_jobject()
  args.set_obj(1, held1)
  let made = m_digest_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_digest_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DigestException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DigestException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_digest_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DigestException", b"<init>", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DigestException#DigestException(java.lang.Throwable)>
pub fn DigestException::new_throwable(
  cause : @JniRuntime.JObject,
) -> DigestException {
  let made = m_digest_exception__new_throwable.invoke_new_obj(
    cause.as_jobject(),
  )
  match made {
    Some(obj) => DigestException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DigestException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DigestException::cast(
  obj : T,
) -> DigestException? {
  @JniRuntime.cast(obj.as_jobject())
}
