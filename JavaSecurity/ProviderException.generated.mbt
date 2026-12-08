///|
/// Docs: <https://developer.android.com/reference/java/security/ProviderException>
/// java: java.security.ProviderException
pub struct ProviderException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProviderException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProviderException with fn from_jobject(obj) {
  ProviderException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProviderException with fn static_class_name() {
  Some(b"java/security/ProviderException")
}

///|
pub impl Eq for ProviderException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProviderException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProviderException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProviderException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProviderException with Eq::{equal, not_equal}

///|
pub extend ProviderException with Hash::{hash_combine, hash}

///|
pub extend ProviderException with Show::{output, to_string}

///|
pub impl @debug.Debug for ProviderException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProviderException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProviderException with @debug.Debug::{to_repr}

///|
pub(open) trait IsProviderException {
  fn as_provider_exception(Self) -> ProviderException
}

///|
pub impl IsProviderException for ProviderException with fn as_provider_exception(
  self,
) {
  self
}

///|
pub extend ProviderException with IsProviderException::{as_provider_exception}

///|
pub fn ProviderException::as_serializable(
  self : ProviderException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn ProviderException::as_exception(
  self : ProviderException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn ProviderException::as_object(
  self : ProviderException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn ProviderException::as_runtime_exception(
  self : ProviderException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn ProviderException::as_throwable(
  self : ProviderException,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_provider_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/ProviderException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/ProviderException#ProviderException()>
pub fn ProviderException::new() -> ProviderException {
  let made = m_provider_exception__new.invoke_new_0()
  match made {
    Some(obj) => ProviderException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProviderException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_provider_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/ProviderException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/ProviderException#ProviderException(java.lang.String)>
pub fn ProviderException::new_string(s : String) -> ProviderException {
  let args = m_provider_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_provider_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_provider_exception__new_string.release_args()
  match made {
    Some(obj) => ProviderException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProviderException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_provider_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/ProviderException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/ProviderException#ProviderException(java.lang.String,%20java.lang.Throwable)>
pub fn ProviderException::new_string_throwable(
  message : String,
  cause : @JniRuntime.JObject,
) -> ProviderException {
  let args = m_provider_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_jobject()
  args.set_obj(1, held1)
  let made = m_provider_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_provider_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ProviderException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProviderException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_provider_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/ProviderException", b"<init>", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/ProviderException#ProviderException(java.lang.Throwable)>
pub fn ProviderException::new_throwable(
  cause : @JniRuntime.JObject,
) -> ProviderException {
  let made = m_provider_exception__new_throwable.invoke_new_obj(
    cause.as_jobject(),
  )
  match made {
    Some(obj) => ProviderException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProviderException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProviderException::cast(
  obj : T,
) -> ProviderException? {
  @JniRuntime.cast(obj.as_jobject())
}
