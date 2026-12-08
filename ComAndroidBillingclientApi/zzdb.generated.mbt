///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzdb>
/// java: com.android.billingclient.api.zzdb
pub struct Zzdb {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzdb with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzdb with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzdb with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzdb")
}

///|
pub impl Eq for Zzdb with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzdb with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzdb with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzdb with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzdb with Eq::{equal, not_equal}

///|
pub extend Zzdb with Hash::{hash_combine, hash}

///|
pub extend Zzdb with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzdb with fn to_repr(self) {
  @debug.Repr::opaque_("Zzdb", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzdb with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzdb {
  fn as_zzdb(Self) -> Zzdb
}

///|
pub impl IsZzdb for Zzdb with fn as_zzdb(self) {
  self
}

///|
pub extend Zzdb with IsZzdb::{as_zzdb}

///|
pub impl @JavaLang.IsObject for Zzdb with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzdb with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Zzdb::cast(obj : T) -> Zzdb? {
  @JniRuntime.cast(obj.as_jobject())
}
