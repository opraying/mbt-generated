///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzy>
/// java: com.android.billingclient.api.zzy
pub struct Zzy {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzy with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzy with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzy with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzy")
}

///|
pub impl Eq for Zzy with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzy with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzy with Eq::{equal, not_equal}

///|
pub extend Zzy with Hash::{hash_combine, hash}

///|
pub extend Zzy with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzy with fn to_repr(self) {
  @debug.Repr::opaque_("Zzy", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzy with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzy {
  fn as_zzy(Self) -> Zzy
}

///|
pub impl IsZzy for Zzy with fn as_zzy(self) {
  self
}

///|
pub extend Zzy with IsZzy::{as_zzy}

///|
pub impl @JavaLang.IsObject for Zzy with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzy with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for Zzy with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.obj)
}

///|
pub extend Zzy with @JavaLang.IsRunnable::{as_runnable}

///|
let m_zzy_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzy", b"run", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzy#run()>
pub fn Zzy::run(self : Zzy) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzy_run.invoke_void(self.obj, args)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzy::cast(obj : T) -> Zzy? {
  @JniRuntime.cast(obj.as_jobject())
}
