///|
/// The lifecycle state of an `Operation`.
/// Docs: <https://developer.android.com/reference/androidx/work/Operation.State>
/// java: androidx.work.Operation$State
pub struct Operation_State(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Operation_State with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Operation_State with fn from_jobject(obj) {
  Operation_State(obj)
}

///|
pub impl @JniRuntime.JavaObject for Operation_State with fn static_class_name() {
  Some(b"androidx/work/Operation$State")
}

///|
pub impl Eq for Operation_State with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Operation_State with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Operation_State with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Operation_State with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Operation_State with Eq::{equal, not_equal}

///|
pub extend Operation_State with Hash::{hash_combine, hash}

///|
pub extend Operation_State with Show::{output, to_string}

///|
pub impl @debug.Debug for Operation_State with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Operation_State",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Operation_State with @debug.Debug::{to_repr}

///|
pub(open) trait IsOperation_State {
  fn as_operation_state(Self) -> Operation_State
}

///|
pub impl IsOperation_State for Operation_State with fn as_operation_state(self) {
  self
}

///|
pub extend Operation_State with IsOperation_State::{as_operation_state}

///|
pub impl @JavaLang.IsObject for Operation_State with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Operation_State with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Operation_State::cast(
  obj : T,
) -> Operation_State? {
  @JniRuntime.cast(obj.as_jobject())
}
