///|
/// java: androidx.wear.protolayout.expression.pipeline.DataStore
/// shell: name only
pub struct DataStore(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DataStore with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DataStore with fn from_jobject(obj) {
  DataStore(obj)
}

///|
pub impl @JniRuntime.JavaObject for DataStore with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/pipeline/DataStore")
}

///|
pub impl Eq for DataStore with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DataStore with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DataStore with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DataStore with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DataStore with Eq::{equal, not_equal}

///|
pub extend DataStore with Hash::{hash_combine, hash}

///|
pub extend DataStore with Show::{output, to_string}

///|
pub impl @debug.Debug for DataStore with fn to_repr(self) {
  @debug.Repr::opaque_("DataStore", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DataStore with @debug.Debug::{to_repr}

///|
pub(open) trait IsDataStore {
  fn as_data_store(Self) -> DataStore
}

///|
pub impl IsDataStore for DataStore with fn as_data_store(self) {
  self
}

///|
pub extend DataStore with IsDataStore::{as_data_store}
