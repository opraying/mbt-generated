///|
/// java: java.util.regex.Pattern
/// shell: name only
pub struct Pattern(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Pattern with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Pattern with fn from_jobject(obj) {
  Pattern(obj)
}

///|
pub impl @JniRuntime.JavaObject for Pattern with fn static_class_name() {
  Some(b"java/util/regex/Pattern")
}

///|
pub impl Eq for Pattern with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Pattern with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Pattern with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Pattern with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Pattern with Eq::{equal, not_equal}

///|
pub extend Pattern with Hash::{hash_combine, hash}

///|
pub extend Pattern with Show::{output, to_string}

///|
pub impl @debug.Debug for Pattern with fn to_repr(self) {
  @debug.Repr::opaque_("Pattern", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Pattern with @debug.Debug::{to_repr}

///|
pub(open) trait IsPattern {
  fn as_pattern(Self) -> Pattern
}

///|
pub impl IsPattern for Pattern with fn as_pattern(self) {
  self
}

///|
pub extend Pattern with IsPattern::{as_pattern}
