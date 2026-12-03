/// java: android.support.wearable.complications.TimeDependentText
/// shell: name only
pub struct TimeDependentText(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for TimeDependentText with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for TimeDependentText with from_jobject(obj) {
  TimeDependentText(obj)
}

pub impl @JniRuntime.JavaObject for TimeDependentText with static_class_name() {
  Some(b"android/support/wearable/complications/TimeDependentText")
}

pub impl Eq for TimeDependentText with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for TimeDependentText with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for TimeDependentText with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend TimeDependentText with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend TimeDependentText with Eq::{equal, not_equal}

pub extend TimeDependentText with Hash::{hash_combine, hash}

pub extend TimeDependentText with Show::{output, to_string}

pub impl @debug.Debug for TimeDependentText with to_repr(self) {
  @debug.Repr::opaque_("TimeDependentText", @debug.Repr::literal(self.0.to_string()))
}

pub extend TimeDependentText with @debug.Debug::{to_repr}

pub(open) trait IsTimeDependentText {
  as_time_dependent_text(Self) -> TimeDependentText
}

pub impl IsTimeDependentText for TimeDependentText with as_time_dependent_text(self) {
  self
}

pub extend TimeDependentText with IsTimeDependentText::{as_time_dependent_text}

