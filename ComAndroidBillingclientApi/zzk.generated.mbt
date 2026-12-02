/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzk>
/// java: com.android.billingclient.api.zzk
pub struct Zzk {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzk with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzk with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzk with static_class_name() {
  Some(b"com/android/billingclient/api/zzk")
}

pub impl Eq for Zzk with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzk with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzk with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzk with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzk with Eq::{equal, not_equal}

pub extend Zzk with Hash::{hash_combine, hash}

pub extend Zzk with Show::{output, to_string}

pub impl @debug.Debug for Zzk with to_repr(self) {
  @debug.Repr::opaque_("Zzk", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzk with @debug.Debug::{to_repr}

pub(open) trait IsZzk {
  as_zzk(Self) -> Zzk
}

pub impl IsZzk for Zzk with as_zzk(self) {
  self
}

pub extend Zzk with IsZzk::{as_zzk}

pub impl @JavaLang.IsObject for Zzk with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zzk with @JavaLang.IsObject::{as_object}

pub impl @JavaLangAnnotation.IsAnnotation for Zzk with as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

pub extend Zzk with @JavaLangAnnotation.IsAnnotation::{as_annotation}

pub fn[T : @JniRuntime.JavaObject] Zzk::cast(obj : T) -> Zzk? {
  @JniRuntime.cast(obj.as_jobject())
}

