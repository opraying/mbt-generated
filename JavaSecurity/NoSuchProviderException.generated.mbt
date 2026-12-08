///|
/// Docs: <https://developer.android.com/reference/java/security/NoSuchProviderException>
/// java: java.security.NoSuchProviderException
pub struct NoSuchProviderException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NoSuchProviderException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NoSuchProviderException with fn from_jobject(
  obj,
) {
  NoSuchProviderException(obj)
}

///|
pub impl @JniRuntime.JavaObject for NoSuchProviderException with fn static_class_name() {
  Some(b"java/security/NoSuchProviderException")
}

///|
pub impl Eq for NoSuchProviderException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NoSuchProviderException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NoSuchProviderException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NoSuchProviderException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NoSuchProviderException with Eq::{equal, not_equal}

///|
pub extend NoSuchProviderException with Hash::{hash_combine, hash}

///|
pub extend NoSuchProviderException with Show::{output, to_string}

///|
pub impl @debug.Debug for NoSuchProviderException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NoSuchProviderException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NoSuchProviderException with @debug.Debug::{to_repr}

///|
pub(open) trait IsNoSuchProviderException {
  fn as_no_such_provider_exception(Self) -> NoSuchProviderException
}

///|
pub impl IsNoSuchProviderException for NoSuchProviderException with fn as_no_such_provider_exception(
  self,
) {
  self
}

///|
pub extend NoSuchProviderException with IsNoSuchProviderException::{
  as_no_such_provider_exception,
}

///|
pub fn NoSuchProviderException::as_serializable(
  self : NoSuchProviderException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn NoSuchProviderException::as_exception(
  self : NoSuchProviderException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn NoSuchProviderException::as_object(
  self : NoSuchProviderException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn NoSuchProviderException::as_throwable(
  self : NoSuchProviderException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsGeneralSecurityException for NoSuchProviderException with fn as_general_security_exception(
  self,
) {
  GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend NoSuchProviderException with IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
let m_no_such_provider_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/NoSuchProviderException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/NoSuchProviderException#NoSuchProviderException()>
pub fn NoSuchProviderException::new() -> NoSuchProviderException {
  let made = m_no_such_provider_exception__new.invoke_new_0()
  match made {
    Some(obj) => NoSuchProviderException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchProviderException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_no_such_provider_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/NoSuchProviderException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/NoSuchProviderException#NoSuchProviderException(java.lang.String)>
pub fn NoSuchProviderException::new_string(
  msg : String,
) -> NoSuchProviderException {
  let args = m_no_such_provider_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_no_such_provider_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_no_such_provider_exception__new_string.release_args()
  match made {
    Some(obj) => NoSuchProviderException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchProviderException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NoSuchProviderException::cast(
  obj : T,
) -> NoSuchProviderException? {
  @JniRuntime.cast(obj.as_jobject())
}
