///|
/// java: android.support.wearable.watchface.accessibility.ContentDescriptionLabel
/// shell: name only
pub struct ContentDescriptionLabel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentDescriptionLabel with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentDescriptionLabel with fn from_jobject(
  obj,
) {
  ContentDescriptionLabel(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentDescriptionLabel with fn static_class_name() {
  Some(
    b"android/support/wearable/watchface/accessibility/ContentDescriptionLabel",
  )
}

///|
pub impl Eq for ContentDescriptionLabel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentDescriptionLabel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentDescriptionLabel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentDescriptionLabel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentDescriptionLabel with Eq::{equal, not_equal}

///|
pub extend ContentDescriptionLabel with Hash::{hash_combine, hash}

///|
pub extend ContentDescriptionLabel with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentDescriptionLabel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentDescriptionLabel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentDescriptionLabel with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentDescriptionLabel {
  fn as_content_description_label(Self) -> ContentDescriptionLabel
}

///|
pub impl IsContentDescriptionLabel for ContentDescriptionLabel with fn as_content_description_label(
  self,
) {
  self
}

///|
pub extend ContentDescriptionLabel with IsContentDescriptionLabel::{
  as_content_description_label,
}
