///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameters>
/// java: java.security.AlgorithmParameters
pub struct AlgorithmParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlgorithmParameters with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlgorithmParameters with fn from_jobject(
  obj,
) {
  AlgorithmParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlgorithmParameters with fn static_class_name() {
  Some(b"java/security/AlgorithmParameters")
}

///|
pub impl Eq for AlgorithmParameters with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlgorithmParameters with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlgorithmParameters with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlgorithmParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlgorithmParameters with Eq::{equal, not_equal}

///|
pub extend AlgorithmParameters with Hash::{hash_combine, hash}

///|
pub extend AlgorithmParameters with Show::{output, to_string}

///|
pub impl @debug.Debug for AlgorithmParameters with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlgorithmParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlgorithmParameters with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlgorithmParameters {
  fn as_algorithm_parameters(Self) -> AlgorithmParameters
}

///|
pub impl IsAlgorithmParameters for AlgorithmParameters with fn as_algorithm_parameters(
  self,
) {
  self
}

///|
pub extend AlgorithmParameters with IsAlgorithmParameters::{
  as_algorithm_parameters,
}

///|
pub fn AlgorithmParameters::as_object(
  self : AlgorithmParameters,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_algorithm_parameters__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameters", b"getAlgorithm", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameters#getAlgorithm()>
pub fn AlgorithmParameters::algorithm(self : AlgorithmParameters) -> String? {
  let value = m_algorithm_parameters__algorithm.invoke_string_0(self.0)
  value
}

///|
let m_algorithm_parameters__encoded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameters", b"getEncoded", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameters#getEncoded()>
pub fn AlgorithmParameters::encoded(
  self : AlgorithmParameters,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_algorithm_parameters__encoded.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_algorithm_parameters__get_encoded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameters", b"getEncoded", b"(Ljava/lang/String;)[B",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameters#getEncoded(java.lang.String)>
pub fn AlgorithmParameters::get_encoded(
  self : AlgorithmParameters,
  format : String,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let args = m_algorithm_parameters__get_encoded.borrow_args(1)
  args.set_string(0, format)
  let value = m_algorithm_parameters__get_encoded.invoke_obj(self.0, args)
  args.drop_locals()
  m_algorithm_parameters__get_encoded.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_algorithm_parameters__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameters", b"getInstance", b"(Ljava/lang/String;)Ljava/security/AlgorithmParameters;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameters#getInstance(java.lang.String)>
pub fn AlgorithmParameters::get_instance(
  algorithm : String,
) -> AlgorithmParameters? raise @JniRuntime.JniError {
  let args = m_algorithm_parameters__get_instance.borrow_args(1)
  args.set_string(0, algorithm)
  let value = m_algorithm_parameters__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_algorithm_parameters__get_instance.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(AlgorithmParameters::from_jobject(obj))
  }
}

///|
let m_algorithm_parameters__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameters", b"getInstance", b"(Ljava/lang/String;Ljava/security/Provider;)Ljava/security/AlgorithmParameters;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameters#getInstance(java.lang.String,%20java.security.Provider)>
pub fn[T : IsProvider] AlgorithmParameters::get_instance_provider(
  algorithm : String,
  provider : T,
) -> AlgorithmParameters? raise @JniRuntime.JniError {
  let args = m_algorithm_parameters__get_instance_provider.borrow_args(2)
  args.set_string(0, algorithm)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let value = m_algorithm_parameters__get_instance_provider.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_algorithm_parameters__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(AlgorithmParameters::from_jobject(obj))
  }
}

///|
let m_algorithm_parameters__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameters", b"getInstance", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/security/AlgorithmParameters;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameters#getInstance(java.lang.String,%20java.lang.String)>
pub fn AlgorithmParameters::get_instance_string(
  algorithm : String,
  provider : String,
) -> AlgorithmParameters? raise @JniRuntime.JniError {
  let args = m_algorithm_parameters__get_instance_string.borrow_args(2)
  args.set_string(0, algorithm)
  args.set_string(1, provider)
  let value = m_algorithm_parameters__get_instance_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_algorithm_parameters__get_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(AlgorithmParameters::from_jobject(obj))
  }
}

///|
let m_algorithm_parameters__get_parameter_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameters", b"getParameterSpec", b"(Ljava/lang/Class;)Ljava/security/spec/AlgorithmParameterSpec;",
  false,
)

///|
/// signature: <T::Ljava/security/spec/AlgorithmParameterSpec;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameters#getParameterSpec(java.lang.Class)>
pub fn AlgorithmParameters::get_parameter_spec(
  self : AlgorithmParameters,
  param_spec : @JniRuntime.JObject,
) -> @JavaSecuritySpec.AlgorithmParameterSpec? raise @JniRuntime.JniError {
  let value = m_algorithm_parameters__get_parameter_spec.invoke_obj_obj(
    self.0,
    param_spec.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) =>
      Some(@JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(obj))
  }
}

