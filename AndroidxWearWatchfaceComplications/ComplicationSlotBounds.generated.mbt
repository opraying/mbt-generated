///|
/// java: androidx.wear.watchface.complications.ComplicationSlotBounds
/// shell: name only
pub struct ComplicationSlotBounds(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotBounds with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotBounds with fn from_jobject(
  obj,
) {
  ComplicationSlotBounds(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotBounds with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/ComplicationSlotBounds")
}

///|
pub impl Eq for ComplicationSlotBounds with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationSlotBounds with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationSlotBounds with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationSlotBounds with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationSlotBounds with Eq::{equal, not_equal}

///|
pub extend ComplicationSlotBounds with Hash::{hash_combine, hash}

///|
pub extend ComplicationSlotBounds with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationSlotBounds with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationSlotBounds",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationSlotBounds with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationSlotBounds {
  fn as_complication_slot_bounds(Self) -> ComplicationSlotBounds
}

///|
pub impl IsComplicationSlotBounds for ComplicationSlotBounds with fn as_complication_slot_bounds(
  self,
) {
  self
}

///|
pub extend ComplicationSlotBounds with IsComplicationSlotBounds::{
  as_complication_slot_bounds,
}
