///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzci>
/// java: com.android.billingclient.api.zzci
pub struct Zzci {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzci with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzci with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzci with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzci")
}

///|
pub impl Eq for Zzci with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzci with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzci with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzci with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzci with Eq::{equal, not_equal}

///|
pub extend Zzci with Hash::{hash_combine, hash}

///|
pub extend Zzci with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzci with fn to_repr(self) {
  @debug.Repr::opaque_("Zzci", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzci with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzci {
  fn as_zzci(Self) -> Zzci
}

///|
pub impl IsZzci for Zzci with fn as_zzci(self) {
  self
}

///|
pub extend Zzci with IsZzci::{as_zzci}

///|
pub impl @JavaLang.IsObject for Zzci with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzci with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Zzci::cast(obj : T) -> Zzci? {
  @JniRuntime.cast(obj.as_jobject())
}