///|
let m_algorithm_parameters__init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameters", b"init", b"(Ljava/security/spec/AlgorithmParameterSpec;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameters#init(java.security.spec.AlgorithmParameterSpec)>
pub fn[T : @JavaSecuritySpec.IsAlgorithmParameterSpec] AlgorithmParameters::init(
  self : AlgorithmParameters,
  param_spec : T,
) -> Unit raise @JniRuntime.JniError {
  m_algorithm_parameters__init.invoke_void_obj(
    self.0,
    param_spec.as_algorithm_parameter_spec().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_algorithm_parameters__init_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameters", b"init", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameters#init(byte[])>
pub fn AlgorithmParameters::init_array_byte(
  self : AlgorithmParameters,
  params : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_algorithm_parameters__init_array_byte.invoke_void_obj(
    self.0,
    params.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_algorithm_parameters__init_array_byte_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameters", b"init", b"([BLjava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameters#init(byte[],%20java.lang.String)>
pub fn AlgorithmParameters::init_array_byte_string(
  self : AlgorithmParameters,
  params : @JniRuntime.JByteArray,
  format : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_algorithm_parameters__init_array_byte_string.borrow_args(2)
  let held0 = params.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, format)
  m_algorithm_parameters__init_array_byte_string.invoke_void(self.0, args)
  args.drop_locals()
  m_algorithm_parameters__init_array_byte_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_algorithm_parameters__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameters", b"<init>", b"(Ljava/security/AlgorithmParametersSpi;Ljava/security/Provider;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameters#AlgorithmParameters(java.security.AlgorithmParametersSpi,%20java.security.Provider,%20java.lang.String)>
pub fn[T0 : IsAlgorithmParametersSpi, T1 : IsProvider] AlgorithmParameters::new(
  param_spi : T0,
  provider : T1,
  algorithm : String,
) -> AlgorithmParameters {
  let args = m_algorithm_parameters__new.borrow_args(3)
  let held0 = param_spi.as_algorithm_parameters_spi().as_jobject()
  args.set_obj(0, held0)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, algorithm)
  let made = m_algorithm_parameters__new.invoke_new(args)
  args.drop_locals()
  m_algorithm_parameters__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AlgorithmParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlgorithmParameters::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_algorithm_parameters__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameters", b"getProvider", b"()Ljava/security/Provider;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameters#getProvider()>
pub fn AlgorithmParameters::provider(self : AlgorithmParameters) -> Provider? {
  let value = m_algorithm_parameters__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Provider::from_jobject(obj))
  }
}

///|
let m_algorithm_parameters__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameters", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameters#toString()>
pub fn AlgorithmParameters::to_string_(self : AlgorithmParameters) -> String? {
  let value = m_algorithm_parameters__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AlgorithmParameters::cast(
  obj : T,
) -> AlgorithmParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
