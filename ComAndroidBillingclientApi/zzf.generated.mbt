///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzf>
/// java: com.android.billingclient.api.zzf
pub struct Zzf {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzf with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzf with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzf with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzf")
}

///|
pub impl Eq for Zzf with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzf with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzf with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzf with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzf with Eq::{equal, not_equal}

///|
pub extend Zzf with Hash::{hash_combine, hash}

///|
pub extend Zzf with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzf with fn to_repr(self) {
  @debug.Repr::opaque_("Zzf", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzf with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzf {
  fn as_zzf(Self) -> Zzf
}

///|
pub impl IsZzf for Zzf with fn as_zzf(self) {
  self
}

///|
pub extend Zzf with IsZzf::{as_zzf}

///|
pub impl @JavaLang.IsObject for Zzf with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzf with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for Zzf with fn as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

///|
pub extend Zzf with @JavaLangAnnotation.IsAnnotation::{as_annotation}

///|
pub fn[T : @JniRuntime.JavaObject] Zzf::cast(obj : T) -> Zzf? {
  @JniRuntime.cast(obj.as_jobject())
}
