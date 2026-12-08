///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties>
/// java: android.security.keystore.KeyProperties
pub struct KeyProperties(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyProperties with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyProperties with fn from_jobject(obj) {
  KeyProperties(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyProperties with fn static_class_name() {
  Some(b"android/security/keystore/KeyProperties")
}

///|
pub impl Eq for KeyProperties with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyProperties with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyProperties with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyProperties with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyProperties with Eq::{equal, not_equal}

///|
pub extend KeyProperties with Hash::{hash_combine, hash}

///|
pub extend KeyProperties with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyProperties with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyProperties",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyProperties with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyProperties {
  fn as_key_properties(Self) -> KeyProperties
}

///|
pub impl IsKeyProperties for KeyProperties with fn as_key_properties(self) {
  self
}

///|
pub extend KeyProperties with IsKeyProperties::{as_key_properties}

///|
pub impl @JavaLang.IsObject for KeyProperties with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyProperties with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#AUTH_BIOMETRIC_STRONG>
pub const KeyProperties_AUTH_BIOMETRIC_STRONG : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#AUTH_DEVICE_CREDENTIAL>
pub const KeyProperties_AUTH_DEVICE_CREDENTIAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#BLOCK_MODE_CBC>
pub const KeyProperties_BLOCK_MODE_CBC : String = "CBC"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#BLOCK_MODE_CTR>
pub const KeyProperties_BLOCK_MODE_CTR : String = "CTR"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#BLOCK_MODE_ECB>
pub const KeyProperties_BLOCK_MODE_ECB : String = "ECB"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#BLOCK_MODE_GCM>
pub const KeyProperties_BLOCK_MODE_GCM : String = "GCM"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#DIGEST_MD5>
pub const KeyProperties_DIGEST_MD5 : String = "MD5"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#DIGEST_NONE>
pub const KeyProperties_DIGEST_NONE : String = "NONE"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#DIGEST_SHA1>
pub const KeyProperties_DIGEST_SHA1 : String = "SHA-1"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#DIGEST_SHA224>
pub const KeyProperties_DIGEST_SHA224 : String = "SHA-224"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#DIGEST_SHA256>
pub const KeyProperties_DIGEST_SHA256 : String = "SHA-256"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#DIGEST_SHA384>
pub const KeyProperties_DIGEST_SHA384 : String = "SHA-384"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#DIGEST_SHA512>
pub const KeyProperties_DIGEST_SHA512 : String = "SHA-512"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#ENCRYPTION_PADDING_NONE>
pub const KeyProperties_ENCRYPTION_PADDING_NONE : String = "NoPadding"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#ENCRYPTION_PADDING_PKCS7>
pub const KeyProperties_ENCRYPTION_PADDING_PKCS7 : String = "PKCS7Padding"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#ENCRYPTION_PADDING_RSA_OAEP>
pub const KeyProperties_ENCRYPTION_PADDING_RSA_OAEP : String = "OAEPPadding"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#ENCRYPTION_PADDING_RSA_PKCS1>
pub const KeyProperties_ENCRYPTION_PADDING_RSA_PKCS1 : String = "PKCS1Padding"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#KEY_ALGORITHM_3DES>
pub const KeyProperties_KEY_ALGORITHM_3DES : String = "DESede"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#KEY_ALGORITHM_AES>
pub const KeyProperties_KEY_ALGORITHM_AES : String = "AES"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#KEY_ALGORITHM_EC>
pub const KeyProperties_KEY_ALGORITHM_EC : String = "EC"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#KEY_ALGORITHM_HMAC_SHA1>
pub const KeyProperties_KEY_ALGORITHM_HMAC_SHA1 : String = "HmacSHA1"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#KEY_ALGORITHM_HMAC_SHA224>
pub const KeyProperties_KEY_ALGORITHM_HMAC_SHA224 : String = "HmacSHA224"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#KEY_ALGORITHM_HMAC_SHA256>
pub const KeyProperties_KEY_ALGORITHM_HMAC_SHA256 : String = "HmacSHA256"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#KEY_ALGORITHM_HMAC_SHA384>
pub const KeyProperties_KEY_ALGORITHM_HMAC_SHA384 : String = "HmacSHA384"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#KEY_ALGORITHM_HMAC_SHA512>
pub const KeyProperties_KEY_ALGORITHM_HMAC_SHA512 : String = "HmacSHA512"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#KEY_ALGORITHM_RSA>
pub const KeyProperties_KEY_ALGORITHM_RSA : String = "RSA"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#ORIGIN_GENERATED>
pub const KeyProperties_ORIGIN_GENERATED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#ORIGIN_IMPORTED>
pub const KeyProperties_ORIGIN_IMPORTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#ORIGIN_SECURELY_IMPORTED>
pub const KeyProperties_ORIGIN_SECURELY_IMPORTED : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#ORIGIN_UNKNOWN>
pub const KeyProperties_ORIGIN_UNKNOWN : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#PURPOSE_AGREE_KEY>
pub const KeyProperties_PURPOSE_AGREE_KEY : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#PURPOSE_ATTEST_KEY>
pub const KeyProperties_PURPOSE_ATTEST_KEY : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#PURPOSE_DECRYPT>
pub const KeyProperties_PURPOSE_DECRYPT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#PURPOSE_ENCRYPT>
pub const KeyProperties_PURPOSE_ENCRYPT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#PURPOSE_SIGN>
pub const KeyProperties_PURPOSE_SIGN : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#PURPOSE_VERIFY>
pub const KeyProperties_PURPOSE_VERIFY : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#PURPOSE_WRAP_KEY>
pub const KeyProperties_PURPOSE_WRAP_KEY : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#SECURITY_LEVEL_SOFTWARE>
pub const KeyProperties_SECURITY_LEVEL_SOFTWARE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#SECURITY_LEVEL_STRONGBOX>
pub const KeyProperties_SECURITY_LEVEL_STRONGBOX : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#SECURITY_LEVEL_TRUSTED_ENVIRONMENT>
pub const KeyProperties_SECURITY_LEVEL_TRUSTED_ENVIRONMENT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#SECURITY_LEVEL_UNKNOWN>
pub const KeyProperties_SECURITY_LEVEL_UNKNOWN : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#SECURITY_LEVEL_UNKNOWN_SECURE>
pub const KeyProperties_SECURITY_LEVEL_UNKNOWN_SECURE : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#SIGNATURE_PADDING_RSA_PKCS1>
pub const KeyProperties_SIGNATURE_PADDING_RSA_PKCS1 : String = "PKCS1"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#SIGNATURE_PADDING_RSA_PSS>
pub const KeyProperties_SIGNATURE_PADDING_RSA_PSS : String = "PSS"

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyProperties#UNRESTRICTED_USAGE_COUNT>
pub const KeyProperties_UNRESTRICTED_USAGE_COUNT : Int32 = -1

///|
pub fn[T : @JniRuntime.JavaObject] KeyProperties::cast(
  obj : T,
) -> KeyProperties? {
  @JniRuntime.cast(obj.as_jobject())
}
