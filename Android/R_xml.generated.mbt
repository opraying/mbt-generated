///|
/// Docs: <https://developer.android.com/reference/android/R.xml>
/// java: android.R$xml
pub struct R_xml(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_xml with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_xml with fn from_jobject(obj) {
  R_xml(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_xml with fn static_class_name() {
  Some(b"android/R$xml")
}

///|
pub impl Eq for R_xml with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_xml with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_xml with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_xml with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_xml with Eq::{equal, not_equal}

///|
pub extend R_xml with Hash::{hash_combine, hash}

///|
pub extend R_xml with Show::{output, to_string}

///|
pub impl @debug.Debug for R_xml with fn to_repr(self) {
  @debug.Repr::opaque_("R_xml", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R_xml with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_xml {
  fn as_r_xml(Self) -> R_xml
}

///|
pub impl IsR_xml for R_xml with fn as_r_xml(self) {
  self
}

///|
pub extend R_xml with IsR_xml::{as_r_xml}

///|
pub impl @JavaLang.IsObject for R_xml with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_xml with @JavaLang.IsObject::{as_object}

///|
let m_r_xml__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$xml", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.xml#xml()>
pub fn R_xml::new() -> R_xml {
  let made = m_r_xml__new.invoke_new_0()
  match made {
    Some(obj) => R_xml::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_xml::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_xml::cast(obj : T) -> R_xml? {
  @JniRuntime.cast(obj.as_jobject())
}
