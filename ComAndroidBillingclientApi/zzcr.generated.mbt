///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcr>
/// java: com.android.billingclient.api.zzcr
pub struct Zzcr {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzcr with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzcr with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzcr with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzcr")
}

///|
pub impl Eq for Zzcr with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzcr with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzcr with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzcr with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzcr with Eq::{equal, not_equal}

///|
pub extend Zzcr with Hash::{hash_combine, hash}

///|
pub extend Zzcr with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzcr with fn to_repr(self) {
  @debug.Repr::opaque_("Zzcr", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzcr with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzcr {
  fn as_zzcr(Self) -> Zzcr
}

///|
pub impl IsZzcr for Zzcr with fn as_zzcr(self) {
  self
}

///|
pub extend Zzcr with IsZzcr::{as_zzcr}

///|
pub impl @JavaLang.IsObject for Zzcr with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzcr with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Zzcr::cast(obj : T) -> Zzcr? {
  @JniRuntime.cast(obj.as_jobject())
}
