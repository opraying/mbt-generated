///|
/// Docs: <https://developer.android.com/reference/java/security/KeyManagementException>
/// java: java.security.KeyManagementException
pub struct KeyManagementException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyManagementException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyManagementException with fn from_jobject(
  obj,
) {
  KeyManagementException(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyManagementException with fn static_class_name() {
  Some(b"java/security/KeyManagementException")
}

///|
pub impl Eq for KeyManagementException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyManagementException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyManagementException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyManagementException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyManagementException with Eq::{equal, not_equal}

///|
pub extend KeyManagementException with Hash::{hash_combine, hash}

///|
pub extend KeyManagementException with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyManagementException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyManagementException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyManagementException with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyManagementException {
  fn as_key_management_exception(Self) -> KeyManagementException
}

///|
pub impl IsKeyManagementException for KeyManagementException with fn as_key_management_exception(
  self,
) {
  self
}

///|
pub extend KeyManagementException with IsKeyManagementException::{
  as_key_management_exception,
}

///|
pub fn KeyManagementException::as_serializable(
  self : KeyManagementException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn KeyManagementException::as_exception(
  self : KeyManagementException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn KeyManagementException::as_object(
  self : KeyManagementException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn KeyManagementException::as_throwable(
  self : KeyManagementException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsGeneralSecurityException for KeyManagementException with fn as_general_security_exception(
  self,
) {
  GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend KeyManagementException with IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
pub impl IsKeyException for KeyManagementException with fn as_key_exception(
  self,
) {
  KeyException::from_jobject(self.0)
}

///|
pub extend KeyManagementException with IsKeyException::{as_key_exception}

///|
let m_key_management_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyManagementException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyManagementException#KeyManagementException()>
pub fn KeyManagementException::new() -> KeyManagementException {
  let made = m_key_management_exception__new.invoke_new_0()
  match made {
    Some(obj) => KeyManagementException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyManagementException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_management_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyManagementException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyManagementException#KeyManagementException(java.lang.String)>
pub fn KeyManagementException::new_string(
  msg : String,
) -> KeyManagementException {
  let args = m_key_management_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_key_management_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_key_management_exception__new_string.release_args()
  match made {
    Some(obj) => KeyManagementException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyManagementException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_management_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyManagementException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyManagementException#KeyManagementException(java.lang.String,%20java.lang.Throwable)>
pub fn KeyManagementException::new_string_throwable(
  message : String,
  cause : @JniRuntime.JObject,
) -> KeyManagementException {
  let args = m_key_management_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_jobject()
  args.set_obj(1, held1)
  let made = m_key_management_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_key_management_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => KeyManagementException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyManagementException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_management_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyManagementException", b"<init>", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyManagementException#KeyManagementException(java.lang.Throwable)>
pub fn KeyManagementException::new_throwable(
  cause : @JniRuntime.JObject,
) -> KeyManagementException {
  let made = m_key_management_exception__new_throwable.invoke_new_obj(
    cause.as_jobject(),
  )
  match made {
    Some(obj) => KeyManagementException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyManagementException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyManagementException::cast(
  obj : T,
) -> KeyManagementException? {
  @JniRuntime.cast(obj.as_jobject())
}
