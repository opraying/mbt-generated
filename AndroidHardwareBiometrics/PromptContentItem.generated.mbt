///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentItem>
/// java: android.hardware.biometrics.PromptContentItem
pub struct PromptContentItem(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PromptContentItem with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PromptContentItem with fn from_jobject(obj) {
  PromptContentItem(obj)
}

///|
pub impl @JniRuntime.JavaObject for PromptContentItem with fn static_class_name() {
  Some(b"android/hardware/biometrics/PromptContentItem")
}

///|
pub impl Eq for PromptContentItem with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PromptContentItem with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PromptContentItem with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PromptContentItem with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PromptContentItem with Eq::{equal, not_equal}

///|
pub extend PromptContentItem with Hash::{hash_combine, hash}

///|
pub extend PromptContentItem with Show::{output, to_string}

///|
pub impl @debug.Debug for PromptContentItem with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PromptContentItem",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PromptContentItem with @debug.Debug::{to_repr}

///|
pub(open) trait IsPromptContentItem {
  fn as_prompt_content_item(Self) -> PromptContentItem
}

///|
pub impl IsPromptContentItem for PromptContentItem with fn as_prompt_content_item(
  self,
) {
  self
}

///|
pub extend PromptContentItem with IsPromptContentItem::{as_prompt_content_item}

///|
pub impl @JavaLang.IsObject for PromptContentItem with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PromptContentItem with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] PromptContentItem::cast(
  obj : T,
) -> PromptContentItem? {
  @JniRuntime.cast(obj.as_jobject())
}
