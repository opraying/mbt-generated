/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzj>
/// java: com.android.billingclient.api.zzj
pub struct Zzj {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzj with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzj with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzj with static_class_name() {
  Some(b"com/android/billingclient/api/zzj")
}

pub impl Eq for Zzj with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzj with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzj with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzj with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzj with Eq::{equal, not_equal}

pub extend Zzj with Hash::{hash_combine, hash}

pub extend Zzj with Show::{output, to_string}

pub impl @debug.Debug for Zzj with to_repr(self) {
  @debug.Repr::opaque_("Zzj", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzj with @debug.Debug::{to_repr}

pub(open) trait IsZzj {
  as_zzj(Self) -> Zzj
}

pub impl IsZzj for Zzj with as_zzj(self) {
  self
}

pub extend Zzj with IsZzj::{as_zzj}

pub impl @JavaLang.IsObject for Zzj with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zzj with @JavaLang.IsObject::{as_object}

pub impl @JavaLangAnnotation.IsAnnotation for Zzj with as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

pub extend Zzj with @JavaLangAnnotation.IsAnnotation::{as_annotation}

pub fn[T : @JniRuntime.JavaObject] Zzj::cast(obj : T) -> Zzj? {
  @JniRuntime.cast(obj.as_jobject())
}

