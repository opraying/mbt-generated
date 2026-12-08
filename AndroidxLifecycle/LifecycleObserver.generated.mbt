///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleObserver>
/// java: androidx.lifecycle.LifecycleObserver
pub struct LifecycleObserver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LifecycleObserver with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LifecycleObserver with fn from_jobject(obj) {
  LifecycleObserver(obj)
}

///|
pub impl @JniRuntime.JavaObject for LifecycleObserver with fn static_class_name() {
  Some(b"androidx/lifecycle/LifecycleObserver")
}

///|
pub impl Eq for LifecycleObserver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LifecycleObserver with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LifecycleObserver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LifecycleObserver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LifecycleObserver with Eq::{equal, not_equal}

///|
pub extend LifecycleObserver with Hash::{hash_combine, hash}

///|
pub extend LifecycleObserver with Show::{output, to_string}

///|
pub impl @debug.Debug for LifecycleObserver with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LifecycleObserver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LifecycleObserver with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycleObserver {
  fn as_lifecycle_observer(Self) -> LifecycleObserver
}

///|
pub impl IsLifecycleObserver for LifecycleObserver with fn as_lifecycle_observer(
  self,
) {
  self
}

///|
pub extend LifecycleObserver with IsLifecycleObserver::{as_lifecycle_observer}

///|
pub impl @JavaLang.IsObject for LifecycleObserver with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LifecycleObserver with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] LifecycleObserver::cast(
  obj : T,
) -> LifecycleObserver? {
  @JniRuntime.cast(obj.as_jobject())
}
