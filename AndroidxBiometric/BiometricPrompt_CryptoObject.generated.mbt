///|
/// A wrapper class for the crypto objects supported by `BiometricPrompt`.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.CryptoObject>
/// java: androidx.biometric.BiometricPrompt$CryptoObject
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
  Some(b"androidx/biometric/BiometricPrompt$CryptoObject")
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
  b"androidx/biometric/BiometricPrompt$CryptoObject", b"getCipher", b"()Ljavax/crypto/Cipher;",
  false,
)

///|
/// Gets the cipher object associated with this crypto object.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.CryptoObject#getCipher()>
pub fn BiometricPrompt_CryptoObject::cipher(
  self : BiometricPrompt_CryptoObject,
) -> @JavaxCrypto.Cipher? {
  let value = m_biometric_prompt_crypto_object__cipher.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaxCrypto.Cipher::from_jobject(obj))
  }
}

///|
let m_biometric_prompt_crypto_object__identity_credential : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$CryptoObject", b"getIdentityCredential", b"()Landroid/security/identity/IdentityCredential;",
  false,
)

///|
/// Gets the identity credential object associated with this crypto object.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.CryptoObject#getIdentityCredential()>
pub fn BiometricPrompt_CryptoObject::identity_credential(
  self : BiometricPrompt_CryptoObject,
) -> @AndroidSecurityIdentity.IdentityCredential? {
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
let m_biometric_prompt_crypto_object__mac : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$CryptoObject", b"getMac", b"()Ljavax/crypto/Mac;",
  false,
)

///|
/// Gets the MAC object associated with this crypto object.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.CryptoObject#getMac()>
pub fn BiometricPrompt_CryptoObject::mac(
  self : BiometricPrompt_CryptoObject,
) -> @JavaxCrypto.Mac? {
  let value = m_biometric_prompt_crypto_object__mac.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaxCrypto.Mac::from_jobject(obj))
  }
}

///|
let m_biometric_prompt_crypto_object__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$CryptoObject", b"<init>", b"(Landroid/security/identity/IdentityCredential;)V",
  false,
)

///|
/// Creates a crypto object that wraps the given identity credential object.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.CryptoObject#CryptoObject(android.security.identity.IdentityCredential)>
pub fn[T : @AndroidSecurityIdentity.IsIdentityCredential] BiometricPrompt_CryptoObject::new(
  identity_credential : T,
) -> BiometricPrompt_CryptoObject {
  let made = m_biometric_prompt_crypto_object__new.invoke_new_obj(
    identity_credential.as_identity_credential().as_jobject(),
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
let m_biometric_prompt_crypto_object__new_cipher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$CryptoObject", b"<init>", b"(Ljavax/crypto/Cipher;)V",
  false,
)

///|
/// Creates a crypto object that wraps the given cipher object.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.CryptoObject#CryptoObject(javax.crypto.Cipher)>
pub fn[T : @JavaxCrypto.IsCipher] BiometricPrompt_CryptoObject::new_cipher(
  cipher : T,
) -> BiometricPrompt_CryptoObject {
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
let m_biometric_prompt_crypto_object__new_mac : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$CryptoObject", b"<init>", b"(Ljavax/crypto/Mac;)V",
  false,
)

///|
/// Creates a crypto object that wraps the given MAC object.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.CryptoObject#CryptoObject(javax.crypto.Mac)>
pub fn[T : @JavaxCrypto.IsMac] BiometricPrompt_CryptoObject::new_mac(
  mac : T,
) -> BiometricPrompt_CryptoObject {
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
let m_biometric_prompt_crypto_object__new_signature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$CryptoObject", b"<init>", b"(Ljava/security/Signature;)V",
  false,
)

///|
/// Creates a crypto object that wraps the given signature object.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.CryptoObject#CryptoObject(java.security.Signature)>
pub fn[T : @JavaSecurity.IsSignature] BiometricPrompt_CryptoObject::new_signature(
  signature : T,
) -> BiometricPrompt_CryptoObject {
  let made = m_biometric_prompt_crypto_object__new_signature.invoke_new_obj(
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
let m_biometric_prompt_crypto_object__signature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricPrompt$CryptoObject", b"getSignature", b"()Ljava/security/Signature;",
  false,
)

///|
/// Gets the signature object associated with this crypto object.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricPrompt.CryptoObject#getSignature()>
pub fn BiometricPrompt_CryptoObject::signature(
  self : BiometricPrompt_CryptoObject,
) -> @JavaSecurity.Signature? {
  let value = m_biometric_prompt_crypto_object__signature.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Signature::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BiometricPrompt_CryptoObject::cast(
  obj : T,
) -> BiometricPrompt_CryptoObject? {
  @JniRuntime.cast(obj.as_jobject())
}
