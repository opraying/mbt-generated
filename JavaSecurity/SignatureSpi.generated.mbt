///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi>
/// java: java.security.SignatureSpi
pub struct SignatureSpi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SignatureSpi with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SignatureSpi with fn from_jobject(obj) {
  SignatureSpi(obj)
}

///|
pub impl @JniRuntime.JavaObject for SignatureSpi with fn static_class_name() {
  Some(b"java/security/SignatureSpi")
}

///|
pub impl Eq for SignatureSpi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SignatureSpi with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SignatureSpi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SignatureSpi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SignatureSpi with Eq::{equal, not_equal}

///|
pub extend SignatureSpi with Hash::{hash_combine, hash}

///|
pub extend SignatureSpi with Show::{output, to_string}

///|
pub impl @debug.Debug for SignatureSpi with fn to_repr(self) {
  @debug.Repr::opaque_("SignatureSpi", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SignatureSpi with @debug.Debug::{to_repr}

///|
pub(open) trait IsSignatureSpi {
  fn as_signature_spi(Self) -> SignatureSpi
}

///|
pub impl IsSignatureSpi for SignatureSpi with fn as_signature_spi(self) {
  self
}

///|
pub extend SignatureSpi with IsSignatureSpi::{as_signature_spi}

///|
pub fn SignatureSpi::as_object(self : SignatureSpi) -> @JniRuntime.JObject {
  self.0
}

///|
let f_signature_spi__app_random : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/SignatureSpi", b"appRandom", b"Ljava/security/SecureRandom;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#appRandom>
pub fn SignatureSpi::get_app_random(self : SignatureSpi) -> SecureRandom? {
  match f_signature_spi__app_random.get_obj(self.0) {
    None => None
    Some(obj) => Some(SecureRandom::from_jobject(obj))
  }
}

///|
pub fn SignatureSpi::set_app_random(
  self : SignatureSpi,
  value : SecureRandom,
) -> Unit {
  f_signature_spi__app_random.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_signature_spi__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureSpi", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#clone()>
pub fn SignatureSpi::clone(
  self : SignatureSpi,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  let value = m_signature_spi__clone.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_signature_spi__engine_get_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureSpi", b"engineGetParameter", b"(Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineGetParameter(java.lang.String)>
pub fn SignatureSpi::engine_get_parameter(
  self : SignatureSpi,
  arg0 : String,
) -> @JniRuntime.JObject? {
  let args = m_signature_spi__engine_get_parameter.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_signature_spi__engine_get_parameter.invoke_obj(self.0, args)
  args.drop_locals()
  m_signature_spi__engine_get_parameter.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_signature_spi__engine_get_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureSpi", b"engineGetParameters", b"()Ljava/security/AlgorithmParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineGetParameters()>
pub fn SignatureSpi::engine_get_parameters(
  self : SignatureSpi,
) -> AlgorithmParameters? {
  let value = m_signature_spi__engine_get_parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AlgorithmParameters::from_jobject(obj))
  }
}

///|
let m_signature_spi__engine_init_sign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureSpi", b"engineInitSign", b"(Ljava/security/PrivateKey;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineInitSign(java.security.PrivateKey)>
pub fn[T : IsPrivateKey] SignatureSpi::engine_init_sign(
  self : SignatureSpi,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  m_signature_spi__engine_init_sign.invoke_void_obj(
    self.0,
    arg0.as_private_key().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_signature_spi__engine_init_sign_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureSpi", b"engineInitSign", b"(Ljava/security/PrivateKey;Ljava/security/SecureRandom;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineInitSign(java.security.PrivateKey,%20java.security.SecureRandom)>
pub fn[T0 : IsPrivateKey, T1 : IsSecureRandom] SignatureSpi::engine_init_sign_secure_random(
  self : SignatureSpi,
  private_key : T0,
  random : T1,
) -> Unit raise @JniRuntime.JniError {
  m_signature_spi__engine_init_sign_secure_random.invoke_void_obj_obj(
    self.0,
    private_key.as_private_key().as_jobject(),
    random.as_secure_random().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_signature_spi__engine_init_verify : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureSpi", b"engineInitVerify", b"(Ljava/security/PublicKey;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineInitVerify(java.security.PublicKey)>
pub fn[T : IsPublicKey] SignatureSpi::engine_init_verify(
  self : SignatureSpi,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  m_signature_spi__engine_init_verify.invoke_void_obj(
    self.0,
    arg0.as_public_key().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_signature_spi__engine_set_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureSpi", b"engineSetParameter", b"(Ljava/security/spec/AlgorithmParameterSpec;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineSetParameter(java.security.spec.AlgorithmParameterSpec)>
pub fn[T : @JavaSecuritySpec.IsAlgorithmParameterSpec] SignatureSpi::engine_set_parameter(
  self : SignatureSpi,
  params : T,
) -> Unit raise @JniRuntime.JniError {
  m_signature_spi__engine_set_parameter.invoke_void_obj(
    self.0,
    params.as_algorithm_parameter_spec().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_signature_spi__engine_set_parameter_string_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureSpi", b"engineSetParameter", b"(Ljava/lang/String;Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineSetParameter(java.lang.String,%20java.lang.Object)>
pub fn SignatureSpi::engine_set_parameter_string_object(
  self : SignatureSpi,
  arg0 : String,
  arg1 : @JniRuntime.JObject,
) -> Unit {
  let args = m_signature_spi__engine_set_parameter_string_object.borrow_args(2)
  args.set_string(0, arg0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  m_signature_spi__engine_set_parameter_string_object.invoke_void(self.0, args)
  args.drop_locals()
  m_signature_spi__engine_set_parameter_string_object.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_signature_spi__engine_sign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureSpi", b"engineSign", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineSign()>
pub fn SignatureSpi::engine_sign(
  self : SignatureSpi,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_signature_spi__engine_sign.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_signature_spi__engine_sign_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureSpi", b"engineSign", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineSign(byte[],%20int,%20int)>
pub fn SignatureSpi::engine_sign_array_byte_int_int(
  self : SignatureSpi,
  outbuf : @JniRuntime.JByteArray,
  offset : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_signature_spi__engine_sign_array_byte_int_int.borrow_args(3)
  let held0 = outbuf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, len)
  let value = m_signature_spi__engine_sign_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_signature_spi__engine_sign_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_signature_spi__engine_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureSpi", b"engineUpdate", b"(Ljava/nio/ByteBuffer;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineUpdate(java.nio.ByteBuffer)>
pub fn SignatureSpi::engine_update(
  self : SignatureSpi,
  input : @JniRuntime.JObject,
) -> Unit {
  m_signature_spi__engine_update.invoke_void_obj(self.0, input.as_jobject())
}

///|
let m_signature_spi__engine_update_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureSpi", b"engineUpdate", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineUpdate(byte[],%20int,%20int)>
pub fn SignatureSpi::engine_update_array_byte_int_int(
  self : SignatureSpi,
  arg0 : @JniRuntime.JByteArray,
  arg1 : Int32,
  arg2 : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_signature_spi__engine_update_array_byte_int_int.invoke_void_obj_i32_i32(
    self.0,
    arg0.as_jobject(),
    arg1,
    arg2,
  )
  @JniRuntime.check_jni()
}

///|
let m_signature_spi__engine_update_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureSpi", b"engineUpdate", b"(B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineUpdate(byte)>
pub fn SignatureSpi::engine_update_byte(
  self : SignatureSpi,
  arg0 : Byte,
) -> Unit raise @JniRuntime.JniError {
  let args = m_signature_spi__engine_update_byte.borrow_args(1)
  args.set_byte(0, arg0)
  m_signature_spi__engine_update_byte.invoke_void(self.0, args)
  m_signature_spi__engine_update_byte.release_args()
  @JniRuntime.check_jni()
}

///|
let m_signature_spi__engine_verify : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureSpi", b"engineVerify", b"([B)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineVerify(byte[])>
pub fn SignatureSpi::engine_verify(
  self : SignatureSpi,
  arg0 : @JniRuntime.JByteArray,
) -> Bool raise @JniRuntime.JniError {
  let value = m_signature_spi__engine_verify.invoke_bool_obj(
    self.0,
    arg0.as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_signature_spi__engine_verify_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureSpi", b"engineVerify", b"([BII)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineVerify(byte[],%20int,%20int)>
pub fn SignatureSpi::engine_verify_int_int(
  self : SignatureSpi,
  sig_bytes : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Bool raise @JniRuntime.JniError {
  let args = m_signature_spi__engine_verify_int_int.borrow_args(3)
  let held0 = sig_bytes.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_signature_spi__engine_verify_int_int.invoke_bool(self.0, args)
  m_signature_spi__engine_verify_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_signature_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignatureSpi", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#SignatureSpi()>
pub fn SignatureSpi::new() -> SignatureSpi {
  let made = m_signature_spi__new.invoke_new_0()
  match made {
    Some(obj) => SignatureSpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SignatureSpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SignatureSpi::cast(obj : T) -> SignatureSpi? {
  @JniRuntime.cast(obj.as_jobject())
}
