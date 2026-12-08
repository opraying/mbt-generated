///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParametersSpi>
/// java: java.security.AlgorithmParametersSpi
pub struct AlgorithmParametersSpi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlgorithmParametersSpi with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlgorithmParametersSpi with fn from_jobject(
  obj,
) {
  AlgorithmParametersSpi(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlgorithmParametersSpi with fn static_class_name() {
  Some(b"java/security/AlgorithmParametersSpi")
}

///|
pub impl Eq for AlgorithmParametersSpi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlgorithmParametersSpi with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlgorithmParametersSpi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlgorithmParametersSpi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlgorithmParametersSpi with Eq::{equal, not_equal}

///|
pub extend AlgorithmParametersSpi with Hash::{hash_combine, hash}

///|
pub extend AlgorithmParametersSpi with Show::{output, to_string}

///|
pub impl @debug.Debug for AlgorithmParametersSpi with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlgorithmParametersSpi",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlgorithmParametersSpi with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlgorithmParametersSpi {
  fn as_algorithm_parameters_spi(Self) -> AlgorithmParametersSpi
}

///|
pub impl IsAlgorithmParametersSpi for AlgorithmParametersSpi with fn as_algorithm_parameters_spi(
  self,
) {
  self
}

///|
pub extend AlgorithmParametersSpi with IsAlgorithmParametersSpi::{
  as_algorithm_parameters_spi,
}

///|
pub fn AlgorithmParametersSpi::as_object(
  self : AlgorithmParametersSpi,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_algorithm_parameters_spi__engine_get_encoded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParametersSpi", b"engineGetEncoded", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParametersSpi#engineGetEncoded()>
pub fn AlgorithmParametersSpi::engine_get_encoded(
  self : AlgorithmParametersSpi,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_algorithm_parameters_spi__engine_get_encoded.invoke_obj_0(
    self.0,
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_algorithm_parameters_spi__engine_get_encoded_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParametersSpi", b"engineGetEncoded", b"(Ljava/lang/String;)[B",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParametersSpi#engineGetEncoded(java.lang.String)>
pub fn AlgorithmParametersSpi::engine_get_encoded_string(
  self : AlgorithmParametersSpi,
  arg0 : String,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let args = m_algorithm_parameters_spi__engine_get_encoded_string.borrow_args(
    1,
  )
  args.set_string(0, arg0)
  let value = m_algorithm_parameters_spi__engine_get_encoded_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_algorithm_parameters_spi__engine_get_encoded_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_algorithm_parameters_spi__engine_get_parameter_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParametersSpi", b"engineGetParameterSpec", b"(Ljava/lang/Class;)Ljava/security/spec/AlgorithmParameterSpec;",
  false,
)

///|
/// signature: <T::Ljava/security/spec/AlgorithmParameterSpec;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParametersSpi#engineGetParameterSpec(java.lang.Class)>
pub fn AlgorithmParametersSpi::engine_get_parameter_spec(
  self : AlgorithmParametersSpi,
  arg0 : @JniRuntime.JObject,
) -> @JavaSecuritySpec.AlgorithmParameterSpec? raise @JniRuntime.JniError {
  let value = m_algorithm_parameters_spi__engine_get_parameter_spec.invoke_obj_obj(
    self.0,
    arg0.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) =>
      Some(@JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(obj))
  }
}

///|
let m_algorithm_parameters_spi__engine_init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParametersSpi", b"engineInit", b"(Ljava/security/spec/AlgorithmParameterSpec;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParametersSpi#engineInit(java.security.spec.AlgorithmParameterSpec)>
pub fn[T : @JavaSecuritySpec.IsAlgorithmParameterSpec] AlgorithmParametersSpi::engine_init(
  self : AlgorithmParametersSpi,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  m_algorithm_parameters_spi__engine_init.invoke_void_obj(
    self.0,
    arg0.as_algorithm_parameter_spec().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_algorithm_parameters_spi__engine_init_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParametersSpi", b"engineInit", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParametersSpi#engineInit(byte[])>
pub fn AlgorithmParametersSpi::engine_init_array_byte(
  self : AlgorithmParametersSpi,
  arg0 : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_algorithm_parameters_spi__engine_init_array_byte.invoke_void_obj(
    self.0,
    arg0.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_algorithm_parameters_spi__engine_init_array_byte_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParametersSpi", b"engineInit", b"([BLjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParametersSpi#engineInit(byte[],%20java.lang.String)>
pub fn AlgorithmParametersSpi::engine_init_array_byte_string(
  self : AlgorithmParametersSpi,
  arg0 : @JniRuntime.JByteArray,
  arg1 : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_algorithm_parameters_spi__engine_init_array_byte_string.borrow_args(
    2,
  )
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, arg1)
  m_algorithm_parameters_spi__engine_init_array_byte_string.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_algorithm_parameters_spi__engine_init_array_byte_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_algorithm_parameters_spi__engine_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParametersSpi", b"engineToString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParametersSpi#engineToString()>
pub fn AlgorithmParametersSpi::engine_to_string(
  self : AlgorithmParametersSpi,
) -> String? {
  let value = m_algorithm_parameters_spi__engine_to_string.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_algorithm_parameters_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParametersSpi", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParametersSpi#AlgorithmParametersSpi()>
pub fn AlgorithmParametersSpi::new() -> AlgorithmParametersSpi {
  let made = m_algorithm_parameters_spi__new.invoke_new_0()
  match made {
    Some(obj) => AlgorithmParametersSpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlgorithmParametersSpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AlgorithmParametersSpi::cast(
  obj : T,
) -> AlgorithmParametersSpi? {
  @JniRuntime.cast(obj.as_jobject())
}
