/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzae>
/// java: com.android.billingclient.api.zzae
pub struct Zzae {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzae with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzae with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzae with static_class_name() {
  Some(b"com/android/billingclient/api/zzae")
}

pub impl Eq for Zzae with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzae with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzae with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzae with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzae with Eq::{equal, not_equal}

pub extend Zzae with Hash::{hash_combine, hash}

pub extend Zzae with Show::{output, to_string}

pub impl @debug.Debug for Zzae with to_repr(self) {
  @debug.Repr::opaque_("Zzae", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzae with @debug.Debug::{to_repr}

pub(open) trait IsZzae {
  as_zzae(Self) -> Zzae
}

pub impl IsZzae for Zzae with as_zzae(self) {
  self
}

pub extend Zzae with IsZzae::{as_zzae}

pub impl @JavaLang.IsObject for Zzae with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zzae with @JavaLang.IsObject::{as_object}

pub impl @JavaLang.IsRunnable for Zzae with as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

pub extend Zzae with @JavaLang.IsRunnable::{as_runnable}

let m_zzae_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/android/billingclient/api/zzae", b"run", b"()V", false)
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzae#run()>
pub fn Zzae::run(self : Zzae) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzae_run.invoke_void(self.obj, args)
}

pub fn[T : @JniRuntime.JavaObject] Zzae::cast(obj : T) -> Zzae? {
  @JniRuntime.cast(obj.as_jobject())
}

