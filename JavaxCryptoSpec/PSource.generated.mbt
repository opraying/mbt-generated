///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PSource>
/// java: javax.crypto.spec.PSource
pub struct PSource(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PSource with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PSource with fn from_jobject(obj) {
  PSource(obj)
}

///|
pub impl @JniRuntime.JavaObject for PSource with fn static_class_name() {
  Some(b"javax/crypto/spec/PSource")
}

///|
pub impl Eq for PSource with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PSource with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PSource with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PSource with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PSource with Eq::{equal, not_equal}

///|
pub extend PSource with Hash::{hash_combine, hash}

///|
pub extend PSource with Show::{output, to_string}

///|
pub impl @debug.Debug for PSource with fn to_repr(self) {
  @debug.Repr::opaque_("PSource", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PSource with @debug.Debug::{to_repr}

///|
pub(open) trait IsPSource {
  fn as_p_source(Self) -> PSource
}

///|
pub impl IsPSource for PSource with fn as_p_source(self) {
  self
}

///|
pub extend PSource with IsPSource::{as_p_source}

///|
pub impl @JavaLang.IsObject for PSource with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PSource with @JavaLang.IsObject::{as_object}

///|
let m_p_source__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/PSource", b"getAlgorithm", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PSource#getAlgorithm()>
pub fn PSource::algorithm(self : PSource) -> String? {
  let value = m_p_source__algorithm.invoke_string_0(self.0)
  value
}

///|
let m_p_source__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/PSource", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PSource#PSource(java.lang.String)>
pub fn PSource::new(p_src_name : String) -> PSource {
  let args = m_p_source__new.borrow_args(1)
  args.set_string(0, p_src_name)
  let made = m_p_source__new.invoke_new(args)
  args.drop_locals()
  m_p_source__new.release_args()
  match made {
    Some(obj) => PSource::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PSource::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PSource::cast(obj : T) -> PSource? {
  @JniRuntime.cast(obj.as_jobject())
}
