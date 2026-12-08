///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzaq>
/// java: com.android.billingclient.api.zzaq
pub struct Zzaq {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzaq with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzaq with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzaq with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzaq")
}

///|
pub impl Eq for Zzaq with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzaq with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzaq with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzaq with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzaq with Eq::{equal, not_equal}

///|
pub extend Zzaq with Hash::{hash_combine, hash}

///|
pub extend Zzaq with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzaq with fn to_repr(self) {
  @debug.Repr::opaque_("Zzaq", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzaq with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzaq {
  fn as_zzaq(Self) -> Zzaq
}

///|
pub impl IsZzaq for Zzaq with fn as_zzaq(self) {
  self
}

///|
pub extend Zzaq with IsZzaq::{as_zzaq}

///|
pub impl @JavaLang.IsObject for Zzaq with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzaq with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for Zzaq with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

///|
pub extend Zzaq with @JavaLang.IsRunnable::{as_runnable}

///|
let m_zzaq_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzaq", b"run", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzaq#run()>
pub fn Zzaq::run(self : Zzaq) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzaq_run.invoke_void(self.obj, args)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzaq::cast(obj : T) -> Zzaq? {
  @JniRuntime.cast(obj.as_jobject())
}
