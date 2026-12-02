/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzo>
/// java: com.android.billingclient.api.zzo
pub struct Zzo {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzo with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzo with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzo with static_class_name() {
  Some(b"com/android/billingclient/api/zzo")
}

pub impl Eq for Zzo with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzo with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzo with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzo with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzo with Eq::{equal, not_equal}

pub extend Zzo with Hash::{hash_combine, hash}

pub extend Zzo with Show::{output, to_string}

pub impl @debug.Debug for Zzo with to_repr(self) {
  @debug.Repr::opaque_("Zzo", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzo with @debug.Debug::{to_repr}

pub(open) trait IsZzo {
  as_zzo(Self) -> Zzo
}

pub impl IsZzo for Zzo with as_zzo(self) {
  self
}

pub extend Zzo with IsZzo::{as_zzo}

pub impl @JavaLang.IsObject for Zzo with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zzo with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] Zzo::cast(obj : T) -> Zzo? {
  @JniRuntime.cast(obj.as_jobject())
}

