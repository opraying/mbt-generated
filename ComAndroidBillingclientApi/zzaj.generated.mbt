/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzaj>
/// java: com.android.billingclient.api.zzaj
pub struct Zzaj {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzaj with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzaj with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzaj with static_class_name() {
  Some(b"com/android/billingclient/api/zzaj")
}

pub impl Eq for Zzaj with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzaj with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzaj with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzaj with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzaj with Eq::{equal, not_equal}

pub extend Zzaj with Hash::{hash_combine, hash}

pub extend Zzaj with Show::{output, to_string}

pub impl @debug.Debug for Zzaj with to_repr(self) {
  @debug.Repr::opaque_("Zzaj", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzaj with @debug.Debug::{to_repr}

pub(open) trait IsZzaj {
  as_zzaj(Self) -> Zzaj
}

pub impl IsZzaj for Zzaj with as_zzaj(self) {
  self
}

pub extend Zzaj with IsZzaj::{as_zzaj}

pub impl @JavaLang.IsObject for Zzaj with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zzaj with @JavaLang.IsObject::{as_object}

pub impl @JavaLang.IsRunnable for Zzaj with as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

pub extend Zzaj with @JavaLang.IsRunnable::{as_runnable}

let m_zzaj_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/android/billingclient/api/zzaj", b"run", b"()V", false)
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzaj#run()>
pub fn Zzaj::run(self : Zzaj) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzaj_run.invoke_void(self.obj, args)
}

pub fn[T : @JniRuntime.JavaObject] Zzaj::cast(obj : T) -> Zzaj? {
  @JniRuntime.cast(obj.as_jobject())
}

