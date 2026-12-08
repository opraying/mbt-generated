///|
/// java: androidx.wear.watchface.style.data.OptionWireFormat
/// shell: name only
pub struct OptionWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OptionWireFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OptionWireFormat with fn from_jobject(obj) {
  OptionWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for OptionWireFormat with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/data/OptionWireFormat")
}

///|
pub impl Eq for OptionWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OptionWireFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OptionWireFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OptionWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OptionWireFormat with Eq::{equal, not_equal}

///|
pub extend OptionWireFormat with Hash::{hash_combine, hash}

///|
pub extend OptionWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for OptionWireFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OptionWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OptionWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsOptionWireFormat {
  fn as_option_wire_format(Self) -> OptionWireFormat
}

///|
pub impl IsOptionWireFormat for OptionWireFormat with fn as_option_wire_format(
  self,
) {
  self
}

///|
pub extend OptionWireFormat with IsOptionWireFormat::{as_option_wire_format}
