///|
/// Docs: <https://developer.android.com/reference/javax/crypto/EncryptedPrivateKeyInfo>
/// java: javax.crypto.EncryptedPrivateKeyInfo
pub struct EncryptedPrivateKeyInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EncryptedPrivateKeyInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EncryptedPrivateKeyInfo with fn from_jobject(
  obj,
) {
  EncryptedPrivateKeyInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for EncryptedPrivateKeyInfo with fn static_class_name() {
  Some(b"javax/crypto/EncryptedPrivateKeyInfo")
}

///|
pub impl Eq for EncryptedPrivateKeyInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EncryptedPrivateKeyInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EncryptedPrivateKeyInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EncryptedPrivateKeyInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EncryptedPrivateKeyInfo with Eq::{equal, not_equal}

///|
pub extend EncryptedPrivateKeyInfo with Hash::{hash_combine, hash}

///|
pub extend EncryptedPrivateKeyInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for EncryptedPrivateKeyInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EncryptedPrivateKeyInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EncryptedPrivateKeyInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsEncryptedPrivateKeyInfo {
  fn as_encrypted_private_key_info(Self) -> EncryptedPrivateKeyInfo
}

///|
pub impl IsEncryptedPrivateKeyInfo for EncryptedPrivateKeyInfo with fn as_encrypted_private_key_info(
  self,
) {
  self
}

///|
pub extend EncryptedPrivateKeyInfo with IsEncryptedPrivateKeyInfo::{
  as_encrypted_private_key_info,
}

///|
pub impl @JavaLang.IsObject for EncryptedPrivateKeyInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EncryptedPrivateKeyInfo with @JavaLang.IsObject::{as_object}

///|
let m_encrypted_private_key_info__alg_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/EncryptedPrivateKeyInfo", b"getAlgName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/EncryptedPrivateKeyInfo#getAlgName()>
pub fn EncryptedPrivateKeyInfo::alg_name(
  self : EncryptedPrivateKeyInfo,
) -> String? {
  let value = m_encrypted_private_key_info__alg_name.invoke_string_0(self.0)
  value
}

///|
let m_encrypted_private_key_info__alg_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/EncryptedPrivateKeyInfo", b"getAlgParameters", b"()Ljava/security/AlgorithmParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/EncryptedPrivateKeyInfo#getAlgParameters()>
pub fn EncryptedPrivateKeyInfo::alg_parameters(
  self : EncryptedPrivateKeyInfo,
) -> @JavaSecurity.AlgorithmParameters? {
  let value = m_encrypted_private_key_info__alg_parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.AlgorithmParameters::from_jobject(obj))
  }
}

///|
let m_encrypted_private_key_info__encoded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/EncryptedPrivateKeyInfo", b"getEncoded", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/EncryptedPrivateKeyInfo#getEncoded()>
pub fn EncryptedPrivateKeyInfo::encoded(
  self : EncryptedPrivateKeyInfo,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_encrypted_private_key_info__encoded.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_encrypted_private_key_info__encrypted_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/EncryptedPrivateKeyInfo", b"getEncryptedData", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/EncryptedPrivateKeyInfo#getEncryptedData()>
pub fn EncryptedPrivateKeyInfo::encrypted_data(
  self : EncryptedPrivateKeyInfo,
) -> @JniRuntime.JByteArray? {
  let value = m_encrypted_private_key_info__encrypted_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_encrypted_private_key_info__get_key_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/EncryptedPrivateKeyInfo", b"getKeySpec", b"(Ljava/security/Key;)Ljava/security/spec/PKCS8EncodedKeySpec;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/EncryptedPrivateKeyInfo#getKeySpec(java.security.Key)>
pub fn[T : @JavaSecurity.IsKey] EncryptedPrivateKeyInfo::get_key_spec(
  self : EncryptedPrivateKeyInfo,
  decrypt_key : T,
) -> @JavaSecuritySpec.PKCS8EncodedKeySpec? raise @JniRuntime.JniError {
  let value = m_encrypted_private_key_info__get_key_spec.invoke_obj_obj(
    self.0,
    decrypt_key.as_key().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecuritySpec.PKCS8EncodedKeySpec::from_jobject(obj))
  }
}

///|
let m_encrypted_private_key_info__get_key_spec_cipher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/EncryptedPrivateKeyInfo", b"getKeySpec", b"(Ljavax/crypto/Cipher;)Ljava/security/spec/PKCS8EncodedKeySpec;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/EncryptedPrivateKeyInfo#getKeySpec(javax.crypto.Cipher)>
pub fn[T : IsCipher] EncryptedPrivateKeyInfo::get_key_spec_cipher(
  self : EncryptedPrivateKeyInfo,
  cipher : T,
) -> @JavaSecuritySpec.PKCS8EncodedKeySpec? raise @JniRuntime.JniError {
  let value = m_encrypted_private_key_info__get_key_spec_cipher.invoke_obj_obj(
    self.0,
    cipher.as_cipher().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecuritySpec.PKCS8EncodedKeySpec::from_jobject(obj))
  }
}

