///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzda>
/// java: com.android.billingclient.api.zzda
pub struct Zzda {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzda with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzda with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzda with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzda")
}

///|
pub impl Eq for Zzda with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzda with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzda with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzda with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzda with Eq::{equal, not_equal}

///|
pub extend Zzda with Hash::{hash_combine, hash}

///|
pub extend Zzda with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzda with fn to_repr(self) {
  @debug.Repr::opaque_("Zzda", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzda with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzda {
  fn as_zzda(Self) -> Zzda
}

///|
pub impl IsZzda for Zzda with fn as_zzda(self) {
  self
}

///|
pub extend Zzda with IsZzda::{as_zzda}

///|
pub impl @JavaLang.IsObject for Zzda with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzda with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Zzda::cast(obj : T) -> Zzda? {
  @JniRuntime.cast(obj.as_jobject())
}
