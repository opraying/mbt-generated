///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcw>
/// java: com.android.billingclient.api.zzcw
pub struct Zzcw {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzcw with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzcw with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzcw with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzcw")
}

///|
pub impl Eq for Zzcw with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzcw with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzcw with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzcw with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzcw with Eq::{equal, not_equal}

///|
pub extend Zzcw with Hash::{hash_combine, hash}

///|
pub extend Zzcw with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzcw with fn to_repr(self) {
  @debug.Repr::opaque_("Zzcw", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzcw with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzcw {
  fn as_zzcw(Self) -> Zzcw
}

///|
pub impl IsZzcw for Zzcw with fn as_zzcw(self) {
  self
}

///|
pub extend Zzcw with IsZzcw::{as_zzcw}

///|
pub impl @JavaLang.IsObject for Zzcw with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzcw with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Zzcw::cast(obj : T) -> Zzcw? {
  @JniRuntime.cast(obj.as_jobject())
}
