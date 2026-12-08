///|
/// java: androidx.wear.watchface.style.data.CustomValueOption2WireFormat
/// shell: name only
pub struct CustomValueOption2WireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomValueOption2WireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomValueOption2WireFormat with fn from_jobject(
  obj,
) {
  CustomValueOption2WireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomValueOption2WireFormat with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/data/CustomValueOption2WireFormat")
}

///|
pub impl Eq for CustomValueOption2WireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomValueOption2WireFormat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomValueOption2WireFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomValueOption2WireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomValueOption2WireFormat with Eq::{equal, not_equal}

///|
pub extend CustomValueOption2WireFormat with Hash::{hash_combine, hash}

///|
pub extend CustomValueOption2WireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomValueOption2WireFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomValueOption2WireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomValueOption2WireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomValueOption2WireFormat {
  fn as_custom_value_option2wire_format(Self) -> CustomValueOption2WireFormat
}

///|
pub impl IsCustomValueOption2WireFormat for CustomValueOption2WireFormat with fn as_custom_value_option2wire_format(
  self,
) {
  self
}

///|
pub extend CustomValueOption2WireFormat with IsCustomValueOption2WireFormat::{
  as_custom_value_option2wire_format,
}

///|
pub impl IsOptionWireFormat for CustomValueOption2WireFormat with fn as_option_wire_format(
  self,
) {
  OptionWireFormat::from_jobject(self.0)
}

///|
pub extend CustomValueOption2WireFormat with IsOptionWireFormat::{
  as_option_wire_format,
}
