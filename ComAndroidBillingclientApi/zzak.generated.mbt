/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzak>
/// java: com.android.billingclient.api.zzak
pub struct Zzak {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzak with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzak with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzak with static_class_name() {
  Some(b"com/android/billingclient/api/zzak")
}

pub impl Eq for Zzak with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzak with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzak with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzak with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzak with Eq::{equal, not_equal}

pub extend Zzak with Hash::{hash_combine, hash}

pub extend Zzak with Show::{output, to_string}

pub impl @debug.Debug for Zzak with to_repr(self) {
  @debug.Repr::opaque_("Zzak", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzak with @debug.Debug::{to_repr}

pub(open) trait IsZzak {
  as_zzak(Self) -> Zzak
}

pub impl IsZzak for Zzak with as_zzak(self) {
  self
}

pub extend Zzak with IsZzak::{as_zzak}

pub impl @JavaLang.IsObject for Zzak with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zzak with @JavaLang.IsObject::{as_object}

pub impl @JavaLang.IsRunnable for Zzak with as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

pub extend Zzak with @JavaLang.IsRunnable::{as_runnable}

let m_zzak_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/android/billingclient/api/zzak", b"run", b"()V", false)
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzak#run()>
pub fn Zzak::run(self : Zzak) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzak_run.invoke_void(self.obj, args)
}

pub fn[T : @JniRuntime.JavaObject] Zzak::cast(obj : T) -> Zzak? {
  @JniRuntime.cast(obj.as_jobject())
}

