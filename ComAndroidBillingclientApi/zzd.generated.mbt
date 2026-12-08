///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzd>
/// java: com.android.billingclient.api.zzd
pub struct Zzd {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzd with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzd with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzd with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzd")
}

///|
pub impl Eq for Zzd with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzd with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzd with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzd with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzd with Eq::{equal, not_equal}

///|
pub extend Zzd with Hash::{hash_combine, hash}

///|
pub extend Zzd with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzd with fn to_repr(self) {
  @debug.Repr::opaque_("Zzd", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzd with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzd {
  fn as_zzd(Self) -> Zzd
}

///|
pub impl IsZzd for Zzd with fn as_zzd(self) {
  self
}

///|
pub extend Zzd with IsZzd::{as_zzd}

///|
pub impl @JavaLang.IsObject for Zzd with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzd with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Zzd::cast(obj : T) -> Zzd? {
  @JniRuntime.cast(obj.as_jobject())
}
