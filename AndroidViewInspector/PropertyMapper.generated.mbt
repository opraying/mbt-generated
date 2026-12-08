///|
/// java: android.view.inspector.PropertyMapper
/// shell: name only
pub struct PropertyMapper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PropertyMapper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PropertyMapper with fn from_jobject(obj) {
  PropertyMapper(obj)
}

///|
pub impl @JniRuntime.JavaObject for PropertyMapper with fn static_class_name() {
  Some(b"android/view/inspector/PropertyMapper")
}

///|
pub impl Eq for PropertyMapper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PropertyMapper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PropertyMapper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PropertyMapper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PropertyMapper with Eq::{equal, not_equal}

///|
pub extend PropertyMapper with Hash::{hash_combine, hash}

///|
pub extend PropertyMapper with Show::{output, to_string}

///|
pub impl @debug.Debug for PropertyMapper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PropertyMapper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PropertyMapper with @debug.Debug::{to_repr}

///|
pub(open) trait IsPropertyMapper {
  fn as_property_mapper(Self) -> PropertyMapper
}

///|
pub impl IsPropertyMapper for PropertyMapper with fn as_property_mapper(self) {
  self
}

///|
pub extend PropertyMapper with IsPropertyMapper::{as_property_mapper}
