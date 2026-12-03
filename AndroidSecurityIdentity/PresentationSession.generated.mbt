/// java: android.security.identity.PresentationSession
/// shell: name only
pub struct PresentationSession(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for PresentationSession with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for PresentationSession with from_jobject(obj) {
  PresentationSession(obj)
}

pub impl @JniRuntime.JavaObject for PresentationSession with static_class_name() {
  Some(b"android/security/identity/PresentationSession")
}

pub impl Eq for PresentationSession with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for PresentationSession with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for PresentationSession with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend PresentationSession with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend PresentationSession with Eq::{equal, not_equal}

pub extend PresentationSession with Hash::{hash_combine, hash}

pub extend PresentationSession with Show::{output, to_string}

pub impl @debug.Debug for PresentationSession with to_repr(self) {
  @debug.Repr::opaque_("PresentationSession", @debug.Repr::literal(self.0.to_string()))
}

pub extend PresentationSession with @debug.Debug::{to_repr}

pub(open) trait IsPresentationSession {
  as_presentation_session(Self) -> PresentationSession
}

pub impl IsPresentationSession for PresentationSession with as_presentation_session(self) {
  self
}

pub extend PresentationSession with IsPresentationSession::{as_presentation_session}

