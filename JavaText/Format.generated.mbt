///|
/// java: java.text.Format
/// shell: name only
pub struct Format(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Format with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Format with fn from_jobject(obj) {
  Format(obj)
}

///|
pub impl @JniRuntime.JavaObject for Format with fn static_class_name() {
  Some(b"java/text/Format")
}

///|
pub impl Eq for Format with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Format with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Format with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Format with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Format with Eq::{equal, not_equal}

///|
pub extend Format with Hash::{hash_combine, hash}

///|
pub extend Format with Show::{output, to_string}

///|
pub impl @debug.Debug for Format with fn to_repr(self) {
  @debug.Repr::opaque_("Format", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Format with @debug.Debug::{to_repr}

///|
pub(open) trait IsFormat {
  fn as_format(Self) -> Format
}

///|
pub impl IsFormat for Format with fn as_format(self) {
  self
}

///|
pub extend Format with IsFormat::{as_format}
