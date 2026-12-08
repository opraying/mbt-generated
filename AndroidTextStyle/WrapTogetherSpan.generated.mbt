///|
/// Docs: <https://developer.android.com/reference/android/text/style/WrapTogetherSpan>
/// java: android.text.style.WrapTogetherSpan
pub struct WrapTogetherSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WrapTogetherSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WrapTogetherSpan with fn from_jobject(obj) {
  WrapTogetherSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for WrapTogetherSpan with fn static_class_name() {
  Some(b"android/text/style/WrapTogetherSpan")
}

///|
pub impl Eq for WrapTogetherSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WrapTogetherSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WrapTogetherSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WrapTogetherSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WrapTogetherSpan with Eq::{equal, not_equal}

///|
pub extend WrapTogetherSpan with Hash::{hash_combine, hash}

///|
pub extend WrapTogetherSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for WrapTogetherSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WrapTogetherSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WrapTogetherSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsWrapTogetherSpan {
  fn as_wrap_together_span(Self) -> WrapTogetherSpan
}

///|
pub impl IsWrapTogetherSpan for WrapTogetherSpan with fn as_wrap_together_span(
  self,
) {
  self
}

///|
pub extend WrapTogetherSpan with IsWrapTogetherSpan::{as_wrap_together_span}

///|
pub impl IsParagraphStyle for WrapTogetherSpan with fn as_paragraph_style(self) {
  ParagraphStyle::from_jobject(self.0)
}

///|
pub extend WrapTogetherSpan with IsParagraphStyle::{as_paragraph_style}

///|
pub impl @JavaLang.IsObject for WrapTogetherSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WrapTogetherSpan with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] WrapTogetherSpan::cast(
  obj : T,
) -> WrapTogetherSpan? {
  @JniRuntime.cast(obj.as_jobject())
}
