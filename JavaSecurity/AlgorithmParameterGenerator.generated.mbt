///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameterGenerator>
/// java: java.security.AlgorithmParameterGenerator
pub struct AlgorithmParameterGenerator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlgorithmParameterGenerator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlgorithmParameterGenerator with fn from_jobject(
  obj,
) {
  AlgorithmParameterGenerator(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlgorithmParameterGenerator with fn static_class_name() {
  Some(b"java/security/AlgorithmParameterGenerator")
}

///|
pub impl Eq for AlgorithmParameterGenerator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlgorithmParameterGenerator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlgorithmParameterGenerator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlgorithmParameterGenerator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlgorithmParameterGenerator with Eq::{equal, not_equal}

///|
pub extend AlgorithmParameterGenerator with Hash::{hash_combine, hash}

///|
pub extend AlgorithmParameterGenerator with Show::{output, to_string}

///|
pub impl @debug.Debug for AlgorithmParameterGenerator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlgorithmParameterGenerator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlgorithmParameterGenerator with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlgorithmParameterGenerator {
  fn as_algorithm_parameter_generator(Self) -> AlgorithmParameterGenerator
}

///|
pub impl IsAlgorithmParameterGenerator for AlgorithmParameterGenerator with fn as_algorithm_parameter_generator(
  self,
) {
  self
}

///|
pub extend AlgorithmParameterGenerator with IsAlgorithmParameterGenerator::{
  as_algorithm_parameter_generator,
}

///|
pub fn AlgorithmParameterGenerator::as_object(
  self : AlgorithmParameterGenerator,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_algorithm_parameter_generator__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameterGenerator", b"getAlgorithm", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameterGenerator#getAlgorithm()>
pub fn AlgorithmParameterGenerator::algorithm(
  self : AlgorithmParameterGenerator,
) -> String? {
  let value = m_algorithm_parameter_generator__algorithm.invoke_string_0(self.0)
  value
}

///|
let m_algorithm_parameter_generator__generate_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameterGenerator", b"generateParameters", b"()Ljava/security/AlgorithmParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameterGenerator#generateParameters()>
pub fn AlgorithmParameterGenerator::generate_parameters(
  self : AlgorithmParameterGenerator,
) -> AlgorithmParameters? {
  let value = m_algorithm_parameter_generator__generate_parameters.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(AlgorithmParameters::from_jobject(obj))
  }
}

///|
let m_algorithm_parameter_generator__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameterGenerator", b"getInstance", b"(Ljava/lang/String;)Ljava/security/AlgorithmParameterGenerator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameterGenerator#getInstance(java.lang.String)>
pub fn AlgorithmParameterGenerator::get_instance(
  algorithm : String,
) -> AlgorithmParameterGenerator? raise @JniRuntime.JniError {
  let args = m_algorithm_parameter_generator__get_instance.borrow_args(1)
  args.set_string(0, algorithm)
  let value = m_algorithm_parameter_generator__get_instance.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_algorithm_parameter_generator__get_instance.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(AlgorithmParameterGenerator::from_jobject(obj))
  }
}

///|
let m_algorithm_parameter_generator__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameterGenerator", b"getInstance", b"(Ljava/lang/String;Ljava/security/Provider;)Ljava/security/AlgorithmParameterGenerator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameterGenerator#getInstance(java.lang.String,%20java.security.Provider)>
pub fn[T : IsProvider] AlgorithmParameterGenerator::get_instance_provider(
  algorithm : String,
  provider : T,
) -> AlgorithmParameterGenerator? raise @JniRuntime.JniError {
  let args = m_algorithm_parameter_generator__get_instance_provider.borrow_args(
    2,
  )
  args.set_string(0, algorithm)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let value = m_algorithm_parameter_generator__get_instance_provider.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_algorithm_parameter_generator__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(AlgorithmParameterGenerator::from_jobject(obj))
  }
}

///|
let m_algorithm_parameter_generator__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameterGenerator", b"getInstance", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/security/AlgorithmParameterGenerator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameterGenerator#getInstance(java.lang.String,%20java.lang.String)>
pub fn AlgorithmParameterGenerator::get_instance_string(
  algorithm : String,
  provider : String,
) -> AlgorithmParameterGenerator? raise @JniRuntime.JniError {
  let args = m_algorithm_parameter_generator__get_instance_string.borrow_args(2)
  args.set_string(0, algorithm)
  args.set_string(1, provider)
  let value = m_algorithm_parameter_generator__get_instance_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_algorithm_parameter_generator__get_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(AlgorithmParameterGenerator::from_jobject(obj))
  }
}

