/// java: android.support.wearable.watchface.accessibility.ContentDescriptionLabel
/// shell: name only
pub struct ContentDescriptionLabel(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ContentDescriptionLabel with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ContentDescriptionLabel with from_jobject(obj) {
  ContentDescriptionLabel(obj)
}

pub impl @JniRuntime.JavaObject for ContentDescriptionLabel with static_class_name() {
  Some(b"android/support/wearable/watchface/accessibility/ContentDescriptionLabel")
}

pub impl Eq for ContentDescriptionLabel with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ContentDescriptionLabel with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ContentDescriptionLabel with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ContentDescriptionLabel with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ContentDescriptionLabel with Eq::{equal, not_equal}

pub extend ContentDescriptionLabel with Hash::{hash_combine, hash}

pub extend ContentDescriptionLabel with Show::{output, to_string}

pub impl @debug.Debug for ContentDescriptionLabel with to_repr(self) {
  @debug.Repr::opaque_("ContentDescriptionLabel", @debug.Repr::literal(self.0.to_string()))
}

pub extend ContentDescriptionLabel with @debug.Debug::{to_repr}

pub(open) trait IsContentDescriptionLabel {
  as_content_description_label(Self) -> ContentDescriptionLabel
}

pub impl IsContentDescriptionLabel for ContentDescriptionLabel with as_content_description_label(self) {
  self
}

pub extend ContentDescriptionLabel with IsContentDescriptionLabel::{as_content_description_label}

