///|
/// java: androidx.wear.watchface.data.IdAndComplicationStateWireFormat
/// shell: name only
pub struct IdAndComplicationStateWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IdAndComplicationStateWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IdAndComplicationStateWireFormat with fn from_jobject(
  obj,
) {
  IdAndComplicationStateWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for IdAndComplicationStateWireFormat with fn static_class_name() {
  Some(b"androidx/wear/watchface/data/IdAndComplicationStateWireFormat")
}

///|
pub impl Eq for IdAndComplicationStateWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IdAndComplicationStateWireFormat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IdAndComplicationStateWireFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IdAndComplicationStateWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IdAndComplicationStateWireFormat with Eq::{equal, not_equal}

///|
pub extend IdAndComplicationStateWireFormat with Hash::{hash_combine, hash}

///|
pub extend IdAndComplicationStateWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for IdAndComplicationStateWireFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IdAndComplicationStateWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IdAndComplicationStateWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsIdAndComplicationStateWireFormat {
  fn as_id_and_complication_state_wire_format(Self) -> IdAndComplicationStateWireFormat
}

///|
pub impl IsIdAndComplicationStateWireFormat for IdAndComplicationStateWireFormat with fn as_id_and_complication_state_wire_format(
  self,
) {
  self
}

///|
pub extend IdAndComplicationStateWireFormat with IsIdAndComplicationStateWireFormat::{
  as_id_and_complication_state_wire_format,
}
