///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.CryptoObject>
/// java: android.hardware.biometrics.BiometricPrompt$CryptoObject
pub struct BiometricPrompt_CryptoObject(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_CryptoObject with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_CryptoObject with fn from_jobject(
  obj,
) {
  BiometricPrompt_CryptoObject(obj)
}

///|
pub impl @JniRuntime.JavaObject for BiometricPrompt_CryptoObject with fn static_class_name() {
  Some(b"android/hardware/biometrics/BiometricPrompt$CryptoObject")
}

///|
pub impl Eq for BiometricPrompt_CryptoObject with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BiometricPrompt_CryptoObject with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BiometricPrompt_CryptoObject with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BiometricPrompt_CryptoObject with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BiometricPrompt_CryptoObject with Eq::{equal, not_equal}

///|
pub extend BiometricPrompt_CryptoObject with Hash::{hash_combine, hash}

///|
pub extend BiometricPrompt_CryptoObject with Show::{output, to_string}

///|
pub impl @debug.Debug for BiometricPrompt_CryptoObject with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BiometricPrompt_CryptoObject",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BiometricPrompt_CryptoObject with @debug.Debug::{to_repr}

///|
pub(open) trait IsBiometricPrompt_CryptoObject {
  fn as_biometric_prompt_crypto_object(Self) -> BiometricPrompt_CryptoObject
}

///|
pub impl IsBiometricPrompt_CryptoObject for BiometricPrompt_CryptoObject with fn as_biometric_prompt_crypto_object(
  self,
) {
  self
}

///|
pub extend BiometricPrompt_CryptoObject with IsBiometricPrompt_CryptoObject::{
  as_biometric_prompt_crypto_object,
}

///|
pub impl @JavaLang.IsObject for BiometricPrompt_CryptoObject with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BiometricPrompt_CryptoObject with @JavaLang.IsObject::{as_object}

///|
let m_biometric_prompt_crypto_object__cipher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$CryptoObject", b"getCipher", b"()Ljavax/crypto/Cipher;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.CryptoObject#getCipher()>
pub fn BiometricPrompt_CryptoObject::cipher(
  self : BiometricPrompt_CryptoObject,
) -> @JavaxCrypto.Cipher? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_biometric_prompt_crypto_object__cipher.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaxCrypto.Cipher::from_jobject(obj))
  }
}

///|
pub fn BiometricPrompt_CryptoObject::cipher_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_biometric_prompt_crypto_object__identity_credential : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$CryptoObject", b"getIdentityCredential",
  b"()Landroid/security/identity/IdentityCredential;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.CryptoObject#getIdentityCredential()>
pub fn BiometricPrompt_CryptoObject::identity_credential(
  self : BiometricPrompt_CryptoObject,
) -> @AndroidSecurityIdentity.IdentityCredential? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_biometric_prompt_crypto_object__identity_credential.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidSecurityIdentity.IdentityCredential::from_jobject(obj))
  }
}

///|
pub fn BiometricPrompt_CryptoObject::identity_credential_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_biometric_prompt_crypto_object__mac : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$CryptoObject", b"getMac", b"()Ljavax/crypto/Mac;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.CryptoObject#getMac()>
pub fn BiometricPrompt_CryptoObject::mac(
  self : BiometricPrompt_CryptoObject,
) -> @JavaxCrypto.Mac? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_biometric_prompt_crypto_object__mac.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaxCrypto.Mac::from_jobject(obj))
  }
}

