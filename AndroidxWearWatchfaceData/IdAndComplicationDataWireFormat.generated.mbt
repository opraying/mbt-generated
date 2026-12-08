///|
/// java: androidx.wear.watchface.data.IdAndComplicationDataWireFormat
/// shell: name only
pub struct IdAndComplicationDataWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IdAndComplicationDataWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IdAndComplicationDataWireFormat with fn from_jobject(
  obj,
) {
  IdAndComplicationDataWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for IdAndComplicationDataWireFormat with fn static_class_name() {
  Some(b"androidx/wear/watchface/data/IdAndComplicationDataWireFormat")
}

///|
pub impl Eq for IdAndComplicationDataWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IdAndComplicationDataWireFormat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IdAndComplicationDataWireFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IdAndComplicationDataWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IdAndComplicationDataWireFormat with Eq::{equal, not_equal}

///|
pub extend IdAndComplicationDataWireFormat with Hash::{hash_combine, hash}

///|
pub extend IdAndComplicationDataWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for IdAndComplicationDataWireFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IdAndComplicationDataWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IdAndComplicationDataWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsIdAndComplicationDataWireFormat {
  fn as_id_and_complication_data_wire_format(Self) -> IdAndComplicationDataWireFormat
}

///|
pub impl IsIdAndComplicationDataWireFormat for IdAndComplicationDataWireFormat with fn as_id_and_complication_data_wire_format(
  self,
) {
  self
}

///|
pub extend IdAndComplicationDataWireFormat with IsIdAndComplicationDataWireFormat::{
  as_id_and_complication_data_wire_format,
}
