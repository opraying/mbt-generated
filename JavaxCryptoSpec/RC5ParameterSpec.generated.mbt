///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC5ParameterSpec>
/// java: javax.crypto.spec.RC5ParameterSpec
pub struct RC5ParameterSpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RC5ParameterSpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RC5ParameterSpec with fn from_jobject(obj) {
  RC5ParameterSpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for RC5ParameterSpec with fn static_class_name() {
  Some(b"javax/crypto/spec/RC5ParameterSpec")
}

///|
pub impl Eq for RC5ParameterSpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RC5ParameterSpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RC5ParameterSpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RC5ParameterSpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RC5ParameterSpec with Eq::{equal, not_equal}

///|
pub extend RC5ParameterSpec with Hash::{hash_combine, hash}

///|
pub extend RC5ParameterSpec with Show::{output, to_string}

///|
pub impl @debug.Debug for RC5ParameterSpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RC5ParameterSpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RC5ParameterSpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsRC5ParameterSpec {
  fn as_rc5parameter_spec(Self) -> RC5ParameterSpec
}

///|
pub impl IsRC5ParameterSpec for RC5ParameterSpec with fn as_rc5parameter_spec(
  self,
) {
  self
}

///|
pub extend RC5ParameterSpec with IsRC5ParameterSpec::{as_rc5parameter_spec}

///|
pub impl @JavaLang.IsObject for RC5ParameterSpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RC5ParameterSpec with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecuritySpec.IsAlgorithmParameterSpec for RC5ParameterSpec with fn as_algorithm_parameter_spec(
  self,
) {
  @JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(self.0)
}

///|
pub extend RC5ParameterSpec with @JavaSecuritySpec.IsAlgorithmParameterSpec::{
  as_algorithm_parameter_spec,
}

///|
let m_rc5parameter_spec__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/RC5ParameterSpec", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC5ParameterSpec#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RC5ParameterSpec::equals(
  self : RC5ParameterSpec,
  obj : T,
) -> Bool {
  let value = m_rc5parameter_spec__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_rc5parameter_spec__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/RC5ParameterSpec", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC5ParameterSpec#hashCode()>
pub fn RC5ParameterSpec::hash_code(self : RC5ParameterSpec) -> Int32 {
  let value = m_rc5parameter_spec__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_rc5parameter_spec__iv : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/RC5ParameterSpec", b"getIV", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC5ParameterSpec#getIV()>
pub fn RC5ParameterSpec::iv(self : RC5ParameterSpec) -> @JniRuntime.JByteArray? {
  let value = m_rc5parameter_spec__iv.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_rc5parameter_spec__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/RC5ParameterSpec", b"<init>", b"(III)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC5ParameterSpec#RC5ParameterSpec(int,%20int,%20int)>
pub fn RC5ParameterSpec::new(
  version : Int32,
  rounds : Int32,
  word_size : Int32,
) -> RC5ParameterSpec {
  let args = m_rc5parameter_spec__new.borrow_args(3)
  args.set_i32(0, version)
  args.set_i32(1, rounds)
  args.set_i32(2, word_size)
  let made = m_rc5parameter_spec__new.invoke_new(args)
  m_rc5parameter_spec__new.release_args()
  match made {
    Some(obj) => RC5ParameterSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RC5ParameterSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rc5parameter_spec__new_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/RC5ParameterSpec", b"<init>", b"(III[B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC5ParameterSpec#RC5ParameterSpec(int,%20int,%20int,%20byte[])>
pub fn RC5ParameterSpec::new_array_byte(
  version : Int32,
  rounds : Int32,
  word_size : Int32,
  iv : @JniRuntime.JByteArray,
) -> RC5ParameterSpec {
  let args = m_rc5parameter_spec__new_array_byte.borrow_args(4)
  args.set_i32(0, version)
  args.set_i32(1, rounds)
  args.set_i32(2, word_size)
  let held3 = iv.as_jobject()
  args.set_obj(3, held3)
  let made = m_rc5parameter_spec__new_array_byte.invoke_new(args)
  m_rc5parameter_spec__new_array_byte.release_args()
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => RC5ParameterSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RC5ParameterSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rc5parameter_spec__new_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/RC5ParameterSpec", b"<init>", b"(III[BI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC5ParameterSpec#RC5ParameterSpec(int,%20int,%20int,%20byte[],%20int)>
pub fn RC5ParameterSpec::new_array_byte_int(
  version : Int32,
  rounds : Int32,
  word_size : Int32,
  iv : @JniRuntime.JByteArray,
  offset : Int32,
) -> RC5ParameterSpec {
  let args = m_rc5parameter_spec__new_array_byte_int.borrow_args(5)
  args.set_i32(0, version)
  args.set_i32(1, rounds)
  args.set_i32(2, word_size)
  let held3 = iv.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, offset)
  let made = m_rc5parameter_spec__new_array_byte_int.invoke_new(args)
  m_rc5parameter_spec__new_array_byte_int.release_args()
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => RC5ParameterSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RC5ParameterSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rc5parameter_spec__rounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/RC5ParameterSpec", b"getRounds", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC5ParameterSpec#getRounds()>
pub fn RC5ParameterSpec::rounds(self : RC5ParameterSpec) -> Int32 {
  let value = m_rc5parameter_spec__rounds.invoke_i32_0(self.0)
  value
}

///|
let m_rc5parameter_spec__version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/RC5ParameterSpec", b"getVersion", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC5ParameterSpec#getVersion()>
pub fn RC5ParameterSpec::version(self : RC5ParameterSpec) -> Int32 {
  let value = m_rc5parameter_spec__version.invoke_i32_0(self.0)
  value
}

///|
let m_rc5parameter_spec__word_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/RC5ParameterSpec", b"getWordSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC5ParameterSpec#getWordSize()>
pub fn RC5ParameterSpec::word_size(self : RC5ParameterSpec) -> Int32 {
  let value = m_rc5parameter_spec__word_size.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] RC5ParameterSpec::cast(
  obj : T,
) -> RC5ParameterSpec? {
  @JniRuntime.cast(obj.as_jobject())
}
