///|
/// A container for data passed to `AuthenticationCallback#onAuthenticationSucceeded(` AuthenticationResult)} when the user has successfully authenticated.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.AuthenticationResult>
/// java: androidx.biometric.BiometricPrompt$AuthenticationResult
pub struct BiometricPrompt_AuthenticationResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_AuthenticationResult with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_AuthenticationResult with fn from_jobject(
  obj,
) {
  BiometricPrompt_AuthenticationResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_AuthenticationResult with fn static_class_name() {
  Some(b"androidx/biometric/BiometricPrompt$AuthenticationResult")
}

///|
pub impl Eq for BiometricPrompt_AuthenticationResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BiometricPrompt_AuthenticationResult with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BiometricPrompt_AuthenticationResult with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BiometricPrompt_AuthenticationResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BiometricPrompt_AuthenticationResult with Eq::{equal, not_equal}

///|
pub extend BiometricPrompt_AuthenticationResult with Hash::{hash_combine, hash}

///|
pub extend BiometricPrompt_AuthenticationResult with Show::{output, to_string}

///|
pub impl @debug.Debug for BiometricPrompt_AuthenticationResult with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BiometricPrompt_AuthenticationResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BiometricPrompt_AuthenticationResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsBiometricPrompt_AuthenticationResult {
  fn as_biometric_prompt_authentication_result(Self) -> BiometricPrompt_AuthenticationResult
}

///|
pub impl IsBiometricPrompt_AuthenticationResult for BiometricPrompt_AuthenticationResult with fn as_biometric_prompt_authentication_result(
  self,
) {
  self
}

///|
pub extend BiometricPrompt_AuthenticationResult with IsBiometricPrompt_AuthenticationResult::{
  as_biometric_prompt_authentication_result,
}

///|
pub impl @JavaLang.IsObject for BiometricPrompt_AuthenticationResult with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BiometricPrompt_AuthenticationResult with @JavaLang.IsObject::{
  as_object,
}

///|
let m_biometric_prompt_authentication_result__authentication_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$AuthenticationResult", b"getAuthenticationType",
  b"()I", false,
)

///|
/// Gets the type of authentication (e.g.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.AuthenticationResult#getAuthenticationType()>
pub fn BiometricPrompt_AuthenticationResult::authentication_type(
  self : BiometricPrompt_AuthenticationResult,
) -> Int32 {
  let value = m_biometric_prompt_authentication_result__authentication_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_biometric_prompt_authentication_result__crypto_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$AuthenticationResult", b"getCryptoObject",
  b"()Landroidx/biometric/BiometricPrompt$CryptoObject;", false,
)

///|
/// Gets the `CryptoObject` associated with this transaction.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.AuthenticationResult#getCryptoObject()>
pub fn BiometricPrompt_AuthenticationResult::crypto_object(
  self : BiometricPrompt_AuthenticationResult,
) -> BiometricPrompt_CryptoObject? {
  let value = m_biometric_prompt_authentication_result__crypto_object.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(BiometricPrompt_CryptoObject::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BiometricPrompt_AuthenticationResult::cast(
  obj : T,
) -> BiometricPrompt_AuthenticationResult? {
  @JniRuntime.cast(obj.as_jobject())
}
