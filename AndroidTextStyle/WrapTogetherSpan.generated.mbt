/// Docs: <https://developer.android.com/reference/android/text/style/WrapTogetherSpan>
/// java: android.text.style.WrapTogetherSpan
pub struct WrapTogetherSpan(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WrapTogetherSpan with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WrapTogetherSpan with from_jobject(obj) {
  WrapTogetherSpan(obj)
}

pub impl @JniRuntime.JavaObject for WrapTogetherSpan with static_class_name() {
  Some(b"android/text/style/WrapTogetherSpan")
}

pub impl Eq for WrapTogetherSpan with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WrapTogetherSpan with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WrapTogetherSpan with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WrapTogetherSpan with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WrapTogetherSpan with Eq::{equal, not_equal}

pub extend WrapTogetherSpan with Hash::{hash_combine, hash}

pub extend WrapTogetherSpan with Show::{output, to_string}

pub impl @debug.Debug for WrapTogetherSpan with to_repr(self) {
  @debug.Repr::opaque_("WrapTogetherSpan", @debug.Repr::literal(self.0.to_string()))
}

pub extend WrapTogetherSpan with @debug.Debug::{to_repr}

pub(open) trait IsWrapTogetherSpan {
  as_wrap_together_span(Self) -> WrapTogetherSpan
}

pub impl IsWrapTogetherSpan for WrapTogetherSpan with as_wrap_together_span(self) {
  self
}

pub extend WrapTogetherSpan with IsWrapTogetherSpan::{as_wrap_together_span}

pub impl IsParagraphStyle for WrapTogetherSpan with as_paragraph_style(self) {
  ParagraphStyle::from_jobject(self.0)
}

pub extend WrapTogetherSpan with IsParagraphStyle::{as_paragraph_style}

pub impl @JavaLang.IsObject for WrapTogetherSpan with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend WrapTogetherSpan with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] WrapTogetherSpan::cast(obj : T) -> WrapTogetherSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

