///|
/// java: androidx.wear.protolayout.expression.pipeline.StateStore
/// shell: name only
pub struct StateStore(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StateStore with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StateStore with fn from_jobject(obj) {
  StateStore(obj)
}

///|
pub impl @JniRuntime.JavaObject for StateStore with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/pipeline/StateStore")
}

///|
pub impl Eq for StateStore with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StateStore with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StateStore with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StateStore with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StateStore with Eq::{equal, not_equal}

///|
pub extend StateStore with Hash::{hash_combine, hash}

///|
pub extend StateStore with Show::{output, to_string}

///|
pub impl @debug.Debug for StateStore with fn to_repr(self) {
  @debug.Repr::opaque_("StateStore", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend StateStore with @debug.Debug::{to_repr}

///|
pub(open) trait IsStateStore {
  fn as_state_store(Self) -> StateStore
}

///|
pub impl IsStateStore for StateStore with fn as_state_store(self) {
  self
}

///|
pub extend StateStore with IsStateStore::{as_state_store}

///|
pub impl IsDataStore for StateStore with fn as_data_store(self) {
  DataStore::from_jobject(self.0)
}

///|
pub extend StateStore with IsDataStore::{as_data_store}
