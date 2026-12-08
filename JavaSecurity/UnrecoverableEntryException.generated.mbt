///|
/// Docs: <https://developer.android.com/reference/java/security/UnrecoverableEntryException>
/// java: java.security.UnrecoverableEntryException
pub struct UnrecoverableEntryException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnrecoverableEntryException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnrecoverableEntryException with fn from_jobject(
  obj,
) {
  UnrecoverableEntryException(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnrecoverableEntryException with fn static_class_name() {
  Some(b"java/security/UnrecoverableEntryException")
}

///|
pub impl Eq for UnrecoverableEntryException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnrecoverableEntryException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnrecoverableEntryException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnrecoverableEntryException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnrecoverableEntryException with Eq::{equal, not_equal}

///|
pub extend UnrecoverableEntryException with Hash::{hash_combine, hash}

///|
pub extend UnrecoverableEntryException with Show::{output, to_string}

///|
pub impl @debug.Debug for UnrecoverableEntryException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnrecoverableEntryException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnrecoverableEntryException with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnrecoverableEntryException {
  fn as_unrecoverable_entry_exception(Self) -> UnrecoverableEntryException
}

///|
pub impl IsUnrecoverableEntryException for UnrecoverableEntryException with fn as_unrecoverable_entry_exception(
  self,
) {
  self
}

///|
pub extend UnrecoverableEntryException with IsUnrecoverableEntryException::{
  as_unrecoverable_entry_exception,
}

///|
pub fn UnrecoverableEntryException::as_serializable(
  self : UnrecoverableEntryException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn UnrecoverableEntryException::as_exception(
  self : UnrecoverableEntryException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn UnrecoverableEntryException::as_object(
  self : UnrecoverableEntryException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn UnrecoverableEntryException::as_throwable(
  self : UnrecoverableEntryException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsGeneralSecurityException for UnrecoverableEntryException with fn as_general_security_exception(
  self,
) {
  GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend UnrecoverableEntryException with IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
let m_unrecoverable_entry_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/UnrecoverableEntryException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/UnrecoverableEntryException#UnrecoverableEntryException()>
pub fn UnrecoverableEntryException::new() -> UnrecoverableEntryException {
  let made = m_unrecoverable_entry_exception__new.invoke_new_0()
  match made {
    Some(obj) => UnrecoverableEntryException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnrecoverableEntryException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unrecoverable_entry_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/UnrecoverableEntryException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/UnrecoverableEntryException#UnrecoverableEntryException(java.lang.String)>
pub fn UnrecoverableEntryException::new_string(
  msg : String,
) -> UnrecoverableEntryException {
  let args = m_unrecoverable_entry_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_unrecoverable_entry_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_unrecoverable_entry_exception__new_string.release_args()
  match made {
    Some(obj) => UnrecoverableEntryException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnrecoverableEntryException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UnrecoverableEntryException::cast(
  obj : T,
) -> UnrecoverableEntryException? {
  @JniRuntime.cast(obj.as_jobject())
}
