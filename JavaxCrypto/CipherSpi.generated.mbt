///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi>
/// java: javax.crypto.CipherSpi
pub struct CipherSpi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CipherSpi with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CipherSpi with fn from_jobject(obj) {
  CipherSpi(obj)
}

///|
pub impl @JniRuntime.JavaObject for CipherSpi with fn static_class_name() {
  Some(b"javax/crypto/CipherSpi")
}

///|
pub impl Eq for CipherSpi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CipherSpi with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CipherSpi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CipherSpi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CipherSpi with Eq::{equal, not_equal}

///|
pub extend CipherSpi with Hash::{hash_combine, hash}

///|
pub extend CipherSpi with Show::{output, to_string}

///|
pub impl @debug.Debug for CipherSpi with fn to_repr(self) {
  @debug.Repr::opaque_("CipherSpi", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CipherSpi with @debug.Debug::{to_repr}

///|
pub(open) trait IsCipherSpi {
  fn as_cipher_spi(Self) -> CipherSpi
}

///|
pub impl IsCipherSpi for CipherSpi with fn as_cipher_spi(self) {
  self
}

///|
pub extend CipherSpi with IsCipherSpi::{as_cipher_spi}

///|
pub impl @JavaLang.IsObject for CipherSpi with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CipherSpi with @JavaLang.IsObject::{as_object}

///|
let m_cipher_spi__engine_do_final : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineDoFinal", b"(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineDoFinal(java.nio.ByteBuffer,%20java.nio.ByteBuffer)>
pub fn[T0 : @JavaNio.IsByteBuffer, T1 : @JavaNio.IsByteBuffer] CipherSpi::engine_do_final(
  self : CipherSpi,
  input : T0,
  output_ : T1,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_cipher_spi__engine_do_final.borrow_args(2)
  let held0 = input.as_byte_buffer().as_jobject()
  args.set_obj(0, held0)
  let held1 = output_.as_byte_buffer().as_jobject()
  args.set_obj(1, held1)
  let value = m_cipher_spi__engine_do_final.invoke_i32(self.0, args)
  m_cipher_spi__engine_do_final.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_cipher_spi__engine_do_final_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineDoFinal", b"([BII)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineDoFinal(byte[],%20int,%20int)>
pub fn CipherSpi::engine_do_final_array_byte_int_int(
  self : CipherSpi,
  arg0 : @JniRuntime.JByteArray,
  arg1 : Int32,
  arg2 : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let args = m_cipher_spi__engine_do_final_array_byte_int_int.borrow_args(3)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  let value = m_cipher_spi__engine_do_final_array_byte_int_int.invoke_obj(
    self.0,
    args,
  )
  m_cipher_spi__engine_do_final_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_cipher_spi__engine_do_final_array_byte_int_int_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineDoFinal", b"([BII[BI)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineDoFinal(byte[],%20int,%20int,%20byte[],%20int)>
pub fn CipherSpi::engine_do_final_array_byte_int_int_array_byte_int(
  self : CipherSpi,
  arg0 : @JniRuntime.JByteArray,
  arg1 : Int32,
  arg2 : Int32,
  arg3 : @JniRuntime.JByteArray,
  arg4 : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_cipher_spi__engine_do_final_array_byte_int_int_array_byte_int.borrow_args(
    5,
  )
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  let held3 = arg3.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, arg4)
  let value = m_cipher_spi__engine_do_final_array_byte_int_int_array_byte_int.invoke_i32(
    self.0,
    args,
  )
  m_cipher_spi__engine_do_final_array_byte_int_int_array_byte_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  value
}

///|
let m_cipher_spi__engine_get_block_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineGetBlockSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineGetBlockSize()>
pub fn CipherSpi::engine_get_block_size(self : CipherSpi) -> Int32 {
  let value = m_cipher_spi__engine_get_block_size.invoke_i32_0(self.0)
  value
}

///|
let m_cipher_spi__engine_get_iv : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineGetIV", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineGetIV()>
pub fn CipherSpi::engine_get_iv(self : CipherSpi) -> @JniRuntime.JByteArray? {
  let value = m_cipher_spi__engine_get_iv.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_cipher_spi__engine_get_key_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineGetKeySize", b"(Ljava/security/Key;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineGetKeySize(java.security.Key)>
pub fn[T : @JavaSecurity.IsKey] CipherSpi::engine_get_key_size(
  self : CipherSpi,
  key : T,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_cipher_spi__engine_get_key_size.invoke_i32_obj(
    self.0,
    key.as_key().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_cipher_spi__engine_get_output_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineGetOutputSize", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineGetOutputSize(int)>
pub fn CipherSpi::engine_get_output_size(
  self : CipherSpi,
  arg0 : Int32,
) -> Int32 {
  let value = m_cipher_spi__engine_get_output_size.invoke_i32_i32(self.0, arg0)
  value
}

///|
let m_cipher_spi__engine_get_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineGetParameters", b"()Ljava/security/AlgorithmParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineGetParameters()>
pub fn CipherSpi::engine_get_parameters(
  self : CipherSpi,
) -> @JavaSecurity.AlgorithmParameters? {
  let value = m_cipher_spi__engine_get_parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.AlgorithmParameters::from_jobject(obj))
  }
}

///|
let m_cipher_spi__engine_init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineInit", b"(ILjava/security/Key;Ljava/security/SecureRandom;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineInit(int,%20java.security.Key,%20java.security.SecureRandom)>
pub fn[T1 : @JavaSecurity.IsKey, T2 : @JavaSecurity.IsSecureRandom] CipherSpi::engine_init(
  self : CipherSpi,
  arg0 : Int32,
  arg1 : T1,
  arg2 : T2,
) -> Unit raise @JniRuntime.JniError {
  let args = m_cipher_spi__engine_init.borrow_args(3)
  args.set_i32(0, arg0)
  let held1 = arg1.as_key().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_secure_random().as_jobject()
  args.set_obj(2, held2)
  m_cipher_spi__engine_init.invoke_void(self.0, args)
  m_cipher_spi__engine_init.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_cipher_spi__engine_init_algorithm_parameter_spec_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineInit", b"(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;Ljava/security/SecureRandom;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineInit(int,%20java.security.Key,%20java.security.spec.AlgorithmParameterSpec,%20java.security.SecureRandom)>
pub fn[
  T1 : @JavaSecurity.IsKey,
  T2 : @JavaSecuritySpec.IsAlgorithmParameterSpec,
  T3 : @JavaSecurity.IsSecureRandom,
] CipherSpi::engine_init_algorithm_parameter_spec_secure_random(
  self : CipherSpi,
  arg0 : Int32,
  arg1 : T1,
  arg2 : T2,
  arg3 : T3,
) -> Unit raise @JniRuntime.JniError {
  let args = m_cipher_spi__engine_init_algorithm_parameter_spec_secure_random.borrow_args(
    4,
  )
  args.set_i32(0, arg0)
  let held1 = arg1.as_key().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_algorithm_parameter_spec().as_jobject()
  args.set_obj(2, held2)
  let held3 = arg3.as_secure_random().as_jobject()
  args.set_obj(3, held3)
  m_cipher_spi__engine_init_algorithm_parameter_spec_secure_random.invoke_void(
    self.0,
    args,
  )
  m_cipher_spi__engine_init_algorithm_parameter_spec_secure_random.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_cipher_spi__engine_init_algorithm_parameters_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineInit", b"(ILjava/security/Key;Ljava/security/AlgorithmParameters;Ljava/security/SecureRandom;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineInit(int,%20java.security.Key,%20java.security.AlgorithmParameters,%20java.security.SecureRandom)>
pub fn[
  T1 : @JavaSecurity.IsKey,
  T2 : @JavaSecurity.IsAlgorithmParameters,
  T3 : @JavaSecurity.IsSecureRandom,
] CipherSpi::engine_init_algorithm_parameters_secure_random(
  self : CipherSpi,
  arg0 : Int32,
  arg1 : T1,
  arg2 : T2,
  arg3 : T3,
) -> Unit raise @JniRuntime.JniError {
  let args = m_cipher_spi__engine_init_algorithm_parameters_secure_random.borrow_args(
    4,
  )
  args.set_i32(0, arg0)
  let held1 = arg1.as_key().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_algorithm_parameters().as_jobject()
  args.set_obj(2, held2)
  let held3 = arg3.as_secure_random().as_jobject()
  args.set_obj(3, held3)
  m_cipher_spi__engine_init_algorithm_parameters_secure_random.invoke_void(
    self.0,
    args,
  )
  m_cipher_spi__engine_init_algorithm_parameters_secure_random.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_cipher_spi__engine_set_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineSetMode", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineSetMode(java.lang.String)>
pub fn CipherSpi::engine_set_mode(
  self : CipherSpi,
  arg0 : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_cipher_spi__engine_set_mode.borrow_args(1)
  args.set_string(0, arg0)
  m_cipher_spi__engine_set_mode.invoke_void(self.0, args)
  args.drop_locals()
  m_cipher_spi__engine_set_mode.release_args()
  @JniRuntime.check_jni()
}

///|
let m_cipher_spi__engine_set_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineSetPadding", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineSetPadding(java.lang.String)>
pub fn CipherSpi::engine_set_padding(
  self : CipherSpi,
  arg0 : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_cipher_spi__engine_set_padding.borrow_args(1)
  args.set_string(0, arg0)
  m_cipher_spi__engine_set_padding.invoke_void(self.0, args)
  args.drop_locals()
  m_cipher_spi__engine_set_padding.release_args()
  @JniRuntime.check_jni()
}

///|
let m_cipher_spi__engine_unwrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineUnwrap", b"([BLjava/lang/String;I)Ljava/security/Key;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineUnwrap(byte[],%20java.lang.String,%20int)>
pub fn CipherSpi::engine_unwrap(
  self : CipherSpi,
  wrapped_key : @JniRuntime.JByteArray,
  wrapped_key_algorithm : String,
  wrapped_key_type : Int32,
) -> @JavaSecurity.Key? raise @JniRuntime.JniError {
  let args = m_cipher_spi__engine_unwrap.borrow_args(3)
  let held0 = wrapped_key.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, wrapped_key_algorithm)
  args.set_i32(2, wrapped_key_type)
  let value = m_cipher_spi__engine_unwrap.invoke_obj(self.0, args)
  args.drop_locals()
  m_cipher_spi__engine_unwrap.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Key::from_jobject(obj))
  }
}

///|
let m_cipher_spi__engine_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineUpdate", b"(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineUpdate(java.nio.ByteBuffer,%20java.nio.ByteBuffer)>
pub fn[T0 : @JavaNio.IsByteBuffer, T1 : @JavaNio.IsByteBuffer] CipherSpi::engine_update(
  self : CipherSpi,
  input : T0,
  output_ : T1,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_cipher_spi__engine_update.borrow_args(2)
  let held0 = input.as_byte_buffer().as_jobject()
  args.set_obj(0, held0)
  let held1 = output_.as_byte_buffer().as_jobject()
  args.set_obj(1, held1)
  let value = m_cipher_spi__engine_update.invoke_i32(self.0, args)
  m_cipher_spi__engine_update.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_cipher_spi__engine_update_aad : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineUpdateAAD", b"(Ljava/nio/ByteBuffer;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineUpdateAAD(java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] CipherSpi::engine_update_aad(
  self : CipherSpi,
  src : T,
) -> Unit {
  m_cipher_spi__engine_update_aad.invoke_void_obj(
    self.0,
    src.as_byte_buffer().as_jobject(),
  )
}

///|
let m_cipher_spi__engine_update_aad_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineUpdateAAD", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineUpdateAAD(byte[],%20int,%20int)>
pub fn CipherSpi::engine_update_aad_array_byte_int_int(
  self : CipherSpi,
  src : @JniRuntime.JByteArray,
  offset : Int32,
  len : Int32,
) -> Unit {
  m_cipher_spi__engine_update_aad_array_byte_int_int.invoke_void_obj_i32_i32(
    self.0,
    src.as_jobject(),
    offset,
    len,
  )
}

///|
let m_cipher_spi__engine_update_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineUpdate", b"([BII)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineUpdate(byte[],%20int,%20int)>
pub fn CipherSpi::engine_update_array_byte_int_int(
  self : CipherSpi,
  arg0 : @JniRuntime.JByteArray,
  arg1 : Int32,
  arg2 : Int32,
) -> @JniRuntime.JByteArray? {
  let args = m_cipher_spi__engine_update_array_byte_int_int.borrow_args(3)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  let value = m_cipher_spi__engine_update_array_byte_int_int.invoke_obj(
    self.0,
    args,
  )
  m_cipher_spi__engine_update_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_cipher_spi__engine_update_array_byte_int_int_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineUpdate", b"([BII[BI)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineUpdate(byte[],%20int,%20int,%20byte[],%20int)>
pub fn CipherSpi::engine_update_array_byte_int_int_array_byte_int(
  self : CipherSpi,
  arg0 : @JniRuntime.JByteArray,
  arg1 : Int32,
  arg2 : Int32,
  arg3 : @JniRuntime.JByteArray,
  arg4 : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_cipher_spi__engine_update_array_byte_int_int_array_byte_int.borrow_args(
    5,
  )
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  let held3 = arg3.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, arg4)
  let value = m_cipher_spi__engine_update_array_byte_int_int_array_byte_int.invoke_i32(
    self.0,
    args,
  )
  m_cipher_spi__engine_update_array_byte_int_int_array_byte_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  value
}

///|
let m_cipher_spi__engine_wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"engineWrap", b"(Ljava/security/Key;)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#engineWrap(java.security.Key)>
pub fn[T : @JavaSecurity.IsKey] CipherSpi::engine_wrap(
  self : CipherSpi,
  key : T,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_cipher_spi__engine_wrap.invoke_obj_obj(
    self.0,
    key.as_key().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_cipher_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherSpi", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherSpi#CipherSpi()>
pub fn CipherSpi::new() -> CipherSpi {
  let made = m_cipher_spi__new.invoke_new_0()
  match made {
    Some(obj) => CipherSpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CipherSpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CipherSpi::cast(obj : T) -> CipherSpi? {
  @JniRuntime.cast(obj.as_jobject())
}
