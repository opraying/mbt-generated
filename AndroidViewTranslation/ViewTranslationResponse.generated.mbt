/// java: android.view.translation.ViewTranslationResponse
/// shell: name only
pub struct ViewTranslationResponse(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ViewTranslationResponse with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ViewTranslationResponse with from_jobject(obj) {
  ViewTranslationResponse(obj)
}

pub impl @JniRuntime.JavaObject for ViewTranslationResponse with static_class_name() {
  Some(b"android/view/translation/ViewTranslationResponse")
}

pub impl Eq for ViewTranslationResponse with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ViewTranslationResponse with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ViewTranslationResponse with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ViewTranslationResponse with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ViewTranslationResponse with Eq::{equal, not_equal}

pub extend ViewTranslationResponse with Hash::{hash_combine, hash}

pub extend ViewTranslationResponse with Show::{output, to_string}

pub impl @debug.Debug for ViewTranslationResponse with to_repr(self) {
  @debug.Repr::opaque_("ViewTranslationResponse", @debug.Repr::literal(self.0.to_string()))
}

pub extend ViewTranslationResponse with @debug.Debug::{to_repr}

pub(open) trait IsViewTranslationResponse {
  as_view_translation_response(Self) -> ViewTranslationResponse
}

pub impl IsViewTranslationResponse for ViewTranslationResponse with as_view_translation_response(self) {
  self
}

pub extend ViewTranslationResponse with IsViewTranslationResponse::{as_view_translation_response}

