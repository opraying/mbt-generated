///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzu>
/// java: com.android.billingclient.api.zzu
pub struct Zzu {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzu with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzu with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzu with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzu")
}

///|
pub impl Eq for Zzu with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzu with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzu with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzu with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzu with Eq::{equal, not_equal}

///|
pub extend Zzu with Hash::{hash_combine, hash}

///|
pub extend Zzu with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzu with fn to_repr(self) {
  @debug.Repr::opaque_("Zzu", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzu with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzu {
  fn as_zzu(Self) -> Zzu
}

///|
pub impl IsZzu for Zzu with fn as_zzu(self) {
  self
}

///|
pub extend Zzu with IsZzu::{as_zzu}

///|
pub impl @JavaLang.IsObject for Zzu with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzu with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for Zzu with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

///|
pub extend Zzu with @JavaLang.IsRunnable::{as_runnable}

///|
let m_zzu_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzu", b"run", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzu#run()>
pub fn Zzu::run(self : Zzu) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzu_run.invoke_void(self.obj, args)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzu::cast(obj : T) -> Zzu? {
  @JniRuntime.cast(obj.as_jobject())
}
