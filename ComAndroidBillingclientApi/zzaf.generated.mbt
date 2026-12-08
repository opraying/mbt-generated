///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzaf>
/// java: com.android.billingclient.api.zzaf
pub struct Zzaf {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzaf with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzaf with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzaf with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzaf")
}

///|
pub impl Eq for Zzaf with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzaf with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzaf with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzaf with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzaf with Eq::{equal, not_equal}

///|
pub extend Zzaf with Hash::{hash_combine, hash}

///|
pub extend Zzaf with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzaf with fn to_repr(self) {
  @debug.Repr::opaque_("Zzaf", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzaf with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzaf {
  fn as_zzaf(Self) -> Zzaf
}

///|
pub impl IsZzaf for Zzaf with fn as_zzaf(self) {
  self
}

///|
pub extend Zzaf with IsZzaf::{as_zzaf}

///|
pub impl @JavaLang.IsObject for Zzaf with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzaf with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for Zzaf with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

///|
pub extend Zzaf with @JavaLang.IsRunnable::{as_runnable}

///|
let m_zzaf_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzaf", b"run", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzaf#run()>
pub fn Zzaf::run(self : Zzaf) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzaf_run.invoke_void(self.obj, args)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzaf::cast(obj : T) -> Zzaf? {
  @JniRuntime.cast(obj.as_jobject())
}
