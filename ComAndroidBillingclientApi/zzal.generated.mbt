///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzal>
/// java: com.android.billingclient.api.zzal
pub struct Zzal {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzal with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzal with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzal with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzal")
}

///|
pub impl Eq for Zzal with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzal with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzal with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzal with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzal with Eq::{equal, not_equal}

///|
pub extend Zzal with Hash::{hash_combine, hash}

///|
pub extend Zzal with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzal with fn to_repr(self) {
  @debug.Repr::opaque_("Zzal", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzal with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzal {
  fn as_zzal(Self) -> Zzal
}

///|
pub impl IsZzal for Zzal with fn as_zzal(self) {
  self
}

///|
pub extend Zzal with IsZzal::{as_zzal}

///|
pub impl @JavaLang.IsObject for Zzal with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzal with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for Zzal with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

///|
pub extend Zzal with @JavaLang.IsRunnable::{as_runnable}

///|
let m_zzal_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzal", b"run", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzal#run()>
pub fn Zzal::run(self : Zzal) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzal_run.invoke_void(self.obj, args)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzal::cast(obj : T) -> Zzal? {
  @JniRuntime.cast(obj.as_jobject())
}
