///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbp>
/// java: com.android.billingclient.api.zzbp
pub struct Zzbp {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzbp with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzbp with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzbp with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzbp")
}

///|
pub impl Eq for Zzbp with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzbp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzbp with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzbp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzbp with Eq::{equal, not_equal}

///|
pub extend Zzbp with Hash::{hash_combine, hash}

///|
pub extend Zzbp with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzbp with fn to_repr(self) {
  @debug.Repr::opaque_("Zzbp", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzbp with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzbp {
  fn as_zzbp(Self) -> Zzbp
}

///|
pub impl IsZzbp for Zzbp with fn as_zzbp(self) {
  self
}

///|
pub extend Zzbp with IsZzbp::{as_zzbp}

///|
pub impl @JavaLang.IsObject for Zzbp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzbp with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for Zzbp with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

///|
pub extend Zzbp with @JavaLang.IsRunnable::{as_runnable}

///|
let m_zzbp_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzbp", b"run", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbp#run()>
pub fn Zzbp::run(self : Zzbp) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzbp_run.invoke_void(self.obj, args)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzbp::cast(obj : T) -> Zzbp? {
  @JniRuntime.cast(obj.as_jobject())
}
