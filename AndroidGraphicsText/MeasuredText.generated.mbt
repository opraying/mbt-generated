/// java: android.graphics.text.MeasuredText
/// shell: name only
pub struct MeasuredText(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MeasuredText with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MeasuredText with from_jobject(obj) {
  MeasuredText(obj)
}

pub impl @JniRuntime.JavaObject for MeasuredText with static_class_name() {
  Some(b"android/graphics/text/MeasuredText")
}

pub impl Eq for MeasuredText with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MeasuredText with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MeasuredText with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MeasuredText with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MeasuredText with Eq::{equal, not_equal}

pub extend MeasuredText with Hash::{hash_combine, hash}

pub extend MeasuredText with Show::{output, to_string}

pub impl @debug.Debug for MeasuredText with to_repr(self) {
  @debug.Repr::opaque_("MeasuredText", @debug.Repr::literal(self.0.to_string()))
}

pub extend MeasuredText with @debug.Debug::{to_repr}

pub(open) trait IsMeasuredText {
  as_measured_text(Self) -> MeasuredText
}

pub impl IsMeasuredText for MeasuredText with as_measured_text(self) {
  self
}

pub extend MeasuredText with IsMeasuredText::{as_measured_text}

