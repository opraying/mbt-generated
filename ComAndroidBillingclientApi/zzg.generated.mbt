///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzg>
/// java: com.android.billingclient.api.zzg
pub struct Zzg {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzg with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzg with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzg with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzg")
}

///|
pub impl Eq for Zzg with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzg with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzg with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzg with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzg with Eq::{equal, not_equal}

///|
pub extend Zzg with Hash::{hash_combine, hash}

///|
pub extend Zzg with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzg with fn to_repr(self) {
  @debug.Repr::opaque_("Zzg", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzg with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzg {
  fn as_zzg(Self) -> Zzg
}

///|
pub impl IsZzg for Zzg with fn as_zzg(self) {
  self
}

///|
pub extend Zzg with IsZzg::{as_zzg}

///|
pub impl @JavaLang.IsObject for Zzg with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzg with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for Zzg with fn as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

///|
pub extend Zzg with @JavaLangAnnotation.IsAnnotation::{as_annotation}

///|
pub fn[T : @JniRuntime.JavaObject] Zzg::cast(obj : T) -> Zzg? {
  @JniRuntime.cast(obj.as_jobject())
}
