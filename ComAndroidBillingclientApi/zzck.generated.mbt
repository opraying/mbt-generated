///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzck>
/// java: com.android.billingclient.api.zzck
pub struct Zzck {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzck with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzck with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzck with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzck")
}

///|
pub impl Eq for Zzck with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzck with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzck with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzck with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzck with Eq::{equal, not_equal}

///|
pub extend Zzck with Hash::{hash_combine, hash}

///|
pub extend Zzck with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzck with fn to_repr(self) {
  @debug.Repr::opaque_("Zzck", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzck with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzck {
  fn as_zzck(Self) -> Zzck
}

///|
pub impl IsZzck for Zzck with fn as_zzck(self) {
  self
}

///|
pub extend Zzck with IsZzck::{as_zzck}

///|
pub impl @JavaLang.IsObject for Zzck with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzck with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Zzck::cast(obj : T) -> Zzck? {
  @JniRuntime.cast(obj.as_jobject())
}
