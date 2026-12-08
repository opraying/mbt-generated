///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcp>
/// java: com.android.billingclient.api.zzcp
pub struct Zzcp {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzcp with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzcp with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzcp with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzcp")
}

///|
pub impl Eq for Zzcp with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzcp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzcp with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzcp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzcp with Eq::{equal, not_equal}

///|
pub extend Zzcp with Hash::{hash_combine, hash}

///|
pub extend Zzcp with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzcp with fn to_repr(self) {
  @debug.Repr::opaque_("Zzcp", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzcp with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzcp {
  fn as_zzcp(Self) -> Zzcp
}

///|
pub impl IsZzcp for Zzcp with fn as_zzcp(self) {
  self
}

///|
pub extend Zzcp with IsZzcp::{as_zzcp}

///|
pub impl @JavaLang.IsObject for Zzcp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzcp with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Zzcp::cast(obj : T) -> Zzcp? {
  @JniRuntime.cast(obj.as_jobject())
}
