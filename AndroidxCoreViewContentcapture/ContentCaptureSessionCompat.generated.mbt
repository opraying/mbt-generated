/// java: androidx.core.view.contentcapture.ContentCaptureSessionCompat
/// shell: name only
pub struct ContentCaptureSessionCompat(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ContentCaptureSessionCompat with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ContentCaptureSessionCompat with from_jobject(obj) {
  ContentCaptureSessionCompat(obj)
}

pub impl @JniRuntime.JavaObject for ContentCaptureSessionCompat with static_class_name() {
  Some(b"androidx/core/view/contentcapture/ContentCaptureSessionCompat")
}

pub impl Eq for ContentCaptureSessionCompat with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ContentCaptureSessionCompat with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ContentCaptureSessionCompat with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ContentCaptureSessionCompat with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ContentCaptureSessionCompat with Eq::{equal, not_equal}

pub extend ContentCaptureSessionCompat with Hash::{hash_combine, hash}

pub extend ContentCaptureSessionCompat with Show::{output, to_string}

pub impl @debug.Debug for ContentCaptureSessionCompat with to_repr(self) {
  @debug.Repr::opaque_("ContentCaptureSessionCompat", @debug.Repr::literal(self.0.to_string()))
}

pub extend ContentCaptureSessionCompat with @debug.Debug::{to_repr}

pub(open) trait IsContentCaptureSessionCompat {
  as_content_capture_session_compat(Self) -> ContentCaptureSessionCompat
}

pub impl IsContentCaptureSessionCompat for ContentCaptureSessionCompat with as_content_capture_session_compat(self) {
  self
}

pub extend ContentCaptureSessionCompat with IsContentCaptureSessionCompat::{as_content_capture_session_compat}

