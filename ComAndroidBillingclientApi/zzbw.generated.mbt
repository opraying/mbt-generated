/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbw>
/// java: com.android.billingclient.api.zzbw
pub struct Zzbw {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzbw with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzbw with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzbw with static_class_name() {
  Some(b"com/android/billingclient/api/zzbw")
}

pub impl Eq for Zzbw with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzbw with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzbw with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzbw with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzbw with Eq::{equal, not_equal}

pub extend Zzbw with Hash::{hash_combine, hash}

pub extend Zzbw with Show::{output, to_string}

pub impl @debug.Debug for Zzbw with to_repr(self) {
  @debug.Repr::opaque_("Zzbw", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzbw with @debug.Debug::{to_repr}

pub(open) trait IsZzbw {
  as_zzbw(Self) -> Zzbw
}

pub impl IsZzbw for Zzbw with as_zzbw(self) {
  self
}

pub extend Zzbw with IsZzbw::{as_zzbw}

pub impl @JavaLang.IsObject for Zzbw with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zzbw with @JavaLang.IsObject::{as_object}

pub impl @JavaLang.IsRunnable for Zzbw with as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

pub extend Zzbw with @JavaLang.IsRunnable::{as_runnable}

let m_zzbw_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/android/billingclient/api/zzbw", b"run", b"()V", false)
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbw#run()>
pub fn Zzbw::run(self : Zzbw) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzbw_run.invoke_void(self.obj, args)
}

pub fn[T : @JniRuntime.JavaObject] Zzbw::cast(obj : T) -> Zzbw? {
  @JniRuntime.cast(obj.as_jobject())
}

