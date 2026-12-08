///|
/// Docs: <https://developer.android.com/reference/java/security/KeyException>
/// java: java.security.KeyException
pub struct KeyException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyException with fn from_jobject(obj) {
  KeyException(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyException with fn static_class_name() {
  Some(b"java/security/KeyException")
}

///|
pub impl Eq for KeyException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyException with Eq::{equal, not_equal}

///|
pub extend KeyException with Hash::{hash_combine, hash}

///|
pub extend KeyException with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyException with fn to_repr(self) {
  @debug.Repr::opaque_("KeyException", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend KeyException with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyException {
  fn as_key_exception(Self) -> KeyException
}

///|
pub impl IsKeyException for KeyException with fn as_key_exception(self) {
  self
}

///|
pub extend KeyException with IsKeyException::{as_key_exception}

///|
pub fn KeyException::as_serializable(
  self : KeyException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn KeyException::as_exception(self : KeyException) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn KeyException::as_object(self : KeyException) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn KeyException::as_throwable(self : KeyException) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsGeneralSecurityException for KeyException with fn as_general_security_exception(
  self,
) {
  GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend KeyException with IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
let m_key_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyException#KeyException()>
pub fn KeyException::new() -> KeyException {
  let made = m_key_exception__new.invoke_new_0()
  match made {
    Some(obj) => KeyException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyException#KeyException(java.lang.String)>
pub fn KeyException::new_string(msg : String) -> KeyException {
  let args = m_key_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_key_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_key_exception__new_string.release_args()
  match made {
    Some(obj) => KeyException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyException#KeyException(java.lang.String,%20java.lang.Throwable)>
pub fn KeyException::new_string_throwable(
  message : String,
  cause : @JniRuntime.JObject,
) -> KeyException {
  let args = m_key_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_jobject()
  args.set_obj(1, held1)
  let made = m_key_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_key_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => KeyException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyException", b"<init>", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyException#KeyException(java.lang.Throwable)>
pub fn KeyException::new_throwable(cause : @JniRuntime.JObject) -> KeyException {
  let made = m_key_exception__new_throwable.invoke_new_obj(cause.as_jobject())
  match made {
    Some(obj) => KeyException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyException::cast(obj : T) -> KeyException? {
  @JniRuntime.cast(obj.as_jobject())
}
