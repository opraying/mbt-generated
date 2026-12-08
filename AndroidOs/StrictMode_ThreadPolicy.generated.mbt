///|
/// `StrictMode` policy applied to a certain thread.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy>
/// java: android.os.StrictMode$ThreadPolicy
pub struct StrictMode_ThreadPolicy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StrictMode_ThreadPolicy with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StrictMode_ThreadPolicy with fn from_jobject(
  obj,
) {
  StrictMode_ThreadPolicy(obj)
}

///|
pub impl @JniRuntime.JavaObject for StrictMode_ThreadPolicy with fn static_class_name() {
  Some(b"android/os/StrictMode$ThreadPolicy")
}

///|
pub impl Eq for StrictMode_ThreadPolicy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StrictMode_ThreadPolicy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StrictMode_ThreadPolicy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StrictMode_ThreadPolicy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StrictMode_ThreadPolicy with Eq::{equal, not_equal}

///|
pub extend StrictMode_ThreadPolicy with Hash::{hash_combine, hash}

///|
pub extend StrictMode_ThreadPolicy with Show::{output, to_string}

///|
pub impl @debug.Debug for StrictMode_ThreadPolicy with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StrictMode_ThreadPolicy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StrictMode_ThreadPolicy with @debug.Debug::{to_repr}

///|
pub(open) trait IsStrictMode_ThreadPolicy {
  fn as_strict_mode_thread_policy(Self) -> StrictMode_ThreadPolicy
}

///|
pub impl IsStrictMode_ThreadPolicy for StrictMode_ThreadPolicy with fn as_strict_mode_thread_policy(
  self,
) {
  self
}

///|
pub extend StrictMode_ThreadPolicy with IsStrictMode_ThreadPolicy::{
  as_strict_mode_thread_policy,
}

///|
pub impl @JavaLang.IsObject for StrictMode_ThreadPolicy with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StrictMode_ThreadPolicy with @JavaLang.IsObject::{as_object}

///|
let f_strict_mode_thread_policy__lax : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/StrictMode$ThreadPolicy", b"LAX", b"Landroid/os/StrictMode$ThreadPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy#LAX>
pub fn StrictMode_ThreadPolicy::get_lax() -> StrictMode_ThreadPolicy? {
  match f_strict_mode_thread_policy__lax.get_static_obj() {
    None => None
    Some(obj) => Some(StrictMode_ThreadPolicy::from_jobject(obj))
  }
}

///|
let m_strict_mode_thread_policy__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$ThreadPolicy", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.ThreadPolicy#toString()>
pub fn StrictMode_ThreadPolicy::to_string_(
  self : StrictMode_ThreadPolicy,
) -> String? {
  let value = m_strict_mode_thread_policy__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] StrictMode_ThreadPolicy::cast(
  obj : T,
) -> StrictMode_ThreadPolicy? {
  @JniRuntime.cast(obj.as_jobject())
}
