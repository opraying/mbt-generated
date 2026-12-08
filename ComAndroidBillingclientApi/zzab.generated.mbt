///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzab>
/// java: com.android.billingclient.api.zzab
pub struct Zzab {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzab with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzab with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzab with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzab")
}

///|
pub impl Eq for Zzab with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzab with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzab with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzab with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzab with Eq::{equal, not_equal}

///|
pub extend Zzab with Hash::{hash_combine, hash}

///|
pub extend Zzab with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzab with fn to_repr(self) {
  @debug.Repr::opaque_("Zzab", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzab with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzab {
  fn as_zzab(Self) -> Zzab
}

///|
pub impl IsZzab for Zzab with fn as_zzab(self) {
  self
}

///|
pub extend Zzab with IsZzab::{as_zzab}

///|
pub impl @JavaLang.IsObject for Zzab with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzab with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for Zzab with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

///|
pub extend Zzab with @JavaLang.IsRunnable::{as_runnable}

///|
let m_zzab_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzab", b"run", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzab#run()>
pub fn Zzab::run(self : Zzab) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzab_run.invoke_void(self.obj, args)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzab::cast(obj : T) -> Zzab? {
  @JniRuntime.cast(obj.as_jobject())
}
