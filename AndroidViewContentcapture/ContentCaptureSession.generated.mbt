/// java: android.view.contentcapture.ContentCaptureSession
/// shell: name only
pub struct ContentCaptureSession(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ContentCaptureSession with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ContentCaptureSession with from_jobject(obj) {
  ContentCaptureSession(obj)
}

pub impl @JniRuntime.JavaObject for ContentCaptureSession with static_class_name() {
  Some(b"android/view/contentcapture/ContentCaptureSession")
}

pub impl Eq for ContentCaptureSession with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ContentCaptureSession with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ContentCaptureSession with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ContentCaptureSession with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ContentCaptureSession with Eq::{equal, not_equal}

pub extend ContentCaptureSession with Hash::{hash_combine, hash}

pub extend ContentCaptureSession with Show::{output, to_string}

pub impl @debug.Debug for ContentCaptureSession with to_repr(self) {
  @debug.Repr::opaque_("ContentCaptureSession", @debug.Repr::literal(self.0.to_string()))
}

pub extend ContentCaptureSession with @debug.Debug::{to_repr}

pub(open) trait IsContentCaptureSession {
  as_content_capture_session(Self) -> ContentCaptureSession
}

pub impl IsContentCaptureSession for ContentCaptureSession with as_content_capture_session(self) {
  self
}

pub extend ContentCaptureSession with IsContentCaptureSession::{as_content_capture_session}

