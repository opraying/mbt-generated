///|
/// java: androidx.wear.watchface.data.ComplicationSlotMetadataWireFormat
/// shell: name only
pub struct ComplicationSlotMetadataWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotMetadataWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotMetadataWireFormat with fn from_jobject(
  obj,
) {
  ComplicationSlotMetadataWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotMetadataWireFormat with fn static_class_name() {
  Some(b"androidx/wear/watchface/data/ComplicationSlotMetadataWireFormat")
}

///|
pub impl Eq for ComplicationSlotMetadataWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationSlotMetadataWireFormat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationSlotMetadataWireFormat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationSlotMetadataWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationSlotMetadataWireFormat with Eq::{equal, not_equal}

///|
pub extend ComplicationSlotMetadataWireFormat with Hash::{hash_combine, hash}

///|
pub extend ComplicationSlotMetadataWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationSlotMetadataWireFormat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ComplicationSlotMetadataWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationSlotMetadataWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationSlotMetadataWireFormat {
  fn as_complication_slot_metadata_wire_format(Self) -> ComplicationSlotMetadataWireFormat
}

///|
pub impl IsComplicationSlotMetadataWireFormat for ComplicationSlotMetadataWireFormat with fn as_complication_slot_metadata_wire_format(
  self,
) {
  self
}

///|
pub extend ComplicationSlotMetadataWireFormat with IsComplicationSlotMetadataWireFormat::{
  as_complication_slot_metadata_wire_format,
}
