///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzp>
/// java: com.android.billingclient.api.zzp
pub struct Zzp {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzp with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzp with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzp with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzp")
}

///|
pub impl Eq for Zzp with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzp with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzp with Eq::{equal, not_equal}

///|
pub extend Zzp with Hash::{hash_combine, hash}

///|
pub extend Zzp with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzp with fn to_repr(self) {
  @debug.Repr::opaque_("Zzp", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzp with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzp {
  fn as_zzp(Self) -> Zzp
}

///|
pub impl IsZzp for Zzp with fn as_zzp(self) {
  self
}

///|
pub extend Zzp with IsZzp::{as_zzp}

///|
pub impl @JavaLang.IsObject for Zzp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzp with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for Zzp with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

///|
pub extend Zzp with @JavaLang.IsRunnable::{as_runnable}

///|
let m_zzp_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzp", b"run", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzp#run()>
pub fn Zzp::run(self : Zzp) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzp_run.invoke_void(self.obj, args)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzp::cast(obj : T) -> Zzp? {
  @JniRuntime.cast(obj.as_jobject())
}
