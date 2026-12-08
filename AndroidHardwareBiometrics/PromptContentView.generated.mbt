///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentView>
/// java: android.hardware.biometrics.PromptContentView
pub struct PromptContentView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PromptContentView with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PromptContentView with fn from_jobject(obj) {
  PromptContentView(obj)
}

///|
pub impl @JniRuntime.JavaObject for PromptContentView with fn static_class_name() {
  Some(b"android/hardware/biometrics/PromptContentView")
}

///|
pub impl Eq for PromptContentView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PromptContentView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PromptContentView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PromptContentView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PromptContentView with Eq::{equal, not_equal}

///|
pub extend PromptContentView with Hash::{hash_combine, hash}

///|
pub extend PromptContentView with Show::{output, to_string}

///|
pub impl @debug.Debug for PromptContentView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PromptContentView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PromptContentView with @debug.Debug::{to_repr}

///|
pub(open) trait IsPromptContentView {
  fn as_prompt_content_view(Self) -> PromptContentView
}

///|
pub impl IsPromptContentView for PromptContentView with fn as_prompt_content_view(
  self,
) {
  self
}

///|
pub extend PromptContentView with IsPromptContentView::{as_prompt_content_view}

///|
pub impl @JavaLang.IsObject for PromptContentView with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PromptContentView with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] PromptContentView::cast(
  obj : T,
) -> PromptContentView? {
  @JniRuntime.cast(obj.as_jobject())
}
