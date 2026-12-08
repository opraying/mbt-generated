///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zza>
/// java: com.android.billingclient.api.zza
pub struct Zza {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zza with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zza with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zza with fn static_class_name() {
  Some(b"com/android/billingclient/api/zza")
}

///|
pub impl Eq for Zza with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zza with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zza with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zza with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zza with Eq::{equal, not_equal}

///|
pub extend Zza with Hash::{hash_combine, hash}

///|
pub extend Zza with Show::{output, to_string}

///|
pub impl @debug.Debug for Zza with fn to_repr(self) {
  @debug.Repr::opaque_("Zza", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zza with @debug.Debug::{to_repr}

///|
pub(open) trait IsZza {
  fn as_zza(Self) -> Zza
}

///|
pub impl IsZza for Zza with fn as_zza(self) {
  self
}

///|
pub extend Zza with IsZza::{as_zza}

///|
pub impl @JavaLang.IsObject for Zza with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zza with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Zza::cast(obj : T) -> Zza? {
  @JniRuntime.cast(obj.as_jobject())
}
