///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzac>
/// java: com.android.billingclient.api.zzac
pub struct Zzac {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzac with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzac with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzac with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzac")
}

///|
pub impl Eq for Zzac with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzac with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzac with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzac with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzac with Eq::{equal, not_equal}

///|
pub extend Zzac with Hash::{hash_combine, hash}

///|
pub extend Zzac with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzac with fn to_repr(self) {
  @debug.Repr::opaque_("Zzac", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzac with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzac {
  fn as_zzac(Self) -> Zzac
}

///|
pub impl IsZzac for Zzac with fn as_zzac(self) {
  self
}

///|
pub extend Zzac with IsZzac::{as_zzac}

///|
pub impl @JavaLang.IsObject for Zzac with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzac with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for Zzac with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

///|
pub extend Zzac with @JavaLang.IsRunnable::{as_runnable}

///|
let m_zzac_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzac", b"run", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzac#run()>
pub fn Zzac::run(self : Zzac) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzac_run.invoke_void(self.obj, args)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzac::cast(obj : T) -> Zzac? {
  @JniRuntime.cast(obj.as_jobject())
}
