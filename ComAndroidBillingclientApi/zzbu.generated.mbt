///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbu>
/// java: com.android.billingclient.api.zzbu
pub struct Zzbu {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzbu with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzbu with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzbu with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzbu")
}

///|
pub impl Eq for Zzbu with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzbu with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzbu with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzbu with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzbu with Eq::{equal, not_equal}

///|
pub extend Zzbu with Hash::{hash_combine, hash}

///|
pub extend Zzbu with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzbu with fn to_repr(self) {
  @debug.Repr::opaque_("Zzbu", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzbu with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzbu {
  fn as_zzbu(Self) -> Zzbu
}

///|
pub impl IsZzbu for Zzbu with fn as_zzbu(self) {
  self
}

///|
pub extend Zzbu with IsZzbu::{as_zzbu}

///|
pub impl @JavaLang.IsObject for Zzbu with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzbu with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for Zzbu with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

///|
pub extend Zzbu with @JavaLang.IsRunnable::{as_runnable}

///|
let m_zzbu_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzbu", b"run", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbu#run()>
pub fn Zzbu::run(self : Zzbu) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzbu_run.invoke_void(self.obj, args)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzbu::cast(obj : T) -> Zzbu? {
  @JniRuntime.cast(obj.as_jobject())
}
