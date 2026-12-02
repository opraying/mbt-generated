/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzan>
/// java: com.android.billingclient.api.zzan
pub struct Zzan {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzan with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzan with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzan with static_class_name() {
  Some(b"com/android/billingclient/api/zzan")
}

pub impl Eq for Zzan with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzan with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzan with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzan with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzan with Eq::{equal, not_equal}

pub extend Zzan with Hash::{hash_combine, hash}

pub extend Zzan with Show::{output, to_string}

pub impl @debug.Debug for Zzan with to_repr(self) {
  @debug.Repr::opaque_("Zzan", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzan with @debug.Debug::{to_repr}

pub(open) trait IsZzan {
  as_zzan(Self) -> Zzan
}

pub impl IsZzan for Zzan with as_zzan(self) {
  self
}

pub extend Zzan with IsZzan::{as_zzan}

pub impl @JavaLang.IsObject for Zzan with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zzan with @JavaLang.IsObject::{as_object}

pub impl @JavaLang.IsRunnable for Zzan with as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

pub extend Zzan with @JavaLang.IsRunnable::{as_runnable}

let m_zzan_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/android/billingclient/api/zzan", b"run", b"()V", false)
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzan#run()>
pub fn Zzan::run(self : Zzan) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzan_run.invoke_void(self.obj, args)
}

pub fn[T : @JniRuntime.JavaObject] Zzan::cast(obj : T) -> Zzan? {
  @JniRuntime.cast(obj.as_jobject())
}

