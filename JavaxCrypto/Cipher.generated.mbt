///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher>
/// java: javax.crypto.Cipher
pub struct Cipher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Cipher with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Cipher with fn from_jobject(obj) {
  Cipher(obj)
}

///|
pub impl @JniRuntime.JavaObject for Cipher with fn static_class_name() {
  Some(b"javax/crypto/Cipher")
}

///|
pub impl Eq for Cipher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Cipher with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Cipher with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Cipher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Cipher with Eq::{equal, not_equal}

///|
pub extend Cipher with Hash::{hash_combine, hash}

///|
pub extend Cipher with Show::{output, to_string}

///|
pub impl @debug.Debug for Cipher with fn to_repr(self) {
  @debug.Repr::opaque_("Cipher", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Cipher with @debug.Debug::{to_repr}

///|
pub(open) trait IsCipher {
  fn as_cipher(Self) -> Cipher
}

///|
pub impl IsCipher for Cipher with fn as_cipher(self) {
  self
}

///|
pub extend Cipher with IsCipher::{as_cipher}

///|
pub impl @JavaLang.IsObject for Cipher with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Cipher with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#DECRYPT_MODE>
pub const Cipher_DECRYPT_MODE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#ENCRYPT_MODE>
pub const Cipher_ENCRYPT_MODE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#PRIVATE_KEY>
pub const Cipher_PRIVATE_KEY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#PUBLIC_KEY>
pub const Cipher_PUBLIC_KEY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#SECRET_KEY>
pub const Cipher_SECRET_KEY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#UNWRAP_MODE>
pub const Cipher_UNWRAP_MODE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#WRAP_MODE>
pub const Cipher_WRAP_MODE : Int32 = 3

///|
let m_cipher__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"getAlgorithm", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getAlgorithm()>
pub fn Cipher::algorithm(self : Cipher) -> String? {
  let value = m_cipher__algorithm.invoke_string_0(self.0)
  value
}

///|
let m_cipher__block_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"getBlockSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getBlockSize()>
pub fn Cipher::block_size(self : Cipher) -> Int32 {
  let value = m_cipher__block_size.invoke_i32_0(self.0)
  value
}

///|
let m_cipher__do_final : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"doFinal", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#doFinal()>
pub fn Cipher::do_final(
  self : Cipher,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_cipher__do_final.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_cipher__do_final_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"doFinal", b"([B)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#doFinal(byte[])>
pub fn Cipher::do_final_array_byte(
  self : Cipher,
  input : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_cipher__do_final_array_byte.invoke_obj_obj(
    self.0,
    input.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_cipher__do_final_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"doFinal", b"([BI)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#doFinal(byte[],%20int)>
pub fn Cipher::do_final_array_byte_int(
  self : Cipher,
  output_ : @JniRuntime.JByteArray,
  output_offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_cipher__do_final_array_byte_int.invoke_i32_obj_i32(
    self.0,
    output_.as_jobject(),
    output_offset,
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_cipher__do_final_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"doFinal", b"([BII)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#doFinal(byte[],%20int,%20int)>
pub fn Cipher::do_final_array_byte_int_int(
  self : Cipher,
  input : @JniRuntime.JByteArray,
  input_offset : Int32,
  input_len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let args = m_cipher__do_final_array_byte_int_int.borrow_args(3)
  let held0 = input.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, input_offset)
  args.set_i32(2, input_len)
  let value = m_cipher__do_final_array_byte_int_int.invoke_obj(self.0, args)
  m_cipher__do_final_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_cipher__do_final_array_byte_int_int_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"doFinal", b"([BII[B)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#doFinal(byte[],%20int,%20int,%20byte[])>
pub fn Cipher::do_final_array_byte_int_int_array_byte(
  self : Cipher,
  input : @JniRuntime.JByteArray,
  input_offset : Int32,
  input_len : Int32,
  output_ : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_cipher__do_final_array_byte_int_int_array_byte.borrow_args(4)
  let held0 = input.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, input_offset)
  args.set_i32(2, input_len)
  let held3 = output_.as_jobject()
  args.set_obj(3, held3)
  let value = m_cipher__do_final_array_byte_int_int_array_byte.invoke_i32(
    self.0,
    args,
  )
  m_cipher__do_final_array_byte_int_int_array_byte.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  value
}

///|
let m_cipher__do_final_array_byte_int_int_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"doFinal", b"([BII[BI)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#doFinal(byte[],%20int,%20int,%20byte[],%20int)>
pub fn Cipher::do_final_array_byte_int_int_array_byte_int(
  self : Cipher,
  input : @JniRuntime.JByteArray,
  input_offset : Int32,
  input_len : Int32,
  output_ : @JniRuntime.JByteArray,
  output_offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_cipher__do_final_array_byte_int_int_array_byte_int.borrow_args(5)
  let held0 = input.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, input_offset)
  args.set_i32(2, input_len)
  let held3 = output_.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, output_offset)
  let value = m_cipher__do_final_array_byte_int_int_array_byte_int.invoke_i32(
    self.0,
    args,
  )
  m_cipher__do_final_array_byte_int_int_array_byte_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  value
}

///|
let m_cipher__do_final_byte_buffer_byte_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"doFinal", b"(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#doFinal(java.nio.ByteBuffer,%20java.nio.ByteBuffer)>
pub fn[T0 : @JavaNio.IsByteBuffer, T1 : @JavaNio.IsByteBuffer] Cipher::do_final_byte_buffer_byte_buffer(
  self : Cipher,
  input : T0,
  output_ : T1,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_cipher__do_final_byte_buffer_byte_buffer.borrow_args(2)
  let held0 = input.as_byte_buffer().as_jobject()
  args.set_obj(0, held0)
  let held1 = output_.as_byte_buffer().as_jobject()
  args.set_obj(1, held1)
  let value = m_cipher__do_final_byte_buffer_byte_buffer.invoke_i32(
    self.0,
    args,
  )
  m_cipher__do_final_byte_buffer_byte_buffer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_cipher__exemption_mechanism : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"getExemptionMechanism", b"()Ljavax/crypto/ExemptionMechanism;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getExemptionMechanism()>
pub fn Cipher::exemption_mechanism(self : Cipher) -> ExemptionMechanism? {
  let value = m_cipher__exemption_mechanism.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ExemptionMechanism::from_jobject(obj))
  }
}

///|
let m_cipher__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"getInstance", b"(Ljava/lang/String;)Ljavax/crypto/Cipher;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getInstance(java.lang.String)>
pub fn Cipher::get_instance(
  transformation : String,
) -> Cipher? raise @JniRuntime.JniError {
  let args = m_cipher__get_instance.borrow_args(1)
  args.set_string(0, transformation)
  let value = m_cipher__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_cipher__get_instance.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Cipher::from_jobject(obj))
  }
}

///|
let m_cipher__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"getInstance", b"(Ljava/lang/String;Ljava/security/Provider;)Ljavax/crypto/Cipher;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getInstance(java.lang.String,%20java.security.Provider)>
pub fn[T : @JavaSecurity.IsProvider] Cipher::get_instance_provider(
  transformation : String,
  provider : T,
) -> Cipher? raise @JniRuntime.JniError {
  let args = m_cipher__get_instance_provider.borrow_args(2)
  args.set_string(0, transformation)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let value = m_cipher__get_instance_provider.invoke_static_obj(args)
  args.drop_locals()
  m_cipher__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Cipher::from_jobject(obj))
  }
}

