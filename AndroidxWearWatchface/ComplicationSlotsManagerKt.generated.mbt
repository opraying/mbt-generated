/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManagerKt>
/// java: androidx.wear.watchface.ComplicationSlotsManagerKt
pub struct ComplicationSlotsManagerKt(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ComplicationSlotsManagerKt with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ComplicationSlotsManagerKt with from_jobject(obj) {
  ComplicationSlotsManagerKt(obj)
}

pub impl @JniRuntime.JavaObject for ComplicationSlotsManagerKt with static_class_name() {
  Some(b"androidx/wear/watchface/ComplicationSlotsManagerKt")
}

pub impl Eq for ComplicationSlotsManagerKt with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ComplicationSlotsManagerKt with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ComplicationSlotsManagerKt with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ComplicationSlotsManagerKt with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ComplicationSlotsManagerKt with Eq::{equal, not_equal}

pub extend ComplicationSlotsManagerKt with Hash::{hash_combine, hash}

pub extend ComplicationSlotsManagerKt with Show::{output, to_string}

pub impl @debug.Debug for ComplicationSlotsManagerKt with to_repr(self) {
  @debug.Repr::opaque_("ComplicationSlotsManagerKt", @debug.Repr::literal(self.0.to_string()))
}

pub extend ComplicationSlotsManagerKt with @debug.Debug::{to_repr}

pub(open) trait IsComplicationSlotsManagerKt {
  as_complication_slots_manager_kt(Self) -> ComplicationSlotsManagerKt
}

pub impl IsComplicationSlotsManagerKt for ComplicationSlotsManagerKt with as_complication_slots_manager_kt(self) {
  self
}

pub extend ComplicationSlotsManagerKt with IsComplicationSlotsManagerKt::{as_complication_slots_manager_kt}

pub impl @JavaLang.IsObject for ComplicationSlotsManagerKt with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ComplicationSlotsManagerKt with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] ComplicationSlotsManagerKt::cast(obj : T) -> ComplicationSlotsManagerKt? {
  @JniRuntime.cast(obj.as_jobject())
}

