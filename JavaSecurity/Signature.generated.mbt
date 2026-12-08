///|
/// Docs: <https://developer.android.com/reference/java/security/Signature>
/// java: java.security.Signature
pub struct Signature(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Signature with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Signature with fn from_jobject(obj) {
  Signature(obj)
}

///|
pub impl @JniRuntime.JavaObject for Signature with fn static_class_name() {
  Some(b"java/security/Signature")
}

///|
pub impl Eq for Signature with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Signature with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Signature with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Signature with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Signature with Eq::{equal, not_equal}

///|
pub extend Signature with Hash::{hash_combine, hash}

///|
pub extend Signature with Show::{output, to_string}

///|
pub impl @debug.Debug for Signature with fn to_repr(self) {
  @debug.Repr::opaque_("Signature", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Signature with @debug.Debug::{to_repr}

///|
pub(open) trait IsSignature {
  fn as_signature(Self) -> Signature
}

///|
pub impl IsSignature for Signature with fn as_signature(self) {
  self
}

///|
pub extend Signature with IsSignature::{as_signature}

///|
pub fn Signature::as_object(self : Signature) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsSignatureSpi for Signature with fn as_signature_spi(self) {
  SignatureSpi::from_jobject(self.0)
}

///|
pub extend Signature with IsSignatureSpi::{as_signature_spi}

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#SIGN>
pub const Signature_SIGN : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#UNINITIALIZED>
pub const Signature_UNINITIALIZED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#VERIFY>
pub const Signature_VERIFY : Int32 = 3

///|
let f_signature__state : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/Signature", b"state", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#state>
pub fn Signature::get_state(self : Signature) -> Int32 {
  f_signature__state.get_i32(self.0)
}

///|
pub fn Signature::set_state(self : Signature, value : Int32) -> Unit {
  f_signature__state.set_i32(self.0, value)
}

///|
let m_signature__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"getAlgorithm", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#getAlgorithm()>
pub fn Signature::algorithm(self : Signature) -> String? {
  let value = m_signature__algorithm.invoke_string_0(self.0)
  value
}

///|
let m_signature__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#clone()>
pub fn Signature::clone(
  self : Signature,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  let value = m_signature__clone.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_signature__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"getInstance", b"(Ljava/lang/String;)Ljava/security/Signature;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#getInstance(java.lang.String)>
pub fn Signature::get_instance(
  algorithm : String,
) -> Signature? raise @JniRuntime.JniError {
  let args = m_signature__get_instance.borrow_args(1)
  args.set_string(0, algorithm)
  let value = m_signature__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_signature__get_instance.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Signature::from_jobject(obj))
  }
}

///|
let m_signature__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"getInstance", b"(Ljava/lang/String;Ljava/security/Provider;)Ljava/security/Signature;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#getInstance(java.lang.String,%20java.security.Provider)>
pub fn[T : IsProvider] Signature::get_instance_provider(
  algorithm : String,
  provider : T,
) -> Signature? raise @JniRuntime.JniError {
  let args = m_signature__get_instance_provider.borrow_args(2)
  args.set_string(0, algorithm)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let value = m_signature__get_instance_provider.invoke_static_obj(args)
  args.drop_locals()
  m_signature__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Signature::from_jobject(obj))
  }
}

///|
let m_signature__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"getInstance", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/security/Signature;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#getInstance(java.lang.String,%20java.lang.String)>
pub fn Signature::get_instance_string(
  algorithm : String,
  provider : String,
) -> Signature? raise @JniRuntime.JniError {
  let args = m_signature__get_instance_string.borrow_args(2)
  args.set_string(0, algorithm)
  args.set_string(1, provider)
  let value = m_signature__get_instance_string.invoke_static_obj(args)
  args.drop_locals()
  m_signature__get_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Signature::from_jobject(obj))
  }
}

