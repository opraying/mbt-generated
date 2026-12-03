/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/EmptyComplicationData.Companion>
/// java: androidx.wear.watchface.complications.data.EmptyComplicationData$Companion
pub struct EmptyComplicationData_Companion(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for EmptyComplicationData_Companion with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for EmptyComplicationData_Companion with from_jobject(obj) {
  EmptyComplicationData_Companion(obj)
}

pub impl @JniRuntime.JavaObject for EmptyComplicationData_Companion with static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/EmptyComplicationData$Companion")
}

pub impl Eq for EmptyComplicationData_Companion with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for EmptyComplicationData_Companion with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for EmptyComplicationData_Companion with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend EmptyComplicationData_Companion with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend EmptyComplicationData_Companion with Eq::{equal, not_equal}

pub extend EmptyComplicationData_Companion with Hash::{hash_combine, hash}

pub extend EmptyComplicationData_Companion with Show::{output, to_string}

pub impl @debug.Debug for EmptyComplicationData_Companion with to_repr(self) {
  @debug.Repr::opaque_("EmptyComplicationData_Companion", @debug.Repr::literal(self.0.to_string()))
}

pub extend EmptyComplicationData_Companion with @debug.Debug::{to_repr}

pub(open) trait IsEmptyComplicationData_Companion {
  as_empty_complication_data_companion(Self) -> EmptyComplicationData_Companion
}

pub impl IsEmptyComplicationData_Companion for EmptyComplicationData_Companion with as_empty_complication_data_companion(self) {
  self
}

pub extend EmptyComplicationData_Companion with IsEmptyComplicationData_Companion::{as_empty_complication_data_companion}

pub impl @JavaLang.IsObject for EmptyComplicationData_Companion with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend EmptyComplicationData_Companion with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] EmptyComplicationData_Companion::cast(obj : T) -> EmptyComplicationData_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}

