///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbl>
/// java: com.android.billingclient.api.zzbl
pub struct Zzbl {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzbl with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzbl with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzbl with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzbl")
}

///|
pub impl Eq for Zzbl with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzbl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzbl with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzbl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzbl with Eq::{equal, not_equal}

///|
pub extend Zzbl with Hash::{hash_combine, hash}

///|
pub extend Zzbl with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzbl with fn to_repr(self) {
  @debug.Repr::opaque_("Zzbl", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzbl with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzbl {
  fn as_zzbl(Self) -> Zzbl
}

///|
pub impl IsZzbl for Zzbl with fn as_zzbl(self) {
  self
}

///|
pub extend Zzbl with IsZzbl::{as_zzbl}

///|
pub impl @JavaLang.IsObject for Zzbl with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzbl with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Zzbl::cast(obj : T) -> Zzbl? {
  @JniRuntime.cast(obj.as_jobject())
}
