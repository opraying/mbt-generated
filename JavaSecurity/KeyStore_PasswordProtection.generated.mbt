///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.PasswordProtection>
/// java: java.security.KeyStore$PasswordProtection
pub struct KeyStore_PasswordProtection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyStore_PasswordProtection with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_PasswordProtection with fn from_jobject(
  obj,
) {
  KeyStore_PasswordProtection(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyStore_PasswordProtection with fn static_class_name() {
  Some(b"java/security/KeyStore$PasswordProtection")
}

///|
pub impl Eq for KeyStore_PasswordProtection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyStore_PasswordProtection with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyStore_PasswordProtection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyStore_PasswordProtection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyStore_PasswordProtection with Eq::{equal, not_equal}

///|
pub extend KeyStore_PasswordProtection with Hash::{hash_combine, hash}

///|
pub extend KeyStore_PasswordProtection with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyStore_PasswordProtection with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyStore_PasswordProtection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyStore_PasswordProtection with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyStore_PasswordProtection {
  fn as_key_store_password_protection(Self) -> KeyStore_PasswordProtection
}

///|
pub impl IsKeyStore_PasswordProtection for KeyStore_PasswordProtection with fn as_key_store_password_protection(
  self,
) {
  self
}

///|
pub extend KeyStore_PasswordProtection with IsKeyStore_PasswordProtection::{
  as_key_store_password_protection,
}

///|
pub fn KeyStore_PasswordProtection::as_object(
  self : KeyStore_PasswordProtection,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsKeyStore_ProtectionParameter for KeyStore_PasswordProtection with fn as_key_store_protection_parameter(
  self,
) {
  KeyStore_ProtectionParameter::from_jobject(self.0)
}

///|
pub extend KeyStore_PasswordProtection with IsKeyStore_ProtectionParameter::{
  as_key_store_protection_parameter,
}

///|
pub impl @JavaxSecurityAuth.IsDestroyable for KeyStore_PasswordProtection with fn as_destroyable(
  self,
) {
  @JavaxSecurityAuth.Destroyable::from_jobject(self.0)
}

///|
pub extend KeyStore_PasswordProtection with @JavaxSecurityAuth.IsDestroyable::{
  as_destroyable,
}

///|
let m_key_store_password_protection__destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$PasswordProtection", b"destroy", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.PasswordProtection#destroy()>
pub fn KeyStore_PasswordProtection::destroy(
  self : KeyStore_PasswordProtection,
) -> Unit raise @JniRuntime.JniError {
  m_key_store_password_protection__destroy.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_key_store_password_protection__is_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$PasswordProtection", b"isDestroyed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.PasswordProtection#isDestroyed()>
pub fn KeyStore_PasswordProtection::is_destroyed(
  self : KeyStore_PasswordProtection,
) -> Bool {
  let value = m_key_store_password_protection__is_destroyed.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_key_store_password_protection__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$PasswordProtection", b"<init>", b"([C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.PasswordProtection#PasswordProtection(char[])>
pub fn KeyStore_PasswordProtection::new(
  password : @JniRuntime.JCharArray,
) -> KeyStore_PasswordProtection {
  let made = m_key_store_password_protection__new.invoke_new_obj(
    password.as_jobject(),
  )
  match made {
    Some(obj) => KeyStore_PasswordProtection::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStore_PasswordProtection::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_store_password_protection__new_string_algorithm_parameter_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$PasswordProtection", b"<init>", b"([CLjava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.PasswordProtection#PasswordProtection(char[],%20java.lang.String,%20java.security.spec.AlgorithmParameterSpec)>
pub fn[T : @JavaSecuritySpec.IsAlgorithmParameterSpec] KeyStore_PasswordProtection::new_string_algorithm_parameter_spec(
  password : @JniRuntime.JCharArray,
  protection_algorithm : String,
  protection_parameters : T,
) -> KeyStore_PasswordProtection {
  let args = m_key_store_password_protection__new_string_algorithm_parameter_spec.borrow_args(
    3,
  )
  let held0 = password.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, protection_algorithm)
  let held2 = protection_parameters.as_algorithm_parameter_spec().as_jobject()
  args.set_obj(2, held2)
  let made = m_key_store_password_protection__new_string_algorithm_parameter_spec.invoke_new(
    args,
  )
  args.drop_locals()
  m_key_store_password_protection__new_string_algorithm_parameter_spec.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => KeyStore_PasswordProtection::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStore_PasswordProtection::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_store_password_protection__password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$PasswordProtection", b"getPassword", b"()[C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.PasswordProtection#getPassword()>
pub fn KeyStore_PasswordProtection::password(
  self : KeyStore_PasswordProtection,
) -> @JniRuntime.JCharArray? {
  let value = m_key_store_password_protection__password.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_key_store_password_protection__protection_algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$PasswordProtection", b"getProtectionAlgorithm", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.PasswordProtection#getProtectionAlgorithm()>
pub fn KeyStore_PasswordProtection::protection_algorithm(
  self : KeyStore_PasswordProtection,
) -> String? {
  let value = m_key_store_password_protection__protection_algorithm.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_key_store_password_protection__protection_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyStore$PasswordProtection", b"getProtectionParameters", b"()Ljava/security/spec/AlgorithmParameterSpec;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyStore.PasswordProtection#getProtectionParameters()>
pub fn KeyStore_PasswordProtection::protection_parameters(
  self : KeyStore_PasswordProtection,
) -> @JavaSecuritySpec.AlgorithmParameterSpec? {
  let value = m_key_store_password_protection__protection_parameters.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyStore_PasswordProtection::cast(
  obj : T,
) -> KeyStore_PasswordProtection? {
  @JniRuntime.cast(obj.as_jobject())
}
