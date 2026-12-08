///|
/// java: androidx.wear.watchface.style.data.BooleanOptionWireFormat
/// shell: name only
pub struct BooleanOptionWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BooleanOptionWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BooleanOptionWireFormat with fn from_jobject(
  obj,
) {
  BooleanOptionWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for BooleanOptionWireFormat with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/data/BooleanOptionWireFormat")
}

///|
pub impl Eq for BooleanOptionWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BooleanOptionWireFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BooleanOptionWireFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BooleanOptionWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BooleanOptionWireFormat with Eq::{equal, not_equal}

///|
pub extend BooleanOptionWireFormat with Hash::{hash_combine, hash}

///|
pub extend BooleanOptionWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for BooleanOptionWireFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BooleanOptionWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BooleanOptionWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsBooleanOptionWireFormat {
  fn as_boolean_option_wire_format(Self) -> BooleanOptionWireFormat
}

///|
pub impl IsBooleanOptionWireFormat for BooleanOptionWireFormat with fn as_boolean_option_wire_format(
  self,
) {
  self
}

///|
pub extend BooleanOptionWireFormat with IsBooleanOptionWireFormat::{
  as_boolean_option_wire_format,
}

///|
pub impl IsOptionWireFormat for BooleanOptionWireFormat with fn as_option_wire_format(
  self,
) {
  OptionWireFormat::from_jobject(self.0)
}

///|
pub extend BooleanOptionWireFormat with IsOptionWireFormat::{
  as_option_wire_format,
}
