/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcq>
/// java: com.android.billingclient.api.zzcq
pub struct Zzcq {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzcq with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzcq with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzcq with static_class_name() {
  Some(b"com/android/billingclient/api/zzcq")
}

pub impl Eq for Zzcq with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzcq with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzcq with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzcq with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzcq with Eq::{equal, not_equal}

pub extend Zzcq with Hash::{hash_combine, hash}

pub extend Zzcq with Show::{output, to_string}

pub impl @debug.Debug for Zzcq with to_repr(self) {
  @debug.Repr::opaque_("Zzcq", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzcq with @debug.Debug::{to_repr}

pub(open) trait IsZzcq {
  as_zzcq(Self) -> Zzcq
}

pub impl IsZzcq for Zzcq with as_zzcq(self) {
  self
}

pub extend Zzcq with IsZzcq::{as_zzcq}

pub impl @JavaLang.IsObject for Zzcq with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zzcq with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] Zzcq::cast(obj : T) -> Zzcq? {
  @JniRuntime.cast(obj.as_jobject())
}

