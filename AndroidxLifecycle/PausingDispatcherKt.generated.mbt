///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/PausingDispatcherKt>
/// java: androidx.lifecycle.PausingDispatcherKt
pub struct PausingDispatcherKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PausingDispatcherKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PausingDispatcherKt with fn from_jobject(
  obj,
) {
  PausingDispatcherKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for PausingDispatcherKt with fn static_class_name() {
  Some(b"androidx/lifecycle/PausingDispatcherKt")
}

///|
pub impl Eq for PausingDispatcherKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PausingDispatcherKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PausingDispatcherKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PausingDispatcherKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PausingDispatcherKt with Eq::{equal, not_equal}

///|
pub extend PausingDispatcherKt with Hash::{hash_combine, hash}

///|
pub extend PausingDispatcherKt with Show::{output, to_string}

///|
pub impl @debug.Debug for PausingDispatcherKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PausingDispatcherKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PausingDispatcherKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsPausingDispatcherKt {
  fn as_pausing_dispatcher_kt(Self) -> PausingDispatcherKt
}

///|
pub impl IsPausingDispatcherKt for PausingDispatcherKt with fn as_pausing_dispatcher_kt(
  self,
) {
  self
}

///|
pub extend PausingDispatcherKt with IsPausingDispatcherKt::{
  as_pausing_dispatcher_kt,
}

///|
pub impl @JavaLang.IsObject for PausingDispatcherKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PausingDispatcherKt with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] PausingDispatcherKt::cast(
  obj : T,
) -> PausingDispatcherKt? {
  @JniRuntime.cast(obj.as_jobject())
}
