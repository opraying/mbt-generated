///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.CallbackHandlerProtection>
/// java: java.security.KeyStore$CallbackHandlerProtection
pub struct KeyStore_CallbackHandlerProtection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyStore_CallbackHandlerProtection with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_CallbackHandlerProtection with fn from_jobject(
  obj,
) {
  KeyStore_CallbackHandlerProtection(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_CallbackHandlerProtection with fn static_class_name() {
  Some(b"java/security/KeyStore$CallbackHandlerProtection")
}

///|
pub impl Eq for KeyStore_CallbackHandlerProtection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyStore_CallbackHandlerProtection with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyStore_CallbackHandlerProtection with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyStore_CallbackHandlerProtection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyStore_CallbackHandlerProtection with Eq::{equal, not_equal}

///|
pub extend KeyStore_CallbackHandlerProtection with Hash::{hash_combine, hash}

///|
pub extend KeyStore_CallbackHandlerProtection with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyStore_CallbackHandlerProtection with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "KeyStore_CallbackHandlerProtection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyStore_CallbackHandlerProtection with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyStore_CallbackHandlerProtection {
  fn as_key_store_callback_handler_protection(Self) -> KeyStore_CallbackHandlerProtection
}

///|
pub impl IsKeyStore_CallbackHandlerProtection for KeyStore_CallbackHandlerProtection with fn as_key_store_callback_handler_protection(
  self,
) {
  self
}

///|
pub extend KeyStore_CallbackHandlerProtection with IsKeyStore_CallbackHandlerProtection::{
  as_key_store_callback_handler_protection,
}

///|
pub fn KeyStore_CallbackHandlerProtection::as_object(
  self : KeyStore_CallbackHandlerProtection,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsKeyStore_ProtectionParameter for KeyStore_CallbackHandlerProtection with fn as_key_store_protection_parameter(
  self,
) {
  KeyStore_ProtectionParameter::from_jobject(self.0)
}

///|
pub extend KeyStore_CallbackHandlerProtection with IsKeyStore_ProtectionParameter::{
  as_key_store_protection_parameter,
}

///|
let m_key_store_callback_handler_protection__callback_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$CallbackHandlerProtection", b"getCallbackHandler", b"()Ljavax/security/auth/callback/CallbackHandler;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.CallbackHandlerProtection#getCallbackHandler()>
pub fn KeyStore_CallbackHandlerProtection::callback_handler(
  self : KeyStore_CallbackHandlerProtection,
) -> @JavaxSecurityAuthCallback.CallbackHandler? {
  let value = m_key_store_callback_handler_protection__callback_handler.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@JavaxSecurityAuthCallback.CallbackHandler::from_jobject(obj))
  }
}

///|
let m_key_store_callback_handler_protection__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$CallbackHandlerProtection", b"<init>", b"(Ljavax/security/auth/callback/CallbackHandler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.CallbackHandlerProtection#CallbackHandlerProtection(javax.security.auth.callback.CallbackHandler)>
pub fn[T : @JavaxSecurityAuthCallback.IsCallbackHandler] KeyStore_CallbackHandlerProtection::new(
  handler : T,
) -> KeyStore_CallbackHandlerProtection {
  let made = m_key_store_callback_handler_protection__new.invoke_new_obj(
    handler.as_callback_handler().as_jobject(),
  )
  match made {
    Some(obj) => KeyStore_CallbackHandlerProtection::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStore_CallbackHandlerProtection::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyStore_CallbackHandlerProtection::cast(
  obj : T,
) -> KeyStore_CallbackHandlerProtection? {
  @JniRuntime.cast(obj.as_jobject())
}
