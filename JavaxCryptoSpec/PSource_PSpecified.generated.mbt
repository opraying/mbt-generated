///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PSource.PSpecified>
/// java: javax.crypto.spec.PSource$PSpecified
pub struct PSource_PSpecified(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PSource_PSpecified with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PSource_PSpecified with fn from_jobject(obj) {
  PSource_PSpecified(obj)
}

///|
pub impl @JniRuntime.JavaObject for PSource_PSpecified with fn static_class_name() {
  Some(b"javax/crypto/spec/PSource$PSpecified")
}

///|
pub impl Eq for PSource_PSpecified with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PSource_PSpecified with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PSource_PSpecified with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PSource_PSpecified with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PSource_PSpecified with Eq::{equal, not_equal}

///|
pub extend PSource_PSpecified with Hash::{hash_combine, hash}

///|
pub extend PSource_PSpecified with Show::{output, to_string}

///|
pub impl @debug.Debug for PSource_PSpecified with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PSource_PSpecified",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PSource_PSpecified with @debug.Debug::{to_repr}

///|
pub(open) trait IsPSource_PSpecified {
  fn as_p_source_p_specified(Self) -> PSource_PSpecified
}

///|
pub impl IsPSource_PSpecified for PSource_PSpecified with fn as_p_source_p_specified(
  self,
) {
  self
}

///|
pub extend PSource_PSpecified with IsPSource_PSpecified::{
  as_p_source_p_specified,
}

///|
pub impl @JavaLang.IsObject for PSource_PSpecified with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PSource_PSpecified with @JavaLang.IsObject::{as_object}

///|
pub impl IsPSource for PSource_PSpecified with fn as_p_source(self) {
  PSource::from_jobject(self.0)
}

///|
pub extend PSource_PSpecified with IsPSource::{as_p_source}

///|
let f_p_source_p_specified__default : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"javax/crypto/spec/PSource$PSpecified", b"DEFAULT", b"Ljavax/crypto/spec/PSource$PSpecified;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PSource.PSpecified#DEFAULT>
pub fn PSource_PSpecified::get_default() -> PSource_PSpecified? {
  match f_p_source_p_specified__default.get_static_obj() {
    None => None
    Some(obj) => Some(PSource_PSpecified::from_jobject(obj))
  }
}

///|
let m_p_source_p_specified__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/PSource$PSpecified", b"<init>", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PSource.PSpecified#PSpecified(byte[])>
pub fn PSource_PSpecified::new(
  p : @JniRuntime.JByteArray,
) -> PSource_PSpecified {
  let made = m_p_source_p_specified__new.invoke_new_obj(p.as_jobject())
  match made {
    Some(obj) => PSource_PSpecified::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PSource_PSpecified::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_p_source_p_specified__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/PSource$PSpecified", b"getValue", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PSource.PSpecified#getValue()>
pub fn PSource_PSpecified::value(
  self : PSource_PSpecified,
) -> @JniRuntime.JByteArray? {
  let value = m_p_source_p_specified__value.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PSource_PSpecified::cast(
  obj : T,
) -> PSource_PSpecified? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PSource#getAlgorithm()>
pub fn PSource_PSpecified::algorithm(self : PSource_PSpecified) -> String? {
  self.as_p_source().algorithm()
}
