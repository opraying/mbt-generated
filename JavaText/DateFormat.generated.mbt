///|
/// java: java.text.DateFormat
/// shell: name only
pub struct DateFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DateFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DateFormat with fn from_jobject(obj) {
  DateFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for DateFormat with fn static_class_name() {
  Some(b"java/text/DateFormat")
}

///|
pub impl Eq for DateFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DateFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DateFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DateFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DateFormat with Eq::{equal, not_equal}

///|
pub extend DateFormat with Hash::{hash_combine, hash}

///|
pub extend DateFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for DateFormat with fn to_repr(self) {
  @debug.Repr::opaque_("DateFormat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DateFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsDateFormat {
  fn as_date_format(Self) -> DateFormat
}

///|
pub impl IsDateFormat for DateFormat with fn as_date_format(self) {
  self
}

///|
pub extend DateFormat with IsDateFormat::{as_date_format}

///|
pub impl IsFormat for DateFormat with fn as_format(self) {
  Format::from_jobject(self.0)
}

///|
pub extend DateFormat with IsFormat::{as_format}
