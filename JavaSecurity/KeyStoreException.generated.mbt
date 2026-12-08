///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreException>
/// java: java.security.KeyStoreException
pub struct KeyStoreException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyStoreException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyStoreException with fn from_jobject(obj) {
  KeyStoreException(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyStoreException with fn static_class_name() {
  Some(b"java/security/KeyStoreException")
}

///|
pub impl Eq for KeyStoreException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyStoreException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyStoreException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyStoreException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyStoreException with Eq::{equal, not_equal}

///|
pub extend KeyStoreException with Hash::{hash_combine, hash}

///|
pub extend KeyStoreException with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyStoreException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyStoreException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyStoreException with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyStoreException {
  fn as_key_store_exception(Self) -> KeyStoreException
}

///|
pub impl IsKeyStoreException for KeyStoreException with fn as_key_store_exception(
  self,
) {
  self
}

///|
pub extend KeyStoreException with IsKeyStoreException::{as_key_store_exception}

///|
pub fn KeyStoreException::as_serializable(
  self : KeyStoreException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn KeyStoreException::as_exception(
  self : KeyStoreException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn KeyStoreException::as_object(
  self : KeyStoreException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn KeyStoreException::as_throwable(
  self : KeyStoreException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsGeneralSecurityException for KeyStoreException with fn as_general_security_exception(
  self,
) {
  GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend KeyStoreException with IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
let m_key_store_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreException#KeyStoreException()>
pub fn KeyStoreException::new() -> KeyStoreException {
  let made = m_key_store_exception__new.invoke_new_0()
  match made {
    Some(obj) => KeyStoreException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStoreException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_store_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreException#KeyStoreException(java.lang.String)>
pub fn KeyStoreException::new_string(msg : String) -> KeyStoreException {
  let args = m_key_store_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_key_store_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_key_store_exception__new_string.release_args()
  match made {
    Some(obj) => KeyStoreException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStoreException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_store_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreException#KeyStoreException(java.lang.String,%20java.lang.Throwable)>
pub fn KeyStoreException::new_string_throwable(
  message : String,
  cause : @JniRuntime.JObject,
) -> KeyStoreException {
  let args = m_key_store_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_jobject()
  args.set_obj(1, held1)
  let made = m_key_store_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_key_store_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => KeyStoreException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStoreException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_store_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStoreException", b"<init>", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStoreException#KeyStoreException(java.lang.Throwable)>
pub fn KeyStoreException::new_throwable(
  cause : @JniRuntime.JObject,
) -> KeyStoreException {
  let made = m_key_store_exception__new_throwable.invoke_new_obj(
    cause.as_jobject(),
  )
  match made {
    Some(obj) => KeyStoreException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStoreException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyStoreException::cast(
  obj : T,
) -> KeyStoreException? {
  @JniRuntime.cast(obj.as_jobject())
}
