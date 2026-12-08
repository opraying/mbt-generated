///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzs>
/// java: com.android.billingclient.api.zzs
pub struct Zzs {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzs with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzs with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzs with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzs")
}

///|
pub impl Eq for Zzs with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzs with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzs with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzs with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzs with Eq::{equal, not_equal}

///|
pub extend Zzs with Hash::{hash_combine, hash}

///|
pub extend Zzs with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzs with fn to_repr(self) {
  @debug.Repr::opaque_("Zzs", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzs with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzs {
  fn as_zzs(Self) -> Zzs
}

///|
pub impl IsZzs for Zzs with fn as_zzs(self) {
  self
}

///|
pub extend Zzs with IsZzs::{as_zzs}

///|
pub impl @JavaLang.IsObject for Zzs with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzs with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for Zzs with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

///|
pub extend Zzs with @JavaLang.IsRunnable::{as_runnable}

///|
let m_zzs_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzs", b"run", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzs#run()>
pub fn Zzs::run(self : Zzs) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzs_run.invoke_void(self.obj, args)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzs::cast(obj : T) -> Zzs? {
  @JniRuntime.cast(obj.as_jobject())
}
