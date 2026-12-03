/// java: android.support.wearable.complications.ComplicationText
/// shell: name only
pub struct ComplicationText(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ComplicationText with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ComplicationText with from_jobject(obj) {
  ComplicationText(obj)
}

pub impl @JniRuntime.JavaObject for ComplicationText with static_class_name() {
  Some(b"android/support/wearable/complications/ComplicationText")
}

pub impl Eq for ComplicationText with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ComplicationText with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ComplicationText with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ComplicationText with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ComplicationText with Eq::{equal, not_equal}

pub extend ComplicationText with Hash::{hash_combine, hash}

pub extend ComplicationText with Show::{output, to_string}

pub impl @debug.Debug for ComplicationText with to_repr(self) {
  @debug.Repr::opaque_("ComplicationText", @debug.Repr::literal(self.0.to_string()))
}

pub extend ComplicationText with @debug.Debug::{to_repr}

pub(open) trait IsComplicationText {
  as_complication_text(Self) -> ComplicationText
}

pub impl IsComplicationText for ComplicationText with as_complication_text(self) {
  self
}

pub extend ComplicationText with IsComplicationText::{as_complication_text}

pub impl IsTimeDependentText for ComplicationText with as_time_dependent_text(self) {
  TimeDependentText::from_jobject(self.0)
}

pub extend ComplicationText with IsTimeDependentText::{as_time_dependent_text}

