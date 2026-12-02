/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zze>
/// java: com.android.billingclient.api.zze
pub struct Zze {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zze with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zze with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zze with static_class_name() {
  Some(b"com/android/billingclient/api/zze")
}

pub impl Eq for Zze with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zze with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zze with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zze with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zze with Eq::{equal, not_equal}

pub extend Zze with Hash::{hash_combine, hash}

pub extend Zze with Show::{output, to_string}

pub impl @debug.Debug for Zze with to_repr(self) {
  @debug.Repr::opaque_("Zze", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zze with @debug.Debug::{to_repr}

pub(open) trait IsZze {
  as_zze(Self) -> Zze
}

pub impl IsZze for Zze with as_zze(self) {
  self
}

pub extend Zze with IsZze::{as_zze}

pub impl @JavaLang.IsObject for Zze with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zze with @JavaLang.IsObject::{as_object}

pub impl @JavaLangAnnotation.IsAnnotation for Zze with as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

pub extend Zze with @JavaLangAnnotation.IsAnnotation::{as_annotation}

pub fn[T : @JniRuntime.JavaObject] Zze::cast(obj : T) -> Zze? {
  @JniRuntime.cast(obj.as_jobject())
}

