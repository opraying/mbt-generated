///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/GCMParameterSpec>
/// java: javax.crypto.spec.GCMParameterSpec
pub struct GCMParameterSpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GCMParameterSpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GCMParameterSpec with fn from_jobject(obj) {
  GCMParameterSpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for GCMParameterSpec with fn static_class_name() {
  Some(b"javax/crypto/spec/GCMParameterSpec")
}

///|
pub impl Eq for GCMParameterSpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GCMParameterSpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GCMParameterSpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GCMParameterSpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GCMParameterSpec with Eq::{equal, not_equal}

///|
pub extend GCMParameterSpec with Hash::{hash_combine, hash}

///|
pub extend GCMParameterSpec with Show::{output, to_string}

///|
pub impl @debug.Debug for GCMParameterSpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GCMParameterSpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GCMParameterSpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsGCMParameterSpec {
  fn as_gcm_parameter_spec(Self) -> GCMParameterSpec
}

///|
pub impl IsGCMParameterSpec for GCMParameterSpec with fn as_gcm_parameter_spec(
  self,
) {
  self
}

///|
pub extend GCMParameterSpec with IsGCMParameterSpec::{as_gcm_parameter_spec}

///|
pub impl @JavaLang.IsObject for GCMParameterSpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GCMParameterSpec with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecuritySpec.IsAlgorithmParameterSpec for GCMParameterSpec with fn as_algorithm_parameter_spec(
  self,
) {
  @JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(self.0)
}

///|
pub extend GCMParameterSpec with @JavaSecuritySpec.IsAlgorithmParameterSpec::{
  as_algorithm_parameter_spec,
}

///|
let m_gcm_parameter_spec__iv : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/GCMParameterSpec", b"getIV", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/GCMParameterSpec#getIV()>
pub fn GCMParameterSpec::iv(self : GCMParameterSpec) -> @JniRuntime.JByteArray? {
  let value = m_gcm_parameter_spec__iv.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_gcm_parameter_spec__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/GCMParameterSpec", b"<init>", b"(I[B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/GCMParameterSpec#GCMParameterSpec(int,%20byte[])>
pub fn GCMParameterSpec::new(
  t_len : Int32,
  src : @JniRuntime.JByteArray,
) -> GCMParameterSpec {
  let args = m_gcm_parameter_spec__new.borrow_args(2)
  args.set_i32(0, t_len)
  let held1 = src.as_jobject()
  args.set_obj(1, held1)
  let made = m_gcm_parameter_spec__new.invoke_new(args)
  m_gcm_parameter_spec__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => GCMParameterSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GCMParameterSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gcm_parameter_spec__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/GCMParameterSpec", b"<init>", b"(I[BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/GCMParameterSpec#GCMParameterSpec(int,%20byte[],%20int,%20int)>
pub fn GCMParameterSpec::new_int_int(
  t_len : Int32,
  src : @JniRuntime.JByteArray,
  offset : Int32,
  len : Int32,
) -> GCMParameterSpec {
  let args = m_gcm_parameter_spec__new_int_int.borrow_args(4)
  args.set_i32(0, t_len)
  let held1 = src.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, len)
  let made = m_gcm_parameter_spec__new_int_int.invoke_new(args)
  m_gcm_parameter_spec__new_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => GCMParameterSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GCMParameterSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gcm_parameter_spec__t_len : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/GCMParameterSpec", b"getTLen", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/GCMParameterSpec#getTLen()>
pub fn GCMParameterSpec::t_len(self : GCMParameterSpec) -> Int32 {
  let value = m_gcm_parameter_spec__t_len.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] GCMParameterSpec::cast(
  obj : T,
) -> GCMParameterSpec? {
  @JniRuntime.cast(obj.as_jobject())
}
