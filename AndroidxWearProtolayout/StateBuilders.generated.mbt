///|
/// Builders for state of a layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/StateBuilders>
/// java: androidx.wear.protolayout.StateBuilders
pub struct StateBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StateBuilders with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StateBuilders with fn from_jobject(obj) {
  StateBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for StateBuilders with fn static_class_name() {
  Some(b"androidx/wear/protolayout/StateBuilders")
}

///|
pub impl Eq for StateBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StateBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StateBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StateBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StateBuilders with Eq::{equal, not_equal}

///|
pub extend StateBuilders with Hash::{hash_combine, hash}

///|
pub extend StateBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for StateBuilders with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StateBuilders",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StateBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsStateBuilders {
  fn as_state_builders(Self) -> StateBuilders
}

///|
pub impl IsStateBuilders for StateBuilders with fn as_state_builders(self) {
  self
}

///|
pub extend StateBuilders with IsStateBuilders::{as_state_builders}

///|
pub impl @JavaLang.IsObject for StateBuilders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StateBuilders with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] StateBuilders::cast(
  obj : T,
) -> StateBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
