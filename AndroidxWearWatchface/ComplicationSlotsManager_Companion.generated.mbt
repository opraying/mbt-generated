/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager.Companion>
/// java: androidx.wear.watchface.ComplicationSlotsManager$Companion
pub struct ComplicationSlotsManager_Companion(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ComplicationSlotsManager_Companion with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ComplicationSlotsManager_Companion with from_jobject(obj) {
  ComplicationSlotsManager_Companion(obj)
}

pub impl @JniRuntime.JavaObject for ComplicationSlotsManager_Companion with static_class_name() {
  Some(b"androidx/wear/watchface/ComplicationSlotsManager$Companion")
}

pub impl Eq for ComplicationSlotsManager_Companion with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ComplicationSlotsManager_Companion with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ComplicationSlotsManager_Companion with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ComplicationSlotsManager_Companion with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ComplicationSlotsManager_Companion with Eq::{equal, not_equal}

pub extend ComplicationSlotsManager_Companion with Hash::{hash_combine, hash}

pub extend ComplicationSlotsManager_Companion with Show::{output, to_string}

pub impl @debug.Debug for ComplicationSlotsManager_Companion with to_repr(self) {
  @debug.Repr::opaque_("ComplicationSlotsManager_Companion", @debug.Repr::literal(self.0.to_string()))
}

pub extend ComplicationSlotsManager_Companion with @debug.Debug::{to_repr}

pub(open) trait IsComplicationSlotsManager_Companion {
  as_complication_slots_manager_companion(Self) -> ComplicationSlotsManager_Companion
}

pub impl IsComplicationSlotsManager_Companion for ComplicationSlotsManager_Companion with as_complication_slots_manager_companion(self) {
  self
}

pub extend ComplicationSlotsManager_Companion with IsComplicationSlotsManager_Companion::{as_complication_slots_manager_companion}

pub impl @JavaLang.IsObject for ComplicationSlotsManager_Companion with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ComplicationSlotsManager_Companion with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] ComplicationSlotsManager_Companion::cast(obj : T) -> ComplicationSlotsManager_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}

