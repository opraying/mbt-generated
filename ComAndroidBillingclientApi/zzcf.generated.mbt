///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcf>
/// java: com.android.billingclient.api.zzcf
pub struct Zzcf {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzcf with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzcf with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzcf with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzcf")
}

///|
pub impl Eq for Zzcf with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzcf with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzcf with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzcf with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzcf with Eq::{equal, not_equal}

///|
pub extend Zzcf with Hash::{hash_combine, hash}

///|
pub extend Zzcf with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzcf with fn to_repr(self) {
  @debug.Repr::opaque_("Zzcf", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzcf with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzcf {
  fn as_zzcf(Self) -> Zzcf
}

///|
pub impl IsZzcf for Zzcf with fn as_zzcf(self) {
  self
}

///|
pub extend Zzcf with IsZzcf::{as_zzcf}

///|
pub impl @JavaLang.IsObject for Zzcf with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzcf with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Zzcf::cast(obj : T) -> Zzcf? {
  @JniRuntime.cast(obj.as_jobject())
}
