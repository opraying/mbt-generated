///|
/// `StrictMode` policy applied to all threads in the virtual machine's process.
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy>
/// java: android.os.StrictMode$VmPolicy
pub struct StrictMode_VmPolicy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StrictMode_VmPolicy with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StrictMode_VmPolicy with fn from_jobject(
  obj,
) {
  StrictMode_VmPolicy(obj)
}

///|
pub impl @JniRuntime.JavaObject for StrictMode_VmPolicy with fn static_class_name() {
  Some(b"android/os/StrictMode$VmPolicy")
}

///|
pub impl Eq for StrictMode_VmPolicy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StrictMode_VmPolicy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StrictMode_VmPolicy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StrictMode_VmPolicy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StrictMode_VmPolicy with Eq::{equal, not_equal}

///|
pub extend StrictMode_VmPolicy with Hash::{hash_combine, hash}

///|
pub extend StrictMode_VmPolicy with Show::{output, to_string}

///|
pub impl @debug.Debug for StrictMode_VmPolicy with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StrictMode_VmPolicy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StrictMode_VmPolicy with @debug.Debug::{to_repr}

///|
pub(open) trait IsStrictMode_VmPolicy {
  fn as_strict_mode_vm_policy(Self) -> StrictMode_VmPolicy
}

///|
pub impl IsStrictMode_VmPolicy for StrictMode_VmPolicy with fn as_strict_mode_vm_policy(
  self,
) {
  self
}

///|
pub extend StrictMode_VmPolicy with IsStrictMode_VmPolicy::{
  as_strict_mode_vm_policy,
}

///|
pub impl @JavaLang.IsObject for StrictMode_VmPolicy with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StrictMode_VmPolicy with @JavaLang.IsObject::{as_object}

///|
let f_strict_mode_vm_policy__lax : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/StrictMode$VmPolicy", b"LAX", b"Landroid/os/StrictMode$VmPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy#LAX>
pub fn StrictMode_VmPolicy::get_lax() -> StrictMode_VmPolicy? {
  match f_strict_mode_vm_policy__lax.get_static_obj() {
    None => None
    Some(obj) => Some(StrictMode_VmPolicy::from_jobject(obj))
  }
}

///|
let m_strict_mode_vm_policy__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StrictMode$VmPolicy", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/StrictMode.VmPolicy#toString()>
pub fn StrictMode_VmPolicy::to_string_(self : StrictMode_VmPolicy) -> String? {
  let value = m_strict_mode_vm_policy__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] StrictMode_VmPolicy::cast(
  obj : T,
) -> StrictMode_VmPolicy? {
  @JniRuntime.cast(obj.as_jobject())
}
