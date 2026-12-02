/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzl>
/// java: com.android.billingclient.api.zzl
pub struct Zzl {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzl with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzl with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzl with static_class_name() {
  Some(b"com/android/billingclient/api/zzl")
}

pub impl Eq for Zzl with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzl with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzl with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzl with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzl with Eq::{equal, not_equal}

pub extend Zzl with Hash::{hash_combine, hash}

pub extend Zzl with Show::{output, to_string}

pub impl @debug.Debug for Zzl with to_repr(self) {
  @debug.Repr::opaque_("Zzl", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzl with @debug.Debug::{to_repr}

pub(open) trait IsZzl {
  as_zzl(Self) -> Zzl
}

pub impl IsZzl for Zzl with as_zzl(self) {
  self
}

pub extend Zzl with IsZzl::{as_zzl}

pub impl @JavaLang.IsObject for Zzl with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zzl with @JavaLang.IsObject::{as_object}

pub impl @JavaLangAnnotation.IsAnnotation for Zzl with as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

pub extend Zzl with @JavaLangAnnotation.IsAnnotation::{as_annotation}

pub fn[T : @JniRuntime.JavaObject] Zzl::cast(obj : T) -> Zzl? {
  @JniRuntime.cast(obj.as_jobject())
}