///|
let m_encrypted_private_key_info__get_key_spec_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/EncryptedPrivateKeyInfo", b"getKeySpec", b"(Ljava/security/Key;Ljava/security/Provider;)Ljava/security/spec/PKCS8EncodedKeySpec;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/EncryptedPrivateKeyInfo#getKeySpec(java.security.Key,%20java.security.Provider)>
pub fn[T0 : @JavaSecurity.IsKey, T1 : @JavaSecurity.IsProvider] EncryptedPrivateKeyInfo::get_key_spec_provider(
  self : EncryptedPrivateKeyInfo,
  decrypt_key : T0,
  provider : T1,
) -> @JavaSecuritySpec.PKCS8EncodedKeySpec? raise @JniRuntime.JniError {
  let value = m_encrypted_private_key_info__get_key_spec_provider.invoke_obj_obj_obj(
    self.0,
    decrypt_key.as_key().as_jobject(),
    provider.as_provider().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecuritySpec.PKCS8EncodedKeySpec::from_jobject(obj))
  }
}

///|
let m_encrypted_private_key_info__get_key_spec_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/EncryptedPrivateKeyInfo", b"getKeySpec", b"(Ljava/security/Key;Ljava/lang/String;)Ljava/security/spec/PKCS8EncodedKeySpec;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/EncryptedPrivateKeyInfo#getKeySpec(java.security.Key,%20java.lang.String)>
pub fn[T : @JavaSecurity.IsKey] EncryptedPrivateKeyInfo::get_key_spec_string(
  self : EncryptedPrivateKeyInfo,
  decrypt_key : T,
  provider_name : String,
) -> @JavaSecuritySpec.PKCS8EncodedKeySpec? raise @JniRuntime.JniError {
  let args = m_encrypted_private_key_info__get_key_spec_string.borrow_args(2)
  let held0 = decrypt_key.as_key().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, provider_name)
  let value = m_encrypted_private_key_info__get_key_spec_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_encrypted_private_key_info__get_key_spec_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecuritySpec.PKCS8EncodedKeySpec::from_jobject(obj))
  }
}

///|
let m_encrypted_private_key_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/EncryptedPrivateKeyInfo", b"<init>", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/EncryptedPrivateKeyInfo#EncryptedPrivateKeyInfo(byte[])>
pub fn EncryptedPrivateKeyInfo::new(
  encoded : @JniRuntime.JByteArray,
) -> EncryptedPrivateKeyInfo raise @JniRuntime.JniError {
  let made = m_encrypted_private_key_info__new.invoke_new_obj(
    encoded.as_jobject(),
  )
  match made {
    Some(obj) => EncryptedPrivateKeyInfo::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_encrypted_private_key_info__new_algorithm_parameters_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/EncryptedPrivateKeyInfo", b"<init>", b"(Ljava/security/AlgorithmParameters;[B)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/EncryptedPrivateKeyInfo#EncryptedPrivateKeyInfo(java.security.AlgorithmParameters,%20byte[])>
pub fn[T : @JavaSecurity.IsAlgorithmParameters] EncryptedPrivateKeyInfo::new_algorithm_parameters_array_byte(
  alg_params : T,
  encrypted_data : @JniRuntime.JByteArray,
) -> EncryptedPrivateKeyInfo raise @JniRuntime.JniError {
  let args = m_encrypted_private_key_info__new_algorithm_parameters_array_byte.borrow_args(
    2,
  )
  let held0 = alg_params.as_algorithm_parameters().as_jobject()
  args.set_obj(0, held0)
  let held1 = encrypted_data.as_jobject()
  args.set_obj(1, held1)
  let made = m_encrypted_private_key_info__new_algorithm_parameters_array_byte.invoke_new(
    args,
  )
  m_encrypted_private_key_info__new_algorithm_parameters_array_byte.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => EncryptedPrivateKeyInfo::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_encrypted_private_key_info__new_string_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/EncryptedPrivateKeyInfo", b"<init>", b"(Ljava/lang/String;[B)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/EncryptedPrivateKeyInfo#EncryptedPrivateKeyInfo(java.lang.String,%20byte[])>
pub fn EncryptedPrivateKeyInfo::new_string_array_byte(
  alg_name : String,
  encrypted_data : @JniRuntime.JByteArray,
) -> EncryptedPrivateKeyInfo raise @JniRuntime.JniError {
  let args = m_encrypted_private_key_info__new_string_array_byte.borrow_args(2)
  args.set_string(0, alg_name)
  let held1 = encrypted_data.as_jobject()
  args.set_obj(1, held1)
  let made = m_encrypted_private_key_info__new_string_array_byte.invoke_new(
    args,
  )
  args.drop_locals()
  m_encrypted_private_key_info__new_string_array_byte.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => EncryptedPrivateKeyInfo::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] EncryptedPrivateKeyInfo::cast(
  obj : T,
) -> EncryptedPrivateKeyInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
