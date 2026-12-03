/// java: androidx.wear.watchface.style.data.DoubleRangeOptionWireFormat
/// shell: name only
pub struct DoubleRangeOptionWireFormat(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DoubleRangeOptionWireFormat with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DoubleRangeOptionWireFormat with from_jobject(obj) {
  DoubleRangeOptionWireFormat(obj)
}

pub impl @JniRuntime.JavaObject for DoubleRangeOptionWireFormat with static_class_name() {
  Some(b"androidx/wear/watchface/style/data/DoubleRangeOptionWireFormat")
}

pub impl Eq for DoubleRangeOptionWireFormat with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DoubleRangeOptionWireFormat with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DoubleRangeOptionWireFormat with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DoubleRangeOptionWireFormat with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DoubleRangeOptionWireFormat with Eq::{equal, not_equal}

pub extend DoubleRangeOptionWireFormat with Hash::{hash_combine, hash}

pub extend DoubleRangeOptionWireFormat with Show::{output, to_string}

pub impl @debug.Debug for DoubleRangeOptionWireFormat with to_repr(self) {
  @debug.Repr::opaque_("DoubleRangeOptionWireFormat", @debug.Repr::literal(self.0.to_string()))
}

pub extend DoubleRangeOptionWireFormat with @debug.Debug::{to_repr}

pub(open) trait IsDoubleRangeOptionWireFormat {
  as_double_range_option_wire_format(Self) -> DoubleRangeOptionWireFormat
}

pub impl IsDoubleRangeOptionWireFormat for DoubleRangeOptionWireFormat with as_double_range_option_wire_format(self) {
  self
}

pub extend DoubleRangeOptionWireFormat with IsDoubleRangeOptionWireFormat::{as_double_range_option_wire_format}

pub impl IsOptionWireFormat for DoubleRangeOptionWireFormat with as_option_wire_format(self) {
  OptionWireFormat::from_jobject(self.0)
}

pub extend DoubleRangeOptionWireFormat with IsOptionWireFormat::{as_option_wire_format}

