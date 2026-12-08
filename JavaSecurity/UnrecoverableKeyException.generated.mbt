///|
/// Docs: <https://developer.android.com/reference/java/security/UnrecoverableKeyException>
/// java: java.security.UnrecoverableKeyException
pub struct UnrecoverableKeyException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnrecoverableKeyException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnrecoverableKeyException with fn from_jobject(
  obj,
) {
  UnrecoverableKeyException(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnrecoverableKeyException with fn static_class_name() {
  Some(b"java/security/UnrecoverableKeyException")
}

///|
pub impl Eq for UnrecoverableKeyException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnrecoverableKeyException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnrecoverableKeyException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnrecoverableKeyException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnrecoverableKeyException with Eq::{equal, not_equal}

///|
pub extend UnrecoverableKeyException with Hash::{hash_combine, hash}

///|
pub extend UnrecoverableKeyException with Show::{output, to_string}

///|
pub impl @debug.Debug for UnrecoverableKeyException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnrecoverableKeyException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnrecoverableKeyException with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnrecoverableKeyException {
  fn as_unrecoverable_key_exception(Self) -> UnrecoverableKeyException
}

///|
pub impl IsUnrecoverableKeyException for UnrecoverableKeyException with fn as_unrecoverable_key_exception(
  self,
) {
  self
}

///|
pub extend UnrecoverableKeyException with IsUnrecoverableKeyException::{
  as_unrecoverable_key_exception,
}

///|
pub fn UnrecoverableKeyException::as_serializable(
  self : UnrecoverableKeyException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn UnrecoverableKeyException::as_exception(
  self : UnrecoverableKeyException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn UnrecoverableKeyException::as_object(
  self : UnrecoverableKeyException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn UnrecoverableKeyException::as_throwable(
  self : UnrecoverableKeyException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsGeneralSecurityException for UnrecoverableKeyException with fn as_general_security_exception(
  self,
) {
  GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend UnrecoverableKeyException with IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
pub impl IsUnrecoverableEntryException for UnrecoverableKeyException with fn as_unrecoverable_entry_exception(
  self,
) {
  UnrecoverableEntryException::from_jobject(self.0)
}

///|
pub extend UnrecoverableKeyException with IsUnrecoverableEntryException::{
  as_unrecoverable_entry_exception,
}

///|
let m_unrecoverable_key_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/UnrecoverableKeyException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/UnrecoverableKeyException#UnrecoverableKeyException()>
pub fn UnrecoverableKeyException::new() -> UnrecoverableKeyException {
  let made = m_unrecoverable_key_exception__new.invoke_new_0()
  match made {
    Some(obj) => UnrecoverableKeyException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnrecoverableKeyException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unrecoverable_key_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/UnrecoverableKeyException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/UnrecoverableKeyException#UnrecoverableKeyException(java.lang.String)>
pub fn UnrecoverableKeyException::new_string(
  msg : String,
) -> UnrecoverableKeyException {
  let args = m_unrecoverable_key_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_unrecoverable_key_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_unrecoverable_key_exception__new_string.release_args()
  match made {
    Some(obj) => UnrecoverableKeyException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnrecoverableKeyException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UnrecoverableKeyException::cast(
  obj : T,
) -> UnrecoverableKeyException? {
  @JniRuntime.cast(obj.as_jobject())
}
