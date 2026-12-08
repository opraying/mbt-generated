///|
/// java: java.text.DecimalFormat
/// shell: name only
pub struct DecimalFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DecimalFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DecimalFormat with fn from_jobject(obj) {
  DecimalFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for DecimalFormat with fn static_class_name() {
  Some(b"java/text/DecimalFormat")
}

///|
pub impl Eq for DecimalFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DecimalFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DecimalFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DecimalFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DecimalFormat with Eq::{equal, not_equal}

///|
pub extend DecimalFormat with Hash::{hash_combine, hash}

///|
pub extend DecimalFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for DecimalFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DecimalFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DecimalFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsDecimalFormat {
  fn as_decimal_format(Self) -> DecimalFormat
}

///|
pub impl IsDecimalFormat for DecimalFormat with fn as_decimal_format(self) {
  self
}

///|
pub extend DecimalFormat with IsDecimalFormat::{as_decimal_format}

///|
pub impl IsFormat for DecimalFormat with fn as_format(self) {
  Format::from_jobject(self.0)
}

///|
pub extend DecimalFormat with IsFormat::{as_format}

///|
pub impl IsNumberFormat for DecimalFormat with fn as_number_format(self) {
  NumberFormat::from_jobject(self.0)
}

///|
pub extend DecimalFormat with IsNumberFormat::{as_number_format}
