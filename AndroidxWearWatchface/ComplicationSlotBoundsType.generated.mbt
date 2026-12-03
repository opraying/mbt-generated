/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotBoundsType>
/// java: androidx.wear.watchface.ComplicationSlotBoundsType
pub struct ComplicationSlotBoundsType(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ComplicationSlotBoundsType with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ComplicationSlotBoundsType with from_jobject(obj) {
  ComplicationSlotBoundsType(obj)
}

pub impl @JniRuntime.JavaObject for ComplicationSlotBoundsType with static_class_name() {
  Some(b"androidx/wear/watchface/ComplicationSlotBoundsType")
}

pub impl Eq for ComplicationSlotBoundsType with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ComplicationSlotBoundsType with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ComplicationSlotBoundsType with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ComplicationSlotBoundsType with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ComplicationSlotBoundsType with Eq::{equal, not_equal}

pub extend ComplicationSlotBoundsType with Hash::{hash_combine, hash}

pub extend ComplicationSlotBoundsType with Show::{output, to_string}

pub impl @debug.Debug for ComplicationSlotBoundsType with to_repr(self) {
  @debug.Repr::opaque_("ComplicationSlotBoundsType", @debug.Repr::literal(self.0.to_string()))
}

pub extend ComplicationSlotBoundsType with @debug.Debug::{to_repr}

pub(open) trait IsComplicationSlotBoundsType {
  as_complication_slot_bounds_type(Self) -> ComplicationSlotBoundsType
}

pub impl IsComplicationSlotBoundsType for ComplicationSlotBoundsType with as_complication_slot_bounds_type(self) {
  self
}

pub extend ComplicationSlotBoundsType with IsComplicationSlotBoundsType::{as_complication_slot_bounds_type}

pub impl @JavaLang.IsObject for ComplicationSlotBoundsType with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ComplicationSlotBoundsType with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotBoundsType#BACKGROUND>
pub const ComplicationSlotBoundsType_BACKGROUND : Int = 1

/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotBoundsType#EDGE>
pub const ComplicationSlotBoundsType_EDGE : Int = 2

let f_complication_slot_bounds_type__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"androidx/wear/watchface/ComplicationSlotBoundsType", b"INSTANCE", b"Landroidx/wear/watchface/ComplicationSlotBoundsType;", true)
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotBoundsType#INSTANCE>
pub fn ComplicationSlotBoundsType::get_instance() -> ComplicationSlotBoundsType {
  match f_complication_slot_bounds_type__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlotBoundsType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlotBoundsType::from_jobject(obj)
  }
}

/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotBoundsType#ROUND_RECT>
pub const ComplicationSlotBoundsType_ROUND_RECT : Int = 0

pub fn[T : @JniRuntime.JavaObject] ComplicationSlotBoundsType::cast(obj : T) -> ComplicationSlotBoundsType? {
  @JniRuntime.cast(obj.as_jobject())
}

