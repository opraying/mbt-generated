///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzw>
/// java: com.android.billingclient.api.zzw
pub struct Zzw {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzw with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzw with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzw with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzw")
}

///|
pub impl Eq for Zzw with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzw with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzw with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzw with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzw with Eq::{equal, not_equal}

///|
pub extend Zzw with Hash::{hash_combine, hash}

///|
pub extend Zzw with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzw with fn to_repr(self) {
  @debug.Repr::opaque_("Zzw", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzw with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzw {
  fn as_zzw(Self) -> Zzw
}

///|
pub impl IsZzw for Zzw with fn as_zzw(self) {
  self
}

///|
pub extend Zzw with IsZzw::{as_zzw}

///|
pub impl @JavaLang.IsObject for Zzw with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzw with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for Zzw with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

///|
pub extend Zzw with @JavaLang.IsRunnable::{as_runnable}

///|
let m_zzw_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzw", b"run", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzw#run()>
pub fn Zzw::run(self : Zzw) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzw_run.invoke_void(self.obj, args)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzw::cast(obj : T) -> Zzw? {
  @JniRuntime.cast(obj.as_jobject())
}
