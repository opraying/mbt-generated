///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC2ParameterSpec>
/// java: javax.crypto.spec.RC2ParameterSpec
pub struct RC2ParameterSpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RC2ParameterSpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RC2ParameterSpec with fn from_jobject(obj) {
  RC2ParameterSpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for RC2ParameterSpec with fn static_class_name() {
  Some(b"javax/crypto/spec/RC2ParameterSpec")
}

///|
pub impl Eq for RC2ParameterSpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RC2ParameterSpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RC2ParameterSpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RC2ParameterSpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RC2ParameterSpec with Eq::{equal, not_equal}

///|
pub extend RC2ParameterSpec with Hash::{hash_combine, hash}

///|
pub extend RC2ParameterSpec with Show::{output, to_string}

///|
pub impl @debug.Debug for RC2ParameterSpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RC2ParameterSpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RC2ParameterSpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsRC2ParameterSpec {
  fn as_rc2parameter_spec(Self) -> RC2ParameterSpec
}

///|
pub impl IsRC2ParameterSpec for RC2ParameterSpec with fn as_rc2parameter_spec(
  self,
) {
  self
}

///|
pub extend RC2ParameterSpec with IsRC2ParameterSpec::{as_rc2parameter_spec}

///|
pub impl @JavaLang.IsObject for RC2ParameterSpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RC2ParameterSpec with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecuritySpec.IsAlgorithmParameterSpec for RC2ParameterSpec with fn as_algorithm_parameter_spec(
  self,
) {
  @JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(self.0)
}

///|
pub extend RC2ParameterSpec with @JavaSecuritySpec.IsAlgorithmParameterSpec::{
  as_algorithm_parameter_spec,
}

///|
let m_rc2parameter_spec__effective_key_bits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/RC2ParameterSpec", b"getEffectiveKeyBits", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC2ParameterSpec#getEffectiveKeyBits()>
pub fn RC2ParameterSpec::effective_key_bits(self : RC2ParameterSpec) -> Int32 {
  let value = m_rc2parameter_spec__effective_key_bits.invoke_i32_0(self.0)
  value
}

///|
let m_rc2parameter_spec__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/RC2ParameterSpec", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC2ParameterSpec#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RC2ParameterSpec::equals(
  self : RC2ParameterSpec,
  obj : T,
) -> Bool {
  let value = m_rc2parameter_spec__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_rc2parameter_spec__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/RC2ParameterSpec", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC2ParameterSpec#hashCode()>
pub fn RC2ParameterSpec::hash_code(self : RC2ParameterSpec) -> Int32 {
  let value = m_rc2parameter_spec__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_rc2parameter_spec__iv : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/RC2ParameterSpec", b"getIV", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC2ParameterSpec#getIV()>
pub fn RC2ParameterSpec::iv(self : RC2ParameterSpec) -> @JniRuntime.JByteArray? {
  let value = m_rc2parameter_spec__iv.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_rc2parameter_spec__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/RC2ParameterSpec", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC2ParameterSpec#RC2ParameterSpec(int)>
pub fn RC2ParameterSpec::new(effective_key_bits : Int32) -> RC2ParameterSpec {
  let made = m_rc2parameter_spec__new.invoke_new_i32(effective_key_bits)
  match made {
    Some(obj) => RC2ParameterSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RC2ParameterSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rc2parameter_spec__new_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/RC2ParameterSpec", b"<init>", b"(I[B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC2ParameterSpec#RC2ParameterSpec(int,%20byte[])>
pub fn RC2ParameterSpec::new_array_byte(
  effective_key_bits : Int32,
  iv : @JniRuntime.JByteArray,
) -> RC2ParameterSpec {
  let args = m_rc2parameter_spec__new_array_byte.borrow_args(2)
  args.set_i32(0, effective_key_bits)
  let held1 = iv.as_jobject()
  args.set_obj(1, held1)
  let made = m_rc2parameter_spec__new_array_byte.invoke_new(args)
  m_rc2parameter_spec__new_array_byte.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => RC2ParameterSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RC2ParameterSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rc2parameter_spec__new_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/RC2ParameterSpec", b"<init>", b"(I[BI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/RC2ParameterSpec#RC2ParameterSpec(int,%20byte[],%20int)>
pub fn RC2ParameterSpec::new_array_byte_int(
  effective_key_bits : Int32,
  iv : @JniRuntime.JByteArray,
  offset : Int32,
) -> RC2ParameterSpec {
  let args = m_rc2parameter_spec__new_array_byte_int.borrow_args(3)
  args.set_i32(0, effective_key_bits)
  let held1 = iv.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  let made = m_rc2parameter_spec__new_array_byte_int.invoke_new(args)
  m_rc2parameter_spec__new_array_byte_int.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => RC2ParameterSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RC2ParameterSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RC2ParameterSpec::cast(
  obj : T,
) -> RC2ParameterSpec? {
  @JniRuntime.cast(obj.as_jobject())
}
