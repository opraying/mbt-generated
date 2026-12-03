/// java: androidx.wear.watchface.style.data.ComplicationsOptionWireFormat
/// shell: name only
pub struct ComplicationsOptionWireFormat(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ComplicationsOptionWireFormat with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ComplicationsOptionWireFormat with from_jobject(obj) {
  ComplicationsOptionWireFormat(obj)
}

pub impl @JniRuntime.JavaObject for ComplicationsOptionWireFormat with static_class_name() {
  Some(b"androidx/wear/watchface/style/data/ComplicationsOptionWireFormat")
}

pub impl Eq for ComplicationsOptionWireFormat with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ComplicationsOptionWireFormat with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ComplicationsOptionWireFormat with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ComplicationsOptionWireFormat with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ComplicationsOptionWireFormat with Eq::{equal, not_equal}

pub extend ComplicationsOptionWireFormat with Hash::{hash_combine, hash}

pub extend ComplicationsOptionWireFormat with Show::{output, to_string}

pub impl @debug.Debug for ComplicationsOptionWireFormat with to_repr(self) {
  @debug.Repr::opaque_("ComplicationsOptionWireFormat", @debug.Repr::literal(self.0.to_string()))
}

pub extend ComplicationsOptionWireFormat with @debug.Debug::{to_repr}

pub(open) trait IsComplicationsOptionWireFormat {
  as_complications_option_wire_format(Self) -> ComplicationsOptionWireFormat
}

pub impl IsComplicationsOptionWireFormat for ComplicationsOptionWireFormat with as_complications_option_wire_format(self) {
  self
}

pub extend ComplicationsOptionWireFormat with IsComplicationsOptionWireFormat::{as_complications_option_wire_format}

pub impl IsOptionWireFormat for ComplicationsOptionWireFormat with as_option_wire_format(self) {
  OptionWireFormat::from_jobject(self.0)
}

pub extend ComplicationsOptionWireFormat with IsOptionWireFormat::{as_option_wire_format}

