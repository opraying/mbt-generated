///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcs>
/// java: com.android.billingclient.api.zzcs
pub struct Zzcs {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzcs with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzcs with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzcs with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzcs")
}

///|
pub impl Eq for Zzcs with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzcs with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzcs with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzcs with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzcs with Eq::{equal, not_equal}

///|
pub extend Zzcs with Hash::{hash_combine, hash}

///|
pub extend Zzcs with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzcs with fn to_repr(self) {
  @debug.Repr::opaque_("Zzcs", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzcs with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzcs {
  fn as_zzcs(Self) -> Zzcs
}

///|
pub impl IsZzcs for Zzcs with fn as_zzcs(self) {
  self
}

///|
pub extend Zzcs with IsZzcs::{as_zzcs}

///|
pub impl @JavaLang.IsObject for Zzcs with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzcs with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Zzcs::cast(obj : T) -> Zzcs? {
  @JniRuntime.cast(obj.as_jobject())
}
