///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcz>
/// java: com.android.billingclient.api.zzcz
pub struct Zzcz {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzcz with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzcz with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzcz with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzcz")
}

///|
pub impl Eq for Zzcz with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzcz with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzcz with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzcz with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzcz with Eq::{equal, not_equal}

///|
pub extend Zzcz with Hash::{hash_combine, hash}

///|
pub extend Zzcz with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzcz with fn to_repr(self) {
  @debug.Repr::opaque_("Zzcz", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzcz with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzcz {
  fn as_zzcz(Self) -> Zzcz
}

///|
pub impl IsZzcz for Zzcz with fn as_zzcz(self) {
  self
}

///|
pub extend Zzcz with IsZzcz::{as_zzcz}

///|
pub impl @JavaLang.IsObject for Zzcz with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzcz with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Zzcz::cast(obj : T) -> Zzcz? {
  @JniRuntime.cast(obj.as_jobject())
}
