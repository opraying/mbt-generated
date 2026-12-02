/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzi>
/// java: com.android.billingclient.api.zzi
pub struct Zzi {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzi with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzi with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzi with static_class_name() {
  Some(b"com/android/billingclient/api/zzi")
}

pub impl Eq for Zzi with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzi with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzi with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzi with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzi with Eq::{equal, not_equal}

pub extend Zzi with Hash::{hash_combine, hash}

pub extend Zzi with Show::{output, to_string}

pub impl @debug.Debug for Zzi with to_repr(self) {
  @debug.Repr::opaque_("Zzi", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzi with @debug.Debug::{to_repr}

pub(open) trait IsZzi {
  as_zzi(Self) -> Zzi
}

pub impl IsZzi for Zzi with as_zzi(self) {
  self
}

pub extend Zzi with IsZzi::{as_zzi}

pub impl @JavaLang.IsObject for Zzi with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zzi with @JavaLang.IsObject::{as_object}

pub impl @JavaLangAnnotation.IsAnnotation for Zzi with as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

pub extend Zzi with @JavaLangAnnotation.IsAnnotation::{as_annotation}

pub fn[T : @JniRuntime.JavaObject] Zzi::cast(obj : T) -> Zzi? {
  @JniRuntime.cast(obj.as_jobject())
}

