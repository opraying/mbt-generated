/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzaz>
/// java: com.android.billingclient.api.zzaz
pub struct Zzaz {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzaz with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzaz with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzaz with static_class_name() {
  Some(b"com/android/billingclient/api/zzaz")
}

pub impl Eq for Zzaz with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzaz with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzaz with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzaz with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzaz with Eq::{equal, not_equal}

pub extend Zzaz with Hash::{hash_combine, hash}

pub extend Zzaz with Show::{output, to_string}

pub impl @debug.Debug for Zzaz with to_repr(self) {
  @debug.Repr::opaque_("Zzaz", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzaz with @debug.Debug::{to_repr}

pub(open) trait IsZzaz {
  as_zzaz(Self) -> Zzaz
}

pub impl IsZzaz for Zzaz with as_zzaz(self) {
  self
}

pub extend Zzaz with IsZzaz::{as_zzaz}

pub impl @JavaLang.IsObject for Zzaz with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zzaz with @JavaLang.IsObject::{as_object}

pub impl @JavaLang.IsRunnable for Zzaz with as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

pub extend Zzaz with @JavaLang.IsRunnable::{as_runnable}

let m_zzaz_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/android/billingclient/api/zzaz", b"run", b"()V", false)
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzaz#run()>
pub fn Zzaz::run(self : Zzaz) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzaz_run.invoke_void(self.obj, args)
}

pub fn[T : @JniRuntime.JavaObject] Zzaz::cast(obj : T) -> Zzaz? {
  @JniRuntime.cast(obj.as_jobject())
}

