///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry_androidKt>
/// java: androidx.lifecycle.LifecycleRegistry_androidKt
pub struct LifecycleRegistry_androidKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LifecycleRegistry_androidKt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LifecycleRegistry_androidKt with fn from_jobject(
  obj,
) {
  LifecycleRegistry_androidKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for LifecycleRegistry_androidKt with fn static_class_name() {
  Some(b"androidx/lifecycle/LifecycleRegistry_androidKt")
}

///|
pub impl Eq for LifecycleRegistry_androidKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LifecycleRegistry_androidKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LifecycleRegistry_androidKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LifecycleRegistry_androidKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LifecycleRegistry_androidKt with Eq::{equal, not_equal}

///|
pub extend LifecycleRegistry_androidKt with Hash::{hash_combine, hash}

///|
pub extend LifecycleRegistry_androidKt with Show::{output, to_string}

///|
pub impl @debug.Debug for LifecycleRegistry_androidKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LifecycleRegistry_androidKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LifecycleRegistry_androidKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycleRegistry_androidKt {
  fn as_lifecycle_registry_android_kt(Self) -> LifecycleRegistry_androidKt
}

///|
pub impl IsLifecycleRegistry_androidKt for LifecycleRegistry_androidKt with fn as_lifecycle_registry_android_kt(
  self,
) {
  self
}

///|
pub extend LifecycleRegistry_androidKt with IsLifecycleRegistry_androidKt::{
  as_lifecycle_registry_android_kt,
}

///|
pub impl @JavaLang.IsObject for LifecycleRegistry_androidKt with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LifecycleRegistry_androidKt with @JavaLang.IsObject::{as_object}

///|
let m_lifecycle_registry_android_kt__is_main_thread : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleRegistry_androidKt", b"isMainThread", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistry_androidKt#isMainThread()>
pub fn LifecycleRegistry_androidKt::is_main_thread() -> Bool {
  let value = m_lifecycle_registry_android_kt__is_main_thread.invoke_static_bool_0()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LifecycleRegistry_androidKt::cast(
  obj : T,
) -> LifecycleRegistry_androidKt? {
  @JniRuntime.cast(obj.as_jobject())
}
