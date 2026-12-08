///|
/// Docs: <https://developer.android.com/reference/android/text/style/ParagraphStyle>
/// java: android.text.style.ParagraphStyle
pub struct ParagraphStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ParagraphStyle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ParagraphStyle with fn from_jobject(obj) {
  ParagraphStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for ParagraphStyle with fn static_class_name() {
  Some(b"android/text/style/ParagraphStyle")
}

///|
pub impl Eq for ParagraphStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ParagraphStyle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ParagraphStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ParagraphStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ParagraphStyle with Eq::{equal, not_equal}

///|
pub extend ParagraphStyle with Hash::{hash_combine, hash}

///|
pub extend ParagraphStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for ParagraphStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ParagraphStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ParagraphStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsParagraphStyle {
  fn as_paragraph_style(Self) -> ParagraphStyle
}

///|
pub impl IsParagraphStyle for ParagraphStyle with fn as_paragraph_style(self) {
  self
}

///|
pub extend ParagraphStyle with IsParagraphStyle::{as_paragraph_style}

///|
pub impl @JavaLang.IsObject for ParagraphStyle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ParagraphStyle with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] ParagraphStyle::cast(
  obj : T,
) -> ParagraphStyle? {
  @JniRuntime.cast(obj.as_jobject())
}
