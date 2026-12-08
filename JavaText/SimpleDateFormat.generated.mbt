///|
/// java: java.text.SimpleDateFormat
/// shell: name only
pub struct SimpleDateFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SimpleDateFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SimpleDateFormat with fn from_jobject(obj) {
  SimpleDateFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for SimpleDateFormat with fn static_class_name() {
  Some(b"java/text/SimpleDateFormat")
}

///|
pub impl Eq for SimpleDateFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SimpleDateFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SimpleDateFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimpleDateFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimpleDateFormat with Eq::{equal, not_equal}

///|
pub extend SimpleDateFormat with Hash::{hash_combine, hash}

///|
pub extend SimpleDateFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for SimpleDateFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SimpleDateFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimpleDateFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsSimpleDateFormat {
  fn as_simple_date_format(Self) -> SimpleDateFormat
}

///|
pub impl IsSimpleDateFormat for SimpleDateFormat with fn as_simple_date_format(
  self,
) {
  self
}

///|
pub extend SimpleDateFormat with IsSimpleDateFormat::{as_simple_date_format}

///|
pub impl IsDateFormat for SimpleDateFormat with fn as_date_format(self) {
  DateFormat::from_jobject(self.0)
}

///|
pub extend SimpleDateFormat with IsDateFormat::{as_date_format}

///|
pub impl IsFormat for SimpleDateFormat with fn as_format(self) {
  Format::from_jobject(self.0)
}

///|
pub extend SimpleDateFormat with IsFormat::{as_format}
