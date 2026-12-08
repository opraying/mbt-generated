///|
/// java: android.view.inspector.PropertyReader
/// shell: name only
pub struct PropertyReader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PropertyReader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PropertyReader with fn from_jobject(obj) {
  PropertyReader(obj)
}

///|
pub impl @JniRuntime.JavaObject for PropertyReader with fn static_class_name() {
  Some(b"android/view/inspector/PropertyReader")
}

///|
pub impl Eq for PropertyReader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PropertyReader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PropertyReader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PropertyReader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PropertyReader with Eq::{equal, not_equal}

///|
pub extend PropertyReader with Hash::{hash_combine, hash}

///|
pub extend PropertyReader with Show::{output, to_string}

///|
pub impl @debug.Debug for PropertyReader with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PropertyReader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PropertyReader with @debug.Debug::{to_repr}

///|
pub(open) trait IsPropertyReader {
  fn as_property_reader(Self) -> PropertyReader
}

///|
pub impl IsPropertyReader for PropertyReader with fn as_property_reader(self) {
  self
}

///|
pub extend PropertyReader with IsPropertyReader::{as_property_reader}
