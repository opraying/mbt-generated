///|
/// java: androidx.wear.watchface.style.data.LongRangeOptionWireFormat
/// shell: name only
pub struct LongRangeOptionWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LongRangeOptionWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LongRangeOptionWireFormat with fn from_jobject(
  obj,
) {
  LongRangeOptionWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for LongRangeOptionWireFormat with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/data/LongRangeOptionWireFormat")
}

///|
pub impl Eq for LongRangeOptionWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LongRangeOptionWireFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LongRangeOptionWireFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LongRangeOptionWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LongRangeOptionWireFormat with Eq::{equal, not_equal}

///|
pub extend LongRangeOptionWireFormat with Hash::{hash_combine, hash}

///|
pub extend LongRangeOptionWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for LongRangeOptionWireFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LongRangeOptionWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LongRangeOptionWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsLongRangeOptionWireFormat {
  fn as_long_range_option_wire_format(Self) -> LongRangeOptionWireFormat
}

///|
pub impl IsLongRangeOptionWireFormat for LongRangeOptionWireFormat with fn as_long_range_option_wire_format(
  self,
) {
  self
}

///|
pub extend LongRangeOptionWireFormat with IsLongRangeOptionWireFormat::{
  as_long_range_option_wire_format,
}

///|
pub impl IsOptionWireFormat for LongRangeOptionWireFormat with fn as_option_wire_format(
  self,
) {
  OptionWireFormat::from_jobject(self.0)
}

///|
pub extend LongRangeOptionWireFormat with IsOptionWireFormat::{
  as_option_wire_format,
}