///|
let m_algorithm_parameter_generator__init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameterGenerator", b"init", b"(Ljava/security/spec/AlgorithmParameterSpec;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameterGenerator#init(java.security.spec.AlgorithmParameterSpec)>
pub fn[T : @JavaSecuritySpec.IsAlgorithmParameterSpec] AlgorithmParameterGenerator::init(
  self : AlgorithmParameterGenerator,
  gen_param_spec : T,
) -> Unit raise @JniRuntime.JniError {
  m_algorithm_parameter_generator__init.invoke_void_obj(
    self.0,
    gen_param_spec.as_algorithm_parameter_spec().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_algorithm_parameter_generator__init_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameterGenerator", b"init", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameterGenerator#init(int)>
pub fn AlgorithmParameterGenerator::init_int(
  self : AlgorithmParameterGenerator,
  size : Int32,
) -> Unit {
  m_algorithm_parameter_generator__init_int.invoke_void_i32(self.0, size)
}

///|
let m_algorithm_parameter_generator__init_int_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameterGenerator", b"init", b"(ILjava/security/SecureRandom;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameterGenerator#init(int,%20java.security.SecureRandom)>
pub fn[T : IsSecureRandom] AlgorithmParameterGenerator::init_int_secure_random(
  self : AlgorithmParameterGenerator,
  size : Int32,
  random : T,
) -> Unit {
  m_algorithm_parameter_generator__init_int_secure_random.invoke_void_i32_obj(
    self.0,
    size,
    random.as_secure_random().as_jobject(),
  )
}

///|
let m_algorithm_parameter_generator__init_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameterGenerator", b"init", b"(Ljava/security/spec/AlgorithmParameterSpec;Ljava/security/SecureRandom;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameterGenerator#init(java.security.spec.AlgorithmParameterSpec,%20java.security.SecureRandom)>
pub fn[T0 : @JavaSecuritySpec.IsAlgorithmParameterSpec, T1 : IsSecureRandom] AlgorithmParameterGenerator::init_secure_random(
  self : AlgorithmParameterGenerator,
  gen_param_spec : T0,
  random : T1,
) -> Unit raise @JniRuntime.JniError {
  m_algorithm_parameter_generator__init_secure_random.invoke_void_obj_obj(
    self.0,
    gen_param_spec.as_algorithm_parameter_spec().as_jobject(),
    random.as_secure_random().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_algorithm_parameter_generator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameterGenerator", b"<init>", b"(Ljava/security/AlgorithmParameterGeneratorSpi;Ljava/security/Provider;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameterGenerator#AlgorithmParameterGenerator(java.security.AlgorithmParameterGeneratorSpi,%20java.security.Provider,%20java.lang.String)>
pub fn[T0 : IsAlgorithmParameterGeneratorSpi, T1 : IsProvider] AlgorithmParameterGenerator::new(
  param_gen_spi : T0,
  provider : T1,
  algorithm : String,
) -> AlgorithmParameterGenerator {
  let args = m_algorithm_parameter_generator__new.borrow_args(3)
  let held0 = param_gen_spi.as_algorithm_parameter_generator_spi().as_jobject()
  args.set_obj(0, held0)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, algorithm)
  let made = m_algorithm_parameter_generator__new.invoke_new(args)
  args.drop_locals()
  m_algorithm_parameter_generator__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AlgorithmParameterGenerator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlgorithmParameterGenerator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_algorithm_parameter_generator__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmParameterGenerator", b"getProvider", b"()Ljava/security/Provider;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameterGenerator#getProvider()>
pub fn AlgorithmParameterGenerator::provider(
  self : AlgorithmParameterGenerator,
) -> Provider? {
  let value = m_algorithm_parameter_generator__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Provider::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AlgorithmParameterGenerator::cast(
  obj : T,
) -> AlgorithmParameterGenerator? {
  @JniRuntime.cast(obj.as_jobject())
}