///|
pub fn BiometricPrompt_CryptoObject::mac_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_biometric_prompt_crypto_object__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$CryptoObject", b"<init>", b"(Ljava/security/Signature;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.CryptoObject#CryptoObject(java.security.Signature)>
pub fn[T : @JavaSecurity.IsSignature] BiometricPrompt_CryptoObject::new(
  signature : T,
) -> BiometricPrompt_CryptoObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_biometric_prompt_crypto_object__new.invoke_new_obj(
    signature.as_signature().as_jobject(),
  )
  match made {
    Some(obj) => BiometricPrompt_CryptoObject::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_CryptoObject::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BiometricPrompt_CryptoObject::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_biometric_prompt_crypto_object__new_cipher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$CryptoObject", b"<init>", b"(Ljavax/crypto/Cipher;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.CryptoObject#CryptoObject(javax.crypto.Cipher)>
pub fn[T : @JavaxCrypto.IsCipher] BiometricPrompt_CryptoObject::new_cipher(
  cipher : T,
) -> BiometricPrompt_CryptoObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_biometric_prompt_crypto_object__new_cipher.invoke_new_obj(
    cipher.as_cipher().as_jobject(),
  )
  match made {
    Some(obj) => BiometricPrompt_CryptoObject::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_CryptoObject::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BiometricPrompt_CryptoObject::new_cipher_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_biometric_prompt_crypto_object__new_identity_credential : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$CryptoObject", b"<init>", b"(Landroid/security/identity/IdentityCredential;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.CryptoObject#CryptoObject(android.security.identity.IdentityCredential)>
pub fn[T : @AndroidSecurityIdentity.IsIdentityCredential] BiometricPrompt_CryptoObject::new_identity_credential(
  credential : T,
) -> BiometricPrompt_CryptoObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_biometric_prompt_crypto_object__new_identity_credential.invoke_new_obj(
    credential.as_identity_credential().as_jobject(),
  )
  match made {
    Some(obj) => BiometricPrompt_CryptoObject::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_CryptoObject::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BiometricPrompt_CryptoObject::new_identity_credential_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_biometric_prompt_crypto_object__new_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$CryptoObject", b"<init>", b"(J)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.CryptoObject#CryptoObject(long)>
pub fn BiometricPrompt_CryptoObject::new_long(
  operation_handle : Int64,
) -> BiometricPrompt_CryptoObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_biometric_prompt_crypto_object__new_long.borrow_args(1)
  args.set_i64(0, operation_handle)
  let made = m_biometric_prompt_crypto_object__new_long.invoke_new(args)
  m_biometric_prompt_crypto_object__new_long.release_args()
  match made {
    Some(obj) => BiometricPrompt_CryptoObject::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_CryptoObject::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BiometricPrompt_CryptoObject::new_long_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_biometric_prompt_crypto_object__new_mac : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$CryptoObject", b"<init>", b"(Ljavax/crypto/Mac;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.CryptoObject#CryptoObject(javax.crypto.Mac)>
pub fn[T : @JavaxCrypto.IsMac] BiometricPrompt_CryptoObject::new_mac(
  mac : T,
) -> BiometricPrompt_CryptoObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_biometric_prompt_crypto_object__new_mac.invoke_new_obj(
    mac.as_mac().as_jobject(),
  )
  match made {
    Some(obj) => BiometricPrompt_CryptoObject::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_CryptoObject::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BiometricPrompt_CryptoObject::new_mac_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_biometric_prompt_crypto_object__new_presentation_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$CryptoObject", b"<init>", b"(Landroid/security/identity/PresentationSession;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.CryptoObject#CryptoObject(android.security.identity.PresentationSession)>
pub fn[T : @AndroidSecurityIdentity.IsPresentationSession] BiometricPrompt_CryptoObject::new_presentation_session(
  session : T,
) -> BiometricPrompt_CryptoObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_biometric_prompt_crypto_object__new_presentation_session.invoke_new_obj(
    session.as_presentation_session().as_jobject(),
  )
  match made {
    Some(obj) => BiometricPrompt_CryptoObject::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BiometricPrompt_CryptoObject::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BiometricPrompt_CryptoObject::new_presentation_session_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_biometric_prompt_crypto_object__operation_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$CryptoObject", b"getOperationHandle",
  b"()J", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.CryptoObject#getOperationHandle()>
pub fn BiometricPrompt_CryptoObject::operation_handle(
  self : BiometricPrompt_CryptoObject,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_biometric_prompt_crypto_object__operation_handle.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn BiometricPrompt_CryptoObject::operation_handle_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_biometric_prompt_crypto_object__presentation_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$CryptoObject", b"getPresentationSession",
  b"()Landroid/security/identity/PresentationSession;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.CryptoObject#getPresentationSession()>
pub fn BiometricPrompt_CryptoObject::presentation_session(
  self : BiometricPrompt_CryptoObject,
) -> @AndroidSecurityIdentity.PresentationSession? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_biometric_prompt_crypto_object__presentation_session.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidSecurityIdentity.PresentationSession::from_jobject(obj))
  }
}

///|
pub fn BiometricPrompt_CryptoObject::presentation_session_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_biometric_prompt_crypto_object__signature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricPrompt$CryptoObject", b"getSignature", b"()Ljava/security/Signature;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.CryptoObject#getSignature()>
pub fn BiometricPrompt_CryptoObject::signature(
  self : BiometricPrompt_CryptoObject,
) -> @JavaSecurity.Signature? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_biometric_prompt_crypto_object__signature.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Signature::from_jobject(obj))
  }
}

///|
pub fn BiometricPrompt_CryptoObject::signature_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] BiometricPrompt_CryptoObject::cast(
  obj : T,
) -> BiometricPrompt_CryptoObject? {
  @JniRuntime.cast(obj.as_jobject())
}
