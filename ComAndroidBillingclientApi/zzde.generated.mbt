///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzde>
/// java: com.android.billingclient.api.zzde
pub struct Zzde {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzde with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzde with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzde with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzde")
}

///|
pub impl Eq for Zzde with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzde with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzde with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzde with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzde with Eq::{equal, not_equal}

///|
pub extend Zzde with Hash::{hash_combine, hash}

///|
pub extend Zzde with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzde with fn to_repr(self) {
  @debug.Repr::opaque_("Zzde", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzde with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzde {
  fn as_zzde(Self) -> Zzde
}

///|
pub impl IsZzde for Zzde with fn as_zzde(self) {
  self
}

///|
pub extend Zzde with IsZzde::{as_zzde}

///|
pub impl @JavaLang.IsObject for Zzde with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzde with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Zzde::cast(obj : T) -> Zzde? {
  @JniRuntime.cast(obj.as_jobject())
}
