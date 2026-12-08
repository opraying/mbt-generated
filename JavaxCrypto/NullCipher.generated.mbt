///|
/// Docs: <https://developer.android.com/reference/javax/crypto/NullCipher>
/// java: javax.crypto.NullCipher
pub struct NullCipher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NullCipher with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NullCipher with fn from_jobject(obj) {
  NullCipher(obj)
}

///|
pub impl @JniRuntime.JavaObject for NullCipher with fn static_class_name() {
  Some(b"javax/crypto/NullCipher")
}

///|
pub impl Eq for NullCipher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NullCipher with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NullCipher with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NullCipher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NullCipher with Eq::{equal, not_equal}

///|
pub extend NullCipher with Hash::{hash_combine, hash}

///|
pub extend NullCipher with Show::{output, to_string}

///|
pub impl @debug.Debug for NullCipher with fn to_repr(self) {
  @debug.Repr::opaque_("NullCipher", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NullCipher with @debug.Debug::{to_repr}

///|
pub(open) trait IsNullCipher {
  fn as_null_cipher(Self) -> NullCipher
}

///|
pub impl IsNullCipher for NullCipher with fn as_null_cipher(self) {
  self
}

///|
pub extend NullCipher with IsNullCipher::{as_null_cipher}

///|
pub impl @JavaLang.IsObject for NullCipher with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NullCipher with @JavaLang.IsObject::{as_object}

///|
pub impl IsCipher for NullCipher with fn as_cipher(self) {
  Cipher::from_jobject(self.0)
}

///|
pub extend NullCipher with IsCipher::{as_cipher}

///|
let m_null_cipher__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/NullCipher", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/NullCipher#NullCipher()>
pub fn NullCipher::new() -> NullCipher {
  let made = m_null_cipher__new.invoke_new_0()
  match made {
    Some(obj) => NullCipher::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NullCipher::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NullCipher::cast(obj : T) -> NullCipher? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getProvider()>
pub fn NullCipher::provider(self : NullCipher) -> @JavaSecurity.Provider? {
  self.as_cipher().provider()
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getAlgorithm()>
pub fn NullCipher::algorithm(self : NullCipher) -> String? {
  self.as_cipher().algorithm()
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getBlockSize()>
pub fn NullCipher::block_size(self : NullCipher) -> Int32 {
  self.as_cipher().block_size()
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getOutputSize(int)>
pub fn NullCipher::get_output_size(
  self : NullCipher,
  input_len : Int32,
) -> Int32 {
  self.as_cipher().get_output_size(input_len)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getIV()>
pub fn NullCipher::iv(self : NullCipher) -> @JniRuntime.JByteArray? {
  self.as_cipher().iv()
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getParameters()>
pub fn NullCipher::parameters(
  self : NullCipher,
) -> @JavaSecurity.AlgorithmParameters? {
  self.as_cipher().parameters()
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#getExemptionMechanism()>
pub fn NullCipher::exemption_mechanism(
  self : NullCipher,
) -> ExemptionMechanism? {
  self.as_cipher().exemption_mechanism()
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#init(int,%20java.security.Key)>
pub fn[T : @JavaSecurity.IsKey] NullCipher::init(
  self : NullCipher,
  opmode : Int32,
  key : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_cipher().init(opmode, key)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#init(int,%20java.security.Key,%20java.security.SecureRandom)>
pub fn[T1 : @JavaSecurity.IsKey, T2 : @JavaSecurity.IsSecureRandom] NullCipher::init_secure_random(
  self : NullCipher,
  opmode : Int32,
  key : T1,
  random : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_cipher().init_secure_random(opmode, key, random)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#init(int,%20java.security.Key,%20java.security.spec.AlgorithmParameterSpec)>
pub fn[
  T1 : @JavaSecurity.IsKey,
  T2 : @JavaSecuritySpec.IsAlgorithmParameterSpec,
] NullCipher::init_algorithm_parameter_spec(
  self : NullCipher,
  opmode : Int32,
  key : T1,
  params : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_cipher().init_algorithm_parameter_spec(opmode, key, params)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#init(int,%20java.security.Key,%20java.security.spec.AlgorithmParameterSpec,%20java.security.SecureRandom)>
pub fn[
  T1 : @JavaSecurity.IsKey,
  T2 : @JavaSecuritySpec.IsAlgorithmParameterSpec,
  T3 : @JavaSecurity.IsSecureRandom,
] NullCipher::init_algorithm_parameter_spec_secure_random(
  self : NullCipher,
  opmode : Int32,
  key : T1,
  params : T2,
  random : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_cipher()
  .init_algorithm_parameter_spec_secure_random(opmode, key, params, random)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#init(int,%20java.security.Key,%20java.security.AlgorithmParameters)>
pub fn[T1 : @JavaSecurity.IsKey, T2 : @JavaSecurity.IsAlgorithmParameters] NullCipher::init_algorithm_parameters(
  self : NullCipher,
  opmode : Int32,
  key : T1,
  params : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_cipher().init_algorithm_parameters(opmode, key, params)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#init(int,%20java.security.Key,%20java.security.AlgorithmParameters,%20java.security.SecureRandom)>
pub fn[
  T1 : @JavaSecurity.IsKey,
  T2 : @JavaSecurity.IsAlgorithmParameters,
  T3 : @JavaSecurity.IsSecureRandom,
] NullCipher::init_algorithm_parameters_secure_random(
  self : NullCipher,
  opmode : Int32,
  key : T1,
  params : T2,
  random : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_cipher()
  .init_algorithm_parameters_secure_random(opmode, key, params, random)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#init(int,%20java.security.cert.Certificate)>
pub fn[T : @JavaSecurityCert.IsCertificate] NullCipher::init_certificate(
  self : NullCipher,
  opmode : Int32,
  certificate : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_cipher().init_certificate(opmode, certificate)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#init(int,%20java.security.cert.Certificate,%20java.security.SecureRandom)>
pub fn[T1 : @JavaSecurityCert.IsCertificate, T2 : @JavaSecurity.IsSecureRandom] NullCipher::init_certificate_secure_random(
  self : NullCipher,
  opmode : Int32,
  certificate : T1,
  random : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_cipher().init_certificate_secure_random(opmode, certificate, random)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#update(byte[])>
pub fn NullCipher::update(
  self : NullCipher,
  input : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray? {
  self.as_cipher().update(input)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#update(byte[],%20int,%20int)>
pub fn NullCipher::update_int_int(
  self : NullCipher,
  input : @JniRuntime.JByteArray,
  input_offset : Int32,
  input_len : Int32,
) -> @JniRuntime.JByteArray? {
  self.as_cipher().update_int_int(input, input_offset, input_len)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#update(byte[],%20int,%20int,%20byte[])>
pub fn NullCipher::update_int_int_array_byte(
  self : NullCipher,
  input : @JniRuntime.JByteArray,
  input_offset : Int32,
  input_len : Int32,
  output_ : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_cipher()
  .update_int_int_array_byte(input, input_offset, input_len, output_)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#update(byte[],%20int,%20int,%20byte[],%20int)>
pub fn NullCipher::update_int_int_array_byte_int(
  self : NullCipher,
  input : @JniRuntime.JByteArray,
  input_offset : Int32,
  input_len : Int32,
  output_ : @JniRuntime.JByteArray,
  output_offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_cipher()
  .update_int_int_array_byte_int(
    input, input_offset, input_len, output_, output_offset,
  )
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#update(java.nio.ByteBuffer,%20java.nio.ByteBuffer)>
pub fn[T0 : @JavaNio.IsByteBuffer, T1 : @JavaNio.IsByteBuffer] NullCipher::update_byte_buffer_byte_buffer(
  self : NullCipher,
  input : T0,
  output_ : T1,
) -> Int32 raise @JniRuntime.JniError {
  self.as_cipher().update_byte_buffer_byte_buffer(input, output_)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#doFinal()>
pub fn NullCipher::do_final(
  self : NullCipher,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_cipher().do_final()
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#doFinal(byte[],%20int)>
pub fn NullCipher::do_final_array_byte_int(
  self : NullCipher,
  output_ : @JniRuntime.JByteArray,
  output_offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_cipher().do_final_array_byte_int(output_, output_offset)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#doFinal(byte[])>
pub fn NullCipher::do_final_array_byte(
  self : NullCipher,
  input : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_cipher().do_final_array_byte(input)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#doFinal(byte[],%20int,%20int)>
pub fn NullCipher::do_final_array_byte_int_int(
  self : NullCipher,
  input : @JniRuntime.JByteArray,
  input_offset : Int32,
  input_len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_cipher().do_final_array_byte_int_int(input, input_offset, input_len)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#doFinal(byte[],%20int,%20int,%20byte[])>
pub fn NullCipher::do_final_array_byte_int_int_array_byte(
  self : NullCipher,
  input : @JniRuntime.JByteArray,
  input_offset : Int32,
  input_len : Int32,
  output_ : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_cipher()
  .do_final_array_byte_int_int_array_byte(
    input, input_offset, input_len, output_,
  )
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#doFinal(byte[],%20int,%20int,%20byte[],%20int)>
pub fn NullCipher::do_final_array_byte_int_int_array_byte_int(
  self : NullCipher,
  input : @JniRuntime.JByteArray,
  input_offset : Int32,
  input_len : Int32,
  output_ : @JniRuntime.JByteArray,
  output_offset : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_cipher()
  .do_final_array_byte_int_int_array_byte_int(
    input, input_offset, input_len, output_, output_offset,
  )
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#doFinal(java.nio.ByteBuffer,%20java.nio.ByteBuffer)>
pub fn[T0 : @JavaNio.IsByteBuffer, T1 : @JavaNio.IsByteBuffer] NullCipher::do_final_byte_buffer_byte_buffer(
  self : NullCipher,
  input : T0,
  output_ : T1,
) -> Int32 raise @JniRuntime.JniError {
  self.as_cipher().do_final_byte_buffer_byte_buffer(input, output_)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#wrap(java.security.Key)>
pub fn[T : @JavaSecurity.IsKey] NullCipher::wrap(
  self : NullCipher,
  key : T,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_cipher().wrap(key)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#unwrap(byte[],%20java.lang.String,%20int)>
pub fn NullCipher::unwrap(
  self : NullCipher,
  wrapped_key : @JniRuntime.JByteArray,
  wrapped_key_algorithm : String,
  wrapped_key_type : Int32,
) -> @JavaSecurity.Key? raise @JniRuntime.JniError {
  self.as_cipher().unwrap(wrapped_key, wrapped_key_algorithm, wrapped_key_type)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#updateAAD(byte[])>
pub fn NullCipher::update_aad_array_byte(
  self : NullCipher,
  src : @JniRuntime.JByteArray,
) -> Unit {
  self.as_cipher().update_aad_array_byte(src)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#updateAAD(byte[],%20int,%20int)>
pub fn NullCipher::update_aad_array_byte_int_int(
  self : NullCipher,
  src : @JniRuntime.JByteArray,
  offset : Int32,
  len : Int32,
) -> Unit {
  self.as_cipher().update_aad_array_byte_int_int(src, offset, len)
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/Cipher#updateAAD(java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] NullCipher::update_aad(
  self : NullCipher,
  src : T,
) -> Unit {
  self.as_cipher().update_aad(src)
}
