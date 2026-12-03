/// java: androidx.wear.watchface.style.data.CustomValueOptionWireFormat
/// shell: name only
pub struct CustomValueOptionWireFormat(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for CustomValueOptionWireFormat with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for CustomValueOptionWireFormat with from_jobject(obj) {
  CustomValueOptionWireFormat(obj)
}

pub impl @JniRuntime.JavaObject for CustomValueOptionWireFormat with static_class_name() {
  Some(b"androidx/wear/watchface/style/data/CustomValueOptionWireFormat")
}

pub impl Eq for CustomValueOptionWireFormat with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for CustomValueOptionWireFormat with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for CustomValueOptionWireFormat with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend CustomValueOptionWireFormat with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend CustomValueOptionWireFormat with Eq::{equal, not_equal}

pub extend CustomValueOptionWireFormat with Hash::{hash_combine, hash}

pub extend CustomValueOptionWireFormat with Show::{output, to_string}

pub impl @debug.Debug for CustomValueOptionWireFormat with to_repr(self) {
  @debug.Repr::opaque_("CustomValueOptionWireFormat", @debug.Repr::literal(self.0.to_string()))
}

pub extend CustomValueOptionWireFormat with @debug.Debug::{to_repr}

pub(open) trait IsCustomValueOptionWireFormat {
  as_custom_value_option_wire_format(Self) -> CustomValueOptionWireFormat
}

pub impl IsCustomValueOptionWireFormat for CustomValueOptionWireFormat with as_custom_value_option_wire_format(self) {
  self
}

pub extend CustomValueOptionWireFormat with IsCustomValueOptionWireFormat::{as_custom_value_option_wire_format}

pub impl IsOptionWireFormat for CustomValueOptionWireFormat with as_option_wire_format(self) {
  OptionWireFormat::from_jobject(self.0)
}

pub extend CustomValueOptionWireFormat with IsOptionWireFormat::{as_option_wire_format}

