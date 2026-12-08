///|
/// java: androidx.wear.watchface.style.data.ComplicationOverlayWireFormat
/// shell: name only
pub struct ComplicationOverlayWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationOverlayWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationOverlayWireFormat with fn from_jobject(
  obj,
) {
  ComplicationOverlayWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationOverlayWireFormat with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/data/ComplicationOverlayWireFormat")
}

///|
pub impl Eq for ComplicationOverlayWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationOverlayWireFormat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationOverlayWireFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationOverlayWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationOverlayWireFormat with Eq::{equal, not_equal}

///|
pub extend ComplicationOverlayWireFormat with Hash::{hash_combine, hash}

///|
pub extend ComplicationOverlayWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationOverlayWireFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationOverlayWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationOverlayWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationOverlayWireFormat {
  fn as_complication_overlay_wire_format(Self) -> ComplicationOverlayWireFormat
}

///|
pub impl IsComplicationOverlayWireFormat for ComplicationOverlayWireFormat with fn as_complication_overlay_wire_format(
  self,
) {
  self
}

///|
pub extend ComplicationOverlayWireFormat with IsComplicationOverlayWireFormat::{
  as_complication_overlay_wire_format,
}
