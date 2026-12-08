///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzah>
/// java: com.android.billingclient.api.zzah
pub struct Zzah {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzah with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzah with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzah with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzah")
}

///|
pub impl Eq for Zzah with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzah with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzah with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzah with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzah with Eq::{equal, not_equal}

///|
pub extend Zzah with Hash::{hash_combine, hash}

///|
pub extend Zzah with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzah with fn to_repr(self) {
  @debug.Repr::opaque_("Zzah", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzah with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzah {
  fn as_zzah(Self) -> Zzah
}

///|
pub impl IsZzah for Zzah with fn as_zzah(self) {
  self
}

///|
pub extend Zzah with IsZzah::{as_zzah}

///|
pub impl @JavaLang.IsObject for Zzah with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzah with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for Zzah with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

///|
pub extend Zzah with @JavaLang.IsRunnable::{as_runnable}

///|
let m_zzah_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzah", b"run", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzah#run()>
pub fn Zzah::run(self : Zzah) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzah_run.invoke_void(self.obj, args)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzah::cast(obj : T) -> Zzah? {
  @JniRuntime.cast(obj.as_jobject())
}
