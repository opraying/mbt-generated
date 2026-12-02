/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzdd>
/// java: com.android.billingclient.api.zzdd
pub struct Zzdd {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzdd with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzdd with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzdd with static_class_name() {
  Some(b"com/android/billingclient/api/zzdd")
}

pub impl Eq for Zzdd with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzdd with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzdd with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzdd with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzdd with Eq::{equal, not_equal}

pub extend Zzdd with Hash::{hash_combine, hash}

pub extend Zzdd with Show::{output, to_string}

pub impl @debug.Debug for Zzdd with to_repr(self) {
  @debug.Repr::opaque_("Zzdd", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzdd with @debug.Debug::{to_repr}

pub(open) trait IsZzdd {
  as_zzdd(Self) -> Zzdd
}

pub impl IsZzdd for Zzdd with as_zzdd(self) {
  self
}

pub extend Zzdd with IsZzdd::{as_zzdd}

pub impl @JavaLang.IsObject for Zzdd with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zzdd with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] Zzdd::cast(obj : T) -> Zzdd? {
  @JniRuntime.cast(obj.as_jobject())
}

