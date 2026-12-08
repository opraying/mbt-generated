///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzh>
/// java: com.android.billingclient.api.zzh
pub struct Zzh {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzh with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzh with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzh with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzh")
}

///|
pub impl Eq for Zzh with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzh with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzh with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzh with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzh with Eq::{equal, not_equal}

///|
pub extend Zzh with Hash::{hash_combine, hash}

///|
pub extend Zzh with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzh with fn to_repr(self) {
  @debug.Repr::opaque_("Zzh", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzh with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzh {
  fn as_zzh(Self) -> Zzh
}

///|
pub impl IsZzh for Zzh with fn as_zzh(self) {
  self
}

///|
pub extend Zzh with IsZzh::{as_zzh}

///|
pub impl @JavaLang.IsObject for Zzh with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzh with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for Zzh with fn as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

///|
pub extend Zzh with @JavaLangAnnotation.IsAnnotation::{as_annotation}

///|
pub fn[T : @JniRuntime.JavaObject] Zzh::cast(obj : T) -> Zzh? {
  @JniRuntime.cast(obj.as_jobject())
}