///|
let m_signature__get_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"getParameter", b"(Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#getParameter(java.lang.String)>
pub fn Signature::get_parameter(
  self : Signature,
  param : String,
) -> @JniRuntime.JObject? {
  let args = m_signature__get_parameter.borrow_args(1)
  args.set_string(0, param)
  let value = m_signature__get_parameter.invoke_obj(self.0, args)
  args.drop_locals()
  m_signature__get_parameter.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_signature__init_sign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"initSign", b"(Ljava/security/PrivateKey;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#initSign(java.security.PrivateKey)>
pub fn[T : IsPrivateKey] Signature::init_sign(
  self : Signature,
  private_key : T,
) -> Unit raise @JniRuntime.JniError {
  m_signature__init_sign.invoke_void_obj(
    self.0,
    private_key.as_private_key().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_signature__init_sign_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"initSign", b"(Ljava/security/PrivateKey;Ljava/security/SecureRandom;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#initSign(java.security.PrivateKey,%20java.security.SecureRandom)>
pub fn[T0 : IsPrivateKey, T1 : IsSecureRandom] Signature::init_sign_secure_random(
  self : Signature,
  private_key : T0,
  random : T1,
) -> Unit raise @JniRuntime.JniError {
  m_signature__init_sign_secure_random.invoke_void_obj_obj(
    self.0,
    private_key.as_private_key().as_jobject(),
    random.as_secure_random().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_signature__init_verify : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"initVerify", b"(Ljava/security/PublicKey;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#initVerify(java.security.PublicKey)>
pub fn[T : IsPublicKey] Signature::init_verify(
  self : Signature,
  public_key : T,
) -> Unit raise @JniRuntime.JniError {
  m_signature__init_verify.invoke_void_obj(
    self.0,
    public_key.as_public_key().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_signature__init_verify_certificate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"initVerify", b"(Ljava/security/cert/Certificate;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#initVerify(java.security.cert.Certificate)>
pub fn[T : @JavaSecurityCert.IsCertificate] Signature::init_verify_certificate(
  self : Signature,
  certificate : T,
) -> Unit raise @JniRuntime.JniError {
  m_signature__init_verify_certificate.invoke_void_obj(
    self.0,
    certificate.as_certificate().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_signature__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#Signature(java.lang.String)>
pub fn Signature::new(algorithm : String) -> Signature {
  let args = m_signature__new.borrow_args(1)
  args.set_string(0, algorithm)
  let made = m_signature__new.invoke_new(args)
  args.drop_locals()
  m_signature__new.release_args()
  match made {
    Some(obj) => Signature::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Signature::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_signature__parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"getParameters", b"()Ljava/security/AlgorithmParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#getParameters()>
pub fn Signature::parameters(self : Signature) -> AlgorithmParameters? {
  let value = m_signature__parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AlgorithmParameters::from_jobject(obj))
  }
}

///|
let m_signature__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"getProvider", b"()Ljava/security/Provider;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#getProvider()>
pub fn Signature::provider(self : Signature) -> Provider? {
  let value = m_signature__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Provider::from_jobject(obj))
  }
}

///|
let m_signature__set_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"setParameter", b"(Ljava/security/spec/AlgorithmParameterSpec;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#setParameter(java.security.spec.AlgorithmParameterSpec)>
pub fn[T : @JavaSecuritySpec.IsAlgorithmParameterSpec] Signature::set_parameter(
  self : Signature,
  params : T,
) -> Unit raise @JniRuntime.JniError {
  m_signature__set_parameter.invoke_void_obj(
    self.0,
    params.as_algorithm_parameter_spec().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_signature__set_parameter_string_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"setParameter", b"(Ljava/lang/String;Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#setParameter(java.lang.String,%20java.lang.Object)>
pub fn Signature::set_parameter_string_object(
  self : Signature,
  param : String,
  value : @JniRuntime.JObject,
) -> Unit {
  let args = m_signature__set_parameter_string_object.borrow_args(2)
  args.set_string(0, param)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  m_signature__set_parameter_string_object.invoke_void(self.0, args)
  args.drop_locals()
  m_signature__set_parameter_string_object.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_signature__sign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"sign", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#sign()>
pub fn Signature::sign(
  self : Signature,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_signature__sign.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_signature__sign_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"sign", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#sign(byte[],%20int,%20int)>
pub fn Signature::sign_array_byte_int_int(
  self : Signature,
  outbuf : @JniRuntime.JByteArray,
  offset : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_signature__sign_array_byte_int_int.borrow_args(3)
  let held0 = outbuf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, len)
  let value = m_signature__sign_array_byte_int_int.invoke_i32(self.0, args)
  m_signature__sign_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_signature__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#toString()>
pub fn Signature::to_string_(self : Signature) -> String? {
  let value = m_signature__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_signature__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"update", b"(Ljava/nio/ByteBuffer;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#update(java.nio.ByteBuffer)>
pub fn Signature::update(
  self : Signature,
  data : @JniRuntime.JObject,
) -> Unit raise @JniRuntime.JniError {
  m_signature__update.invoke_void_obj(self.0, data.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_signature__update_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"update", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#update(byte[])>
pub fn Signature::update_array_byte(
  self : Signature,
  data : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_signature__update_array_byte.invoke_void_obj(self.0, data.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_signature__update_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"update", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#update(byte[],%20int,%20int)>
pub fn Signature::update_array_byte_int_int(
  self : Signature,
  data : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_signature__update_array_byte_int_int.invoke_void_obj_i32_i32(
    self.0,
    data.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
let m_signature__update_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"update", b"(B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#update(byte)>
pub fn Signature::update_byte(
  self : Signature,
  b : Byte,
) -> Unit raise @JniRuntime.JniError {
  let args = m_signature__update_byte.borrow_args(1)
  args.set_byte(0, b)
  m_signature__update_byte.invoke_void(self.0, args)
  m_signature__update_byte.release_args()
  @JniRuntime.check_jni()
}

///|
let m_signature__verify : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"verify", b"([B)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#verify(byte[])>
pub fn Signature::verify(
  self : Signature,
  signature : @JniRuntime.JByteArray,
) -> Bool raise @JniRuntime.JniError {
  let value = m_signature__verify.invoke_bool_obj(
    self.0,
    signature.as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_signature__verify_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Signature", b"verify", b"([BII)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Signature#verify(byte[],%20int,%20int)>
pub fn Signature::verify_int_int(
  self : Signature,
  signature : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Bool raise @JniRuntime.JniError {
  let args = m_signature__verify_int_int.borrow_args(3)
  let held0 = signature.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_signature__verify_int_int.invoke_bool(self.0, args)
  m_signature__verify_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Signature::cast(obj : T) -> Signature? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineInitVerify(java.security.PublicKey)>
pub fn[T : IsPublicKey] Signature::engine_init_verify(
  self : Signature,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_signature_spi().engine_init_verify(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineInitSign(java.security.PrivateKey)>
pub fn[T : IsPrivateKey] Signature::engine_init_sign(
  self : Signature,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_signature_spi().engine_init_sign(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineInitSign(java.security.PrivateKey,%20java.security.SecureRandom)>
pub fn[T0 : IsPrivateKey, T1 : IsSecureRandom] Signature::engine_init_sign_secure_random(
  self : Signature,
  private_key : T0,
  random : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_signature_spi().engine_init_sign_secure_random(private_key, random)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineUpdate(byte)>
pub fn Signature::engine_update_byte(
  self : Signature,
  arg0 : Byte,
) -> Unit raise @JniRuntime.JniError {
  self.as_signature_spi().engine_update_byte(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineUpdate(byte[],%20int,%20int)>
pub fn Signature::engine_update_array_byte_int_int(
  self : Signature,
  arg0 : @JniRuntime.JByteArray,
  arg1 : Int32,
  arg2 : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_signature_spi().engine_update_array_byte_int_int(arg0, arg1, arg2)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineUpdate(java.nio.ByteBuffer)>
pub fn Signature::engine_update(
  self : Signature,
  input : @JniRuntime.JObject,
) -> Unit {
  self.as_signature_spi().engine_update(input)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineSign()>
pub fn Signature::engine_sign(
  self : Signature,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_signature_spi().engine_sign()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineSign(byte[],%20int,%20int)>
pub fn Signature::engine_sign_array_byte_int_int(
  self : Signature,
  outbuf : @JniRuntime.JByteArray,
  offset : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_signature_spi().engine_sign_array_byte_int_int(outbuf, offset, len)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineVerify(byte[])>
pub fn Signature::engine_verify(
  self : Signature,
  arg0 : @JniRuntime.JByteArray,
) -> Bool raise @JniRuntime.JniError {
  self.as_signature_spi().engine_verify(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineVerify(byte[],%20int,%20int)>
pub fn Signature::engine_verify_int_int(
  self : Signature,
  sig_bytes : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_signature_spi().engine_verify_int_int(sig_bytes, offset, length)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineSetParameter(java.lang.String,%20java.lang.Object)>
pub fn Signature::engine_set_parameter_string_object(
  self : Signature,
  arg0 : String,
  arg1 : @JniRuntime.JObject,
) -> Unit {
  self.as_signature_spi().engine_set_parameter_string_object(arg0, arg1)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineSetParameter(java.security.spec.AlgorithmParameterSpec)>
pub fn[T : @JavaSecuritySpec.IsAlgorithmParameterSpec] Signature::engine_set_parameter(
  self : Signature,
  params : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_signature_spi().engine_set_parameter(params)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineGetParameters()>
pub fn Signature::engine_get_parameters(
  self : Signature,
) -> AlgorithmParameters? {
  self.as_signature_spi().engine_get_parameters()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/SignatureSpi#engineGetParameter(java.lang.String)>
pub fn Signature::engine_get_parameter(
  self : Signature,
  arg0 : String,
) -> @JniRuntime.JObject? {
  self.as_signature_spi().engine_get_parameter(arg0)
}
