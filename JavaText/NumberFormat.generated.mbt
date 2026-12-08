///|
/// java: java.text.NumberFormat
/// shell: name only
pub struct NumberFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberFormat with fn from_jobject(obj) {
  NumberFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberFormat with fn static_class_name() {
  Some(b"java/text/NumberFormat")
}

///|
pub impl Eq for NumberFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NumberFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberFormat with Eq::{equal, not_equal}

///|
pub extend NumberFormat with Hash::{hash_combine, hash}

///|
pub extend NumberFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for NumberFormat with fn to_repr(self) {
  @debug.Repr::opaque_("NumberFormat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NumberFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberFormat {
  fn as_number_format(Self) -> NumberFormat
}

///|
pub impl IsNumberFormat for NumberFormat with fn as_number_format(self) {
  self
}

///|
pub extend NumberFormat with IsNumberFormat::{as_number_format}

///|
pub impl IsFormat for NumberFormat with fn as_format(self) {
  Format::from_jobject(self.0)
}

///|
pub extend NumberFormat with IsFormat::{as_format}