///|
let m_cipher__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"getInstance", b"(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/Cipher;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getInstance(java.lang.String,%20java.lang.String)>
pub fn Cipher::get_instance_string(
  transformation : String,
  provider : String,
) -> Cipher? raise @JniRuntime.JniError {
  let args = m_cipher__get_instance_string.borrow_args(2)
  args.set_string(0, transformation)
  args.set_string(1, provider)
  let value = m_cipher__get_instance_string.invoke_static_obj(args)
  args.drop_locals()
  m_cipher__get_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Cipher::from_jobject(obj))
  }
}

///|
let m_cipher__get_max_allowed_key_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"getMaxAllowedKeyLength", b"(Ljava/lang/String;)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getMaxAllowedKeyLength(java.lang.String)>
pub fn Cipher::get_max_allowed_key_length(
  transformation : String,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_cipher__get_max_allowed_key_length.borrow_args(1)
  args.set_string(0, transformation)
  let value = m_cipher__get_max_allowed_key_length.invoke_static_i32(args)
  args.drop_locals()
  m_cipher__get_max_allowed_key_length.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_cipher__get_max_allowed_parameter_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"getMaxAllowedParameterSpec", b"(Ljava/lang/String;)Ljava/security/spec/AlgorithmParameterSpec;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getMaxAllowedParameterSpec(java.lang.String)>
pub fn Cipher::get_max_allowed_parameter_spec(
  transformation : String,
) -> @JavaSecuritySpec.AlgorithmParameterSpec? raise @JniRuntime.JniError {
  let args = m_cipher__get_max_allowed_parameter_spec.borrow_args(1)
  args.set_string(0, transformation)
  let value = m_cipher__get_max_allowed_parameter_spec.invoke_static_obj(args)
  args.drop_locals()
  m_cipher__get_max_allowed_parameter_spec.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) =>
      Some(@JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(obj))
  }
}

