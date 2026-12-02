/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcf>
/// java: com.android.billingclient.api.zzcf
pub struct Zzcf {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzcf with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzcf with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzcf with static_class_name() {
  Some(b"com/android/billingclient/api/zzcf")
}

pub impl Eq for Zzcf with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzcf with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzcf with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzcf with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzcf with Eq::{equal, not_equal}

pub extend Zzcf with Hash::{hash_combine, hash}

pub extend Zzcf with Show::{output, to_string}

pub impl @debug.Debug for Zzcf with to_repr(self) {
  @debug.Repr::opaque_("Zzcf", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzcf with @debug.Debug::{to_repr}

pub(open) trait IsZzcf {
  as_zzcf(Self) -> Zzcf
}

pub impl IsZzcf for Zzcf with as_zzcf(self) {
  self
}

pub extend Zzcf with IsZzcf::{as_zzcf}

pub impl @JavaLang.IsObject for Zzcf with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zzcf with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] Zzcf::cast(obj : T) -> Zzcf? {
  @JniRuntime.cast(obj.as_jobject())
}

