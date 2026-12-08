///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHParameterSpec>
/// java: javax.crypto.spec.DHParameterSpec
pub struct DHParameterSpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DHParameterSpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DHParameterSpec with fn from_jobject(obj) {
  DHParameterSpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for DHParameterSpec with fn static_class_name() {
  Some(b"javax/crypto/spec/DHParameterSpec")
}

///|
pub impl Eq for DHParameterSpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DHParameterSpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DHParameterSpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DHParameterSpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DHParameterSpec with Eq::{equal, not_equal}

///|
pub extend DHParameterSpec with Hash::{hash_combine, hash}

///|
pub extend DHParameterSpec with Show::{output, to_string}

///|
pub impl @debug.Debug for DHParameterSpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DHParameterSpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DHParameterSpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsDHParameterSpec {
  fn as_dh_parameter_spec(Self) -> DHParameterSpec
}

///|
pub impl IsDHParameterSpec for DHParameterSpec with fn as_dh_parameter_spec(
  self,
) {
  self
}

///|
pub extend DHParameterSpec with IsDHParameterSpec::{as_dh_parameter_spec}

///|
pub impl @JavaLang.IsObject for DHParameterSpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DHParameterSpec with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecuritySpec.IsAlgorithmParameterSpec for DHParameterSpec with fn as_algorithm_parameter_spec(
  self,
) {
  @JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(self.0)
}

///|
pub extend DHParameterSpec with @JavaSecuritySpec.IsAlgorithmParameterSpec::{
  as_algorithm_parameter_spec,
}

///|
let m_dh_parameter_spec__g : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DHParameterSpec", b"getG", b"()Ljava/math/BigInteger;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHParameterSpec#getG()>
pub fn DHParameterSpec::g(self : DHParameterSpec) -> @JavaMath.BigInteger? {
  let value = m_dh_parameter_spec__g.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaMath.BigInteger::from_jobject(obj))
  }
}

///|
let m_dh_parameter_spec__l : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DHParameterSpec", b"getL", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHParameterSpec#getL()>
pub fn DHParameterSpec::l(self : DHParameterSpec) -> Int32 {
  let value = m_dh_parameter_spec__l.invoke_i32_0(self.0)
  value
}

///|
let m_dh_parameter_spec__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DHParameterSpec", b"<init>", b"(Ljava/math/BigInteger;Ljava/math/BigInteger;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHParameterSpec#DHParameterSpec(java.math.BigInteger,%20java.math.BigInteger)>
pub fn[T0 : @JavaMath.IsBigInteger, T1 : @JavaMath.IsBigInteger] DHParameterSpec::new(
  p : T0,
  g : T1,
) -> DHParameterSpec {
  let args = m_dh_parameter_spec__new.borrow_args(2)
  let held0 = p.as_big_integer().as_jobject()
  args.set_obj(0, held0)
  let held1 = g.as_big_integer().as_jobject()
  args.set_obj(1, held1)
  let made = m_dh_parameter_spec__new.invoke_new(args)
  m_dh_parameter_spec__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DHParameterSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DHParameterSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dh_parameter_spec__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DHParameterSpec", b"<init>", b"(Ljava/math/BigInteger;Ljava/math/BigInteger;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHParameterSpec#DHParameterSpec(java.math.BigInteger,%20java.math.BigInteger,%20int)>
pub fn[T0 : @JavaMath.IsBigInteger, T1 : @JavaMath.IsBigInteger] DHParameterSpec::new_int(
  p : T0,
  g : T1,
  l : Int32,
) -> DHParameterSpec {
  let args = m_dh_parameter_spec__new_int.borrow_args(3)
  let held0 = p.as_big_integer().as_jobject()
  args.set_obj(0, held0)
  let held1 = g.as_big_integer().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, l)
  let made = m_dh_parameter_spec__new_int.invoke_new(args)
  m_dh_parameter_spec__new_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DHParameterSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DHParameterSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dh_parameter_spec__p : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DHParameterSpec", b"getP", b"()Ljava/math/BigInteger;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHParameterSpec#getP()>
pub fn DHParameterSpec::p(self : DHParameterSpec) -> @JavaMath.BigInteger? {
  let value = m_dh_parameter_spec__p.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaMath.BigInteger::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DHParameterSpec::cast(
  obj : T,
) -> DHParameterSpec? {
  @JniRuntime.cast(obj.as_jobject())
}