///|
let m_cipher__get_output_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"getOutputSize", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getOutputSize(int)>
pub fn Cipher::get_output_size(self : Cipher, input_len : Int32) -> Int32 {
  let value = m_cipher__get_output_size.invoke_i32_i32(self.0, input_len)
  value
}

///|
let m_cipher__init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"init", b"(ILjava/security/Key;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#init(int,%20java.security.Key)>
pub fn[T : @JavaSecurity.IsKey] Cipher::init(
  self : Cipher,
  opmode : Int32,
  key : T,
) -> Unit raise @JniRuntime.JniError {
  m_cipher__init.invoke_void_i32_obj(self.0, opmode, key.as_key().as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_cipher__init_algorithm_parameter_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"init", b"(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#init(int,%20java.security.Key,%20java.security.spec.AlgorithmParameterSpec)>
pub fn[
  T1 : @JavaSecurity.IsKey,
  T2 : @JavaSecuritySpec.IsAlgorithmParameterSpec,
] Cipher::init_algorithm_parameter_spec(
  self : Cipher,
  opmode : Int32,
  key : T1,
  params : T2,
) -> Unit raise @JniRuntime.JniError {
  let args = m_cipher__init_algorithm_parameter_spec.borrow_args(3)
  args.set_i32(0, opmode)
  let held1 = key.as_key().as_jobject()
  args.set_obj(1, held1)
  let held2 = params.as_algorithm_parameter_spec().as_jobject()
  args.set_obj(2, held2)
  m_cipher__init_algorithm_parameter_spec.invoke_void(self.0, args)
  m_cipher__init_algorithm_parameter_spec.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_cipher__init_algorithm_parameter_spec_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"init", b"(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;Ljava/security/SecureRandom;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#init(int,%20java.security.Key,%20java.security.spec.AlgorithmParameterSpec,%20java.security.SecureRandom)>
pub fn[
  T1 : @JavaSecurity.IsKey,
  T2 : @JavaSecuritySpec.IsAlgorithmParameterSpec,
  T3 : @JavaSecurity.IsSecureRandom,
] Cipher::init_algorithm_parameter_spec_secure_random(
  self : Cipher,
  opmode : Int32,
  key : T1,
  params : T2,
  random : T3,
) -> Unit raise @JniRuntime.JniError {
  let args = m_cipher__init_algorithm_parameter_spec_secure_random.borrow_args(
    4,
  )
  args.set_i32(0, opmode)
  let held1 = key.as_key().as_jobject()
  args.set_obj(1, held1)
  let held2 = params.as_algorithm_parameter_spec().as_jobject()
  args.set_obj(2, held2)
  let held3 = random.as_secure_random().as_jobject()
  args.set_obj(3, held3)
  m_cipher__init_algorithm_parameter_spec_secure_random.invoke_void(
    self.0,
    args,
  )
  m_cipher__init_algorithm_parameter_spec_secure_random.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_cipher__init_algorithm_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"init", b"(ILjava/security/Key;Ljava/security/AlgorithmParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#init(int,%20java.security.Key,%20java.security.AlgorithmParameters)>
pub fn[T1 : @JavaSecurity.IsKey, T2 : @JavaSecurity.IsAlgorithmParameters] Cipher::init_algorithm_parameters(
  self : Cipher,
  opmode : Int32,
  key : T1,
  params : T2,
) -> Unit raise @JniRuntime.JniError {
  let args = m_cipher__init_algorithm_parameters.borrow_args(3)
  args.set_i32(0, opmode)
  let held1 = key.as_key().as_jobject()
  args.set_obj(1, held1)
  let held2 = params.as_algorithm_parameters().as_jobject()
  args.set_obj(2, held2)
  m_cipher__init_algorithm_parameters.invoke_void(self.0, args)
  m_cipher__init_algorithm_parameters.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_cipher__init_algorithm_parameters_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"init", b"(ILjava/security/Key;Ljava/security/AlgorithmParameters;Ljava/security/SecureRandom;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#init(int,%20java.security.Key,%20java.security.AlgorithmParameters,%20java.security.SecureRandom)>
pub fn[
  T1 : @JavaSecurity.IsKey,
  T2 : @JavaSecurity.IsAlgorithmParameters,
  T3 : @JavaSecurity.IsSecureRandom,
] Cipher::init_algorithm_parameters_secure_random(
  self : Cipher,
  opmode : Int32,
  key : T1,
  params : T2,
  random : T3,
) -> Unit raise @JniRuntime.JniError {
  let args = m_cipher__init_algorithm_parameters_secure_random.borrow_args(4)
  args.set_i32(0, opmode)
  let held1 = key.as_key().as_jobject()
  args.set_obj(1, held1)
  let held2 = params.as_algorithm_parameters().as_jobject()
  args.set_obj(2, held2)
  let held3 = random.as_secure_random().as_jobject()
  args.set_obj(3, held3)
  m_cipher__init_algorithm_parameters_secure_random.invoke_void(self.0, args)
  m_cipher__init_algorithm_parameters_secure_random.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_cipher__init_certificate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"init", b"(ILjava/security/cert/Certificate;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#init(int,%20java.security.cert.Certificate)>
pub fn[T : @JavaSecurityCert.IsCertificate] Cipher::init_certificate(
  self : Cipher,
  opmode : Int32,
  certificate : T,
) -> Unit raise @JniRuntime.JniError {
  m_cipher__init_certificate.invoke_void_i32_obj(
    self.0,
    opmode,
    certificate.as_certificate().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_cipher__init_certificate_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"init", b"(ILjava/security/cert/Certificate;Ljava/security/SecureRandom;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#init(int,%20java.security.cert.Certificate,%20java.security.SecureRandom)>
pub fn[T1 : @JavaSecurityCert.IsCertificate, T2 : @JavaSecurity.IsSecureRandom] Cipher::init_certificate_secure_random(
  self : Cipher,
  opmode : Int32,
  certificate : T1,
  random : T2,
) -> Unit raise @JniRuntime.JniError {
  let args = m_cipher__init_certificate_secure_random.borrow_args(3)
  args.set_i32(0, opmode)
  let held1 = certificate.as_certificate().as_jobject()
  args.set_obj(1, held1)
  let held2 = random.as_secure_random().as_jobject()
  args.set_obj(2, held2)
  m_cipher__init_certificate_secure_random.invoke_void(self.0, args)
  m_cipher__init_certificate_secure_random.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_cipher__init_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"init", b"(ILjava/security/Key;Ljava/security/SecureRandom;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#init(int,%20java.security.Key,%20java.security.SecureRandom)>
pub fn[T1 : @JavaSecurity.IsKey, T2 : @JavaSecurity.IsSecureRandom] Cipher::init_secure_random(
  self : Cipher,
  opmode : Int32,
  key : T1,
  random : T2,
) -> Unit raise @JniRuntime.JniError {
  let args = m_cipher__init_secure_random.borrow_args(3)
  args.set_i32(0, opmode)
  let held1 = key.as_key().as_jobject()
  args.set_obj(1, held1)
  let held2 = random.as_secure_random().as_jobject()
  args.set_obj(2, held2)
  m_cipher__init_secure_random.invoke_void(self.0, args)
  m_cipher__init_secure_random.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_cipher__iv : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"getIV", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getIV()>
pub fn Cipher::iv(self : Cipher) -> @JniRuntime.JByteArray? {
  let value = m_cipher__iv.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_cipher__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"<init>", b"(Ljavax/crypto/CipherSpi;Ljava/security/Provider;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#Cipher(javax.crypto.CipherSpi,%20java.security.Provider,%20java.lang.String)>
pub fn[T0 : IsCipherSpi, T1 : @JavaSecurity.IsProvider] Cipher::new(
  cipher_spi : T0,
  provider : T1,
  transformation : String,
) -> Cipher {
  let args = m_cipher__new.borrow_args(3)
  let held0 = cipher_spi.as_cipher_spi().as_jobject()
  args.set_obj(0, held0)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, transformation)
  let made = m_cipher__new.invoke_new(args)
  args.drop_locals()
  m_cipher__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Cipher::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Cipher::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cipher__parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"getParameters", b"()Ljava/security/AlgorithmParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getParameters()>
pub fn Cipher::parameters(self : Cipher) -> @JavaSecurity.AlgorithmParameters? {
  let value = m_cipher__parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.AlgorithmParameters::from_jobject(obj))
  }
}

///|
let m_cipher__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"getProvider", b"()Ljava/security/Provider;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getProvider()>
pub fn Cipher::provider(self : Cipher) -> @JavaSecurity.Provider? {
  let value = m_cipher__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Provider::from_jobject(obj))
  }
}

///|
let m_cipher__unwrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"unwrap", b"([BLjava/lang/String;I)Ljava/security/Key;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#unwrap(byte[],%20java.lang.String,%20int)>
pub fn Cipher::unwrap(
  self : Cipher,
  wrapped_key : @JniRuntime.JByteArray,
  wrapped_key_algorithm : String,
  wrapped_key_type : Int32,
) -> @JavaSecurity.Key? raise @JniRuntime.JniError {
  let args = m_cipher__unwrap.borrow_args(3)
  let held0 = wrapped_key.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, wrapped_key_algorithm)
  args.set_i32(2, wrapped_key_type)
  let value = m_cipher__unwrap.invoke_obj(self.0, args)
  args.drop_locals()
  m_cipher__unwrap.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Key::from_jobject(obj))
  }
}

///|
let m_cipher__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"update", b"([B)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#update(byte[])>
pub fn Cipher::update(
  self : Cipher,
  input : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray? {
  let value = m_cipher__update.invoke_obj_obj(self.0, input.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_cipher__update_aad : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"updateAAD", b"(Ljava/nio/ByteBuffer;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#updateAAD(java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] Cipher::update_aad(
  self : Cipher,
  src : T,
) -> Unit {
  m_cipher__update_aad.invoke_void_obj(
    self.0,
    src.as_byte_buffer().as_jobject(),
  )
}

///|
let m_cipher__update_aad_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"updateAAD", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#updateAAD(byte[])>
pub fn Cipher::update_aad_array_byte(
  self : Cipher,
  src : @JniRuntime.JByteArray,
) -> Unit {
  m_cipher__update_aad_array_byte.invoke_void_obj(self.0, src.as_jobject())
}

///|
let m_cipher__update_aad_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"updateAAD", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#updateAAD(byte[],%20int,%20int)>
pub fn Cipher::update_aad_array_byte_int_int(
  self : Cipher,
  src : @JniRuntime.JByteArray,
  offset : Int32,
  len : Int32,
) -> Unit {
  m_cipher__update_aad_array_byte_int_int.invoke_void_obj_i32_i32(
    self.0,
    src.as_jobject(),
    offset,
    len,
  )
}

///|
let m_cipher__update_byte_buffer_byte_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"update", b"(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#update(java.nio.ByteBuffer,%20java.nio.ByteBuffer)>
pub fn[T0 : @JavaNio.IsByteBuffer, T1 : @JavaNio.IsByteBuffer] Cipher::update_byte_buffer_byte_buffer(
  self : Cipher,
  input : T0,
  output_ : T1,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_cipher__update_byte_buffer_byte_buffer.borrow_args(2)
  let held0 = input.as_byte_buffer().as_jobject()
  args.set_obj(0, held0)
  let held1 = output_.as_byte_buffer().as_jobject()
  args.set_obj(1, held1)
  let value = m_cipher__update_byte_buffer_byte_buffer.invoke_i32(self.0, args)
  m_cipher__update_byte_buffer_byte_buffer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_cipher__update_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"update", b"([BII)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#update(byte[],%20int,%20int)>
pub fn Cipher::update_int_int(
  self : Cipher,
  input : @JniRuntime.JByteArray,
  input_offset : Int32,
  input_len : Int32,
) -> @JniRuntime.JByteArray? {
  let args = m_cipher__update_int_int.borrow_args(3)
  let held0 = input.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, input_offset)
  args.set_i32(2, input_len)
  let value = m_cipher__update_int_int.invoke_obj(self.0, args)
  m_cipher__update_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_cipher__update_int_int_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"update", b"([BII[B)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#update(byte[],%20int,%20int,%20byte[])>
pub fn Cipher::update_int_int_array_byte(
  self : Cipher,
  input : @JniRuntime.JByteArray,
  input_offset : Int32,
  input_len : Int32,
  output_ : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_cipher__update_int_int_array_byte.borrow_args(4)
  let held0 = input.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, input_offset)
  args.set_i32(2, input_len)
  let held3 = output_.as_jobject()
  args.set_obj(3, held3)
  let value = m_cipher__update_int_int_array_byte.invoke_i32(self.0, args)
  m_cipher__update_int_int_array_byte.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  value
}

///|
let m_cipher__update_int_int_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"update", b"([BII[BI)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#update(byte[],%20int,%20int,%20byte[],%20int)>
pub fn Cipher::update_int_int_array_byte_int(
  self : Cipher,
  input : @JniRuntime.JByteArray,
  input_offset : Int32,
  input_len : Int32,
  output_ : @JniRuntime.JByteArray,
  output_offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_cipher__update_int_int_array_byte_int.borrow_args(5)
  let held0 = input.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, input_offset)
  args.set_i32(2, input_len)
  let held3 = output_.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, output_offset)
  let value = m_cipher__update_int_int_array_byte_int.invoke_i32(self.0, args)
  m_cipher__update_int_int_array_byte_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  value
}

///|
let m_cipher__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/Cipher", b"wrap", b"(Ljava/security/Key;)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#wrap(java.security.Key)>
pub fn[T : @JavaSecurity.IsKey] Cipher::wrap(
  self : Cipher,
  key : T,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_cipher__wrap.invoke_obj_obj(self.0, key.as_key().as_jobject())
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Cipher::cast(obj : T) -> Cipher? {
  @JniRuntime.cast(obj.as_jobject())
}
