///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbr>
/// java: com.android.billingclient.api.zzbr
pub struct Zzbr {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzbr with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzbr with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzbr with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzbr")
}

///|
pub impl Eq for Zzbr with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzbr with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzbr with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzbr with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzbr with Eq::{equal, not_equal}

///|
pub extend Zzbr with Hash::{hash_combine, hash}

///|
pub extend Zzbr with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzbr with fn to_repr(self) {
  @debug.Repr::opaque_("Zzbr", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzbr with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzbr {
  fn as_zzbr(Self) -> Zzbr
}

///|
pub impl IsZzbr for Zzbr with fn as_zzbr(self) {
  self
}

///|
pub extend Zzbr with IsZzbr::{as_zzbr}

///|
pub impl @JavaLang.IsObject for Zzbr with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzbr with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for Zzbr with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

///|
pub extend Zzbr with @JavaLang.IsRunnable::{as_runnable}

///|
let m_zzbr_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzbr", b"run", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbr#run()>
pub fn Zzbr::run(self : Zzbr) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzbr_run.invoke_void(self.obj, args)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzbr::cast(obj : T) -> Zzbr? {
  @JniRuntime.cast(obj.as_jobject())
}
