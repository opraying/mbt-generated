///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcb>
/// java: com.android.billingclient.api.zzcb
pub struct Zzcb {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzcb with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzcb with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzcb with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzcb")
}

///|
pub impl Eq for Zzcb with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzcb with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzcb with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzcb with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzcb with Eq::{equal, not_equal}

///|
pub extend Zzcb with Hash::{hash_combine, hash}

///|
pub extend Zzcb with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzcb with fn to_repr(self) {
  @debug.Repr::opaque_("Zzcb", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzcb with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzcb {
  fn as_zzcb(Self) -> Zzcb
}

///|
pub impl IsZzcb for Zzcb with fn as_zzcb(self) {
  self
}

///|
pub extend Zzcb with IsZzcb::{as_zzcb}

///|
pub impl @JavaLang.IsObject for Zzcb with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzcb with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Zzcb::cast(obj : T) -> Zzcb? {
  @JniRuntime.cast(obj.as_jobject())
}
