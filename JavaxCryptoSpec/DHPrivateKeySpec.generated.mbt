///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHPrivateKeySpec>
/// java: javax.crypto.spec.DHPrivateKeySpec
pub struct DHPrivateKeySpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DHPrivateKeySpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DHPrivateKeySpec with fn from_jobject(obj) {
  DHPrivateKeySpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for DHPrivateKeySpec with fn static_class_name() {
  Some(b"javax/crypto/spec/DHPrivateKeySpec")
}

///|
pub impl Eq for DHPrivateKeySpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DHPrivateKeySpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DHPrivateKeySpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DHPrivateKeySpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DHPrivateKeySpec with Eq::{equal, not_equal}

///|
pub extend DHPrivateKeySpec with Hash::{hash_combine, hash}

///|
pub extend DHPrivateKeySpec with Show::{output, to_string}

///|
pub impl @debug.Debug for DHPrivateKeySpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DHPrivateKeySpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DHPrivateKeySpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsDHPrivateKeySpec {
  fn as_dh_private_key_spec(Self) -> DHPrivateKeySpec
}

///|
pub impl IsDHPrivateKeySpec for DHPrivateKeySpec with fn as_dh_private_key_spec(
  self,
) {
  self
}

///|
pub extend DHPrivateKeySpec with IsDHPrivateKeySpec::{as_dh_private_key_spec}

///|
pub impl @JavaLang.IsObject for DHPrivateKeySpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DHPrivateKeySpec with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecuritySpec.IsKeySpec for DHPrivateKeySpec with fn as_key_spec(
  self,
) {
  @JavaSecuritySpec.KeySpec::from_jobject(self.0)
}

///|
pub extend DHPrivateKeySpec with @JavaSecuritySpec.IsKeySpec::{as_key_spec}

///|
let m_dh_private_key_spec__g : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DHPrivateKeySpec", b"getG", b"()Ljava/math/BigInteger;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHPrivateKeySpec#getG()>
pub fn DHPrivateKeySpec::g(self : DHPrivateKeySpec) -> @JavaMath.BigInteger? {
  let value = m_dh_private_key_spec__g.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaMath.BigInteger::from_jobject(obj))
  }
}

///|
let m_dh_private_key_spec__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DHPrivateKeySpec", b"<init>", b"(Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHPrivateKeySpec#DHPrivateKeySpec(java.math.BigInteger,%20java.math.BigInteger,%20java.math.BigInteger)>
pub fn[
  T0 : @JavaMath.IsBigInteger,
  T1 : @JavaMath.IsBigInteger,
  T2 : @JavaMath.IsBigInteger,
] DHPrivateKeySpec::new(
  x : T0,
  p : T1,
  g : T2,
) -> DHPrivateKeySpec {
  let args = m_dh_private_key_spec__new.borrow_args(3)
  let held0 = x.as_big_integer().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_big_integer().as_jobject()
  args.set_obj(1, held1)
  let held2 = g.as_big_integer().as_jobject()
  args.set_obj(2, held2)
  let made = m_dh_private_key_spec__new.invoke_new(args)
  m_dh_private_key_spec__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => DHPrivateKeySpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DHPrivateKeySpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dh_private_key_spec__p : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DHPrivateKeySpec", b"getP", b"()Ljava/math/BigInteger;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHPrivateKeySpec#getP()>
pub fn DHPrivateKeySpec::p(self : DHPrivateKeySpec) -> @JavaMath.BigInteger? {
  let value = m_dh_private_key_spec__p.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaMath.BigInteger::from_jobject(obj))
  }
}

///|
let m_dh_private_key_spec__x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DHPrivateKeySpec", b"getX", b"()Ljava/math/BigInteger;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DHPrivateKeySpec#getX()>
pub fn DHPrivateKeySpec::x(self : DHPrivateKeySpec) -> @JavaMath.BigInteger? {
  let value = m_dh_private_key_spec__x.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaMath.BigInteger::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DHPrivateKeySpec::cast(
  obj : T,
) -> DHPrivateKeySpec? {
  @JniRuntime.cast(obj.as_jobject())
}
