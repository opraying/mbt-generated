/// Docs: <https://developer.android.com/reference/java/lang/SuppressWarnings>
/// java: java.lang.SuppressWarnings
pub struct SuppressWarnings(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for SuppressWarnings with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for SuppressWarnings with from_jobject(obj) {
  SuppressWarnings(obj)
}

pub impl @JniRuntime.JavaObject for SuppressWarnings with static_class_name() {
  Some(b"java/lang/SuppressWarnings")
}

pub impl Eq for SuppressWarnings with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for SuppressWarnings with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for SuppressWarnings with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend SuppressWarnings with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend SuppressWarnings with Eq::{equal, not_equal}

pub extend SuppressWarnings with Hash::{hash_combine, hash}

pub extend SuppressWarnings with Show::{output, to_string}

pub impl @debug.Debug for SuppressWarnings with to_repr(self) {
  @debug.Repr::opaque_("SuppressWarnings", @debug.Repr::literal(self.0.to_string()))
}

pub extend SuppressWarnings with @debug.Debug::{to_repr}

pub(open) trait IsSuppressWarnings {
  as_suppress_warnings(Self) -> SuppressWarnings
}

pub impl IsSuppressWarnings for SuppressWarnings with as_suppress_warnings(self) {
  self
}

pub extend SuppressWarnings with IsSuppressWarnings::{as_suppress_warnings}

pub impl IsObject for SuppressWarnings with as_object(self) {
  Object::from_jobject(self.0)
}

pub extend SuppressWarnings with IsObject::{as_object}

pub impl @JavaLangAnnotation.IsAnnotation for SuppressWarnings with as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

pub extend SuppressWarnings with @JavaLangAnnotation.IsAnnotation::{as_annotation}

let m_suppress_warnings__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/lang/SuppressWarnings", b"value", b"()[Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/java/lang/SuppressWarnings#value()>
pub fn SuppressWarnings::value(self : SuppressWarnings) -> @JniRuntime.JObjectArray[JString]? {
  let value = m_suppress_warnings__value.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] SuppressWarnings::cast(obj : T) -> SuppressWarnings? {
  @JniRuntime.cast(obj.as_jobject())
}

