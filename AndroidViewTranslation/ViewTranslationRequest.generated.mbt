/// java: android.view.translation.ViewTranslationRequest
/// shell: name only
pub struct ViewTranslationRequest(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ViewTranslationRequest with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ViewTranslationRequest with from_jobject(obj) {
  ViewTranslationRequest(obj)
}

pub impl @JniRuntime.JavaObject for ViewTranslationRequest with static_class_name() {
  Some(b"android/view/translation/ViewTranslationRequest")
}

pub impl Eq for ViewTranslationRequest with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ViewTranslationRequest with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ViewTranslationRequest with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ViewTranslationRequest with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ViewTranslationRequest with Eq::{equal, not_equal}

pub extend ViewTranslationRequest with Hash::{hash_combine, hash}

pub extend ViewTranslationRequest with Show::{output, to_string}

pub impl @debug.Debug for ViewTranslationRequest with to_repr(self) {
  @debug.Repr::opaque_("ViewTranslationRequest", @debug.Repr::literal(self.0.to_string()))
}

pub extend ViewTranslationRequest with @debug.Debug::{to_repr}

pub(open) trait IsViewTranslationRequest {
  as_view_translation_request(Self) -> ViewTranslationRequest
}

pub impl IsViewTranslationRequest for ViewTranslationRequest with as_view_translation_request(self) {
  self
}

pub extend ViewTranslationRequest with IsViewTranslationRequest::{as_view_translation_request}

