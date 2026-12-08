///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHPublicKeySpec>
/// java: javax.crypto.spec.DHPublicKeySpec
pub struct DHPublicKeySpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DHPublicKeySpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DHPublicKeySpec with fn from_jobject(obj) {
  DHPublicKeySpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for DHPublicKeySpec with fn static_class_name() {
  Some(b"javax/crypto/spec/DHPublicKeySpec")
}

///|
pub impl Eq for DHPublicKeySpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DHPublicKeySpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DHPublicKeySpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DHPublicKeySpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DHPublicKeySpec with Eq::{equal, not_equal}

///|
pub extend DHPublicKeySpec with Hash::{hash_combine, hash}

///|
pub extend DHPublicKeySpec with Show::{output, to_string}

///|
pub impl @debug.Debug for DHPublicKeySpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DHPublicKeySpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DHPublicKeySpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsDHPublicKeySpec {
  fn as_dh_public_key_spec(Self) -> DHPublicKeySpec
}

///|
pub impl IsDHPublicKeySpec for DHPublicKeySpec with fn as_dh_public_key_spec(
  self,
) {
  self
}

///|
pub extend DHPublicKeySpec with IsDHPublicKeySpec::{as_dh_public_key_spec}

///|
pub impl @JavaLang.IsObject for DHPublicKeySpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DHPublicKeySpec with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecuritySpec.IsKeySpec for DHPublicKeySpec with fn as_key_spec(
  self,
) {
  @JavaSecuritySpec.KeySpec::from_jobject(self.0)
}

///|
pub extend DHPublicKeySpec with @JavaSecuritySpec.IsKeySpec::{as_key_spec}

///|
let m_dh_public_key_spec__g : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DHPublicKeySpec", b"getG", b"()Ljava/math/BigInteger;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHPublicKeySpec#getG()>
pub fn DHPublicKeySpec::g(self : DHPublicKeySpec) -> @JavaMath.BigInteger? {
  let value = m_dh_public_key_spec__g.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaMath.BigInteger::from_jobject(obj))
  }
}

///|
let m_dh_public_key_spec__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DHPublicKeySpec", b"<init>", b"(Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHPublicKeySpec#DHPublicKeySpec(java.math.BigInteger,%20java.math.BigInteger,%20java.math.BigInteger)>
pub fn[
  T0 : @JavaMath.IsBigInteger,
  T1 : @JavaMath.IsBigInteger,
  T2 : @JavaMath.IsBigInteger,
] DHPublicKeySpec::new(
  y : T0,
  p : T1,
  g : T2,
) -> DHPublicKeySpec {
  let args = m_dh_public_key_spec__new.borrow_args(3)
  let held0 = y.as_big_integer().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_big_integer().as_jobject()
  args.set_obj(1, held1)
  let held2 = g.as_big_integer().as_jobject()
  args.set_obj(2, held2)
  let made = m_dh_public_key_spec__new.invoke_new(args)
  m_dh_public_key_spec__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => DHPublicKeySpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DHPublicKeySpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dh_public_key_spec__p : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DHPublicKeySpec", b"getP", b"()Ljava/math/BigInteger;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHPublicKeySpec#getP()>
pub fn DHPublicKeySpec::p(self : DHPublicKeySpec) -> @JavaMath.BigInteger? {
  let value = m_dh_public_key_spec__p.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaMath.BigInteger::from_jobject(obj))
  }
}

///|
let m_dh_public_key_spec__y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DHPublicKeySpec", b"getY", b"()Ljava/math/BigInteger;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHPublicKeySpec#getY()>
pub fn DHPublicKeySpec::y(self : DHPublicKeySpec) -> @JavaMath.BigInteger? {
  let value = m_dh_public_key_spec__y.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaMath.BigInteger::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DHPublicKeySpec::cast(
  obj : T,
) -> DHPublicKeySpec? {
  @JniRuntime.cast(obj.as_jobject())
}
