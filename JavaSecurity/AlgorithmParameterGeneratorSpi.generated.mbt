/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameterGeneratorSpi>
/// java: java.security.AlgorithmParameterGeneratorSpi
pub struct AlgorithmParameterGeneratorSpi(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AlgorithmParameterGeneratorSpi with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AlgorithmParameterGeneratorSpi with from_jobject(obj) {
  AlgorithmParameterGeneratorSpi(obj)
}

pub impl @JniRuntime.JavaObject for AlgorithmParameterGeneratorSpi with static_class_name() {
  Some(b"java/security/AlgorithmParameterGeneratorSpi")
}

pub impl Eq for AlgorithmParameterGeneratorSpi with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AlgorithmParameterGeneratorSpi with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AlgorithmParameterGeneratorSpi with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AlgorithmParameterGeneratorSpi with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AlgorithmParameterGeneratorSpi with Eq::{equal, not_equal}

pub extend AlgorithmParameterGeneratorSpi with Hash::{hash_combine, hash}

pub extend AlgorithmParameterGeneratorSpi with Show::{output, to_string}

pub impl @debug.Debug for AlgorithmParameterGeneratorSpi with to_repr(self) {
  @debug.Repr::opaque_("AlgorithmParameterGeneratorSpi", @debug.Repr::literal(self.0.to_string()))
}

pub extend AlgorithmParameterGeneratorSpi with @debug.Debug::{to_repr}

pub(open) trait IsAlgorithmParameterGeneratorSpi {
  as_algorithm_parameter_generator_spi(Self) -> AlgorithmParameterGeneratorSpi
}

pub impl IsAlgorithmParameterGeneratorSpi for AlgorithmParameterGeneratorSpi with as_algorithm_parameter_generator_spi(self) {
  self
}

pub extend AlgorithmParameterGeneratorSpi with IsAlgorithmParameterGeneratorSpi::{as_algorithm_parameter_generator_spi}

pub fn AlgorithmParameterGeneratorSpi::as_object(self : AlgorithmParameterGeneratorSpi) -> @JniRuntime.JObject {
  self.0
}

let m_algorithm_parameter_generator_spi__engine_generate_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/AlgorithmParameterGeneratorSpi", b"engineGenerateParameters", b"()Ljava/security/AlgorithmParameters;", false)
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameterGeneratorSpi#engineGenerateParameters()>
pub fn AlgorithmParameterGeneratorSpi::engine_generate_parameters(self : AlgorithmParameterGeneratorSpi) -> AlgorithmParameters? {
  let value = m_algorithm_parameter_generator_spi__engine_generate_parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AlgorithmParameters::from_jobject(obj))
  }
}

let m_algorithm_parameter_generator_spi__engine_init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/AlgorithmParameterGeneratorSpi", b"engineInit", b"(Ljava/security/spec/AlgorithmParameterSpec;Ljava/security/SecureRandom;)V", false)
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameterGeneratorSpi#engineInit(java.security.spec.AlgorithmParameterSpec,%20java.security.SecureRandom)>
pub fn[T0 : @JavaSecuritySpec.IsAlgorithmParameterSpec, T1 : IsSecureRandom] AlgorithmParameterGeneratorSpi::engine_init(self : AlgorithmParameterGeneratorSpi, arg0 : T0, arg1 : T1) -> Unit raise @JniRuntime.JniError {
  let args = m_algorithm_parameter_generator_spi__engine_init.borrow_args(2)
  let held0 = arg0.as_algorithm_parameter_spec().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_secure_random().as_jobject()
  args.set_obj(1, held1)
  m_algorithm_parameter_generator_spi__engine_init.invoke_void(self.0, args)
  m_algorithm_parameter_generator_spi__engine_init.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_algorithm_parameter_generator_spi__engine_init_int_secure_random : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/AlgorithmParameterGeneratorSpi", b"engineInit", b"(ILjava/security/SecureRandom;)V", false)
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameterGeneratorSpi#engineInit(int,%20java.security.SecureRandom)>
pub fn[T : IsSecureRandom] AlgorithmParameterGeneratorSpi::engine_init_int_secure_random(self : AlgorithmParameterGeneratorSpi, arg0 : Int, arg1 : T) -> Unit {
  let args = m_algorithm_parameter_generator_spi__engine_init_int_secure_random.borrow_args(2)
  args.set_i32(0, arg0)
  let held1 = arg1.as_secure_random().as_jobject()
  args.set_obj(1, held1)
  m_algorithm_parameter_generator_spi__engine_init_int_secure_random.invoke_void(self.0, args)
  m_algorithm_parameter_generator_spi__engine_init_int_secure_random.release_args()
  @JniRuntime.keepalive(held1)
}

let m_algorithm_parameter_generator_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/AlgorithmParameterGeneratorSpi", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmParameterGeneratorSpi#AlgorithmParameterGeneratorSpi()>
pub fn AlgorithmParameterGeneratorSpi::new() -> AlgorithmParameterGeneratorSpi {
  let made = m_algorithm_parameter_generator_spi__new.invoke_new_0()
  match made {
    Some(obj) => AlgorithmParameterGeneratorSpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlgorithmParameterGeneratorSpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

pub fn[T : @JniRuntime.JavaObject] AlgorithmParameterGeneratorSpi::cast(obj : T) -> AlgorithmParameterGeneratorSpi? {
  @JniRuntime.cast(obj.as_jobject())
}

