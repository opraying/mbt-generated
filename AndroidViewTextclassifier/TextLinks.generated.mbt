///|
/// java: android.view.textclassifier.TextLinks
/// shell: name only
pub struct TextLinks(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextLinks with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextLinks with fn from_jobject(obj) {
  TextLinks(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextLinks with fn static_class_name() {
  Some(b"android/view/textclassifier/TextLinks")
}

///|
pub impl Eq for TextLinks with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextLinks with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextLinks with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextLinks with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextLinks with Eq::{equal, not_equal}

///|
pub extend TextLinks with Hash::{hash_combine, hash}

///|
pub extend TextLinks with Show::{output, to_string}

///|
pub impl @debug.Debug for TextLinks with fn to_repr(self) {
  @debug.Repr::opaque_("TextLinks", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TextLinks with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextLinks {
  fn as_text_links(Self) -> TextLinks
}

///|
pub impl IsTextLinks for TextLinks with fn as_text_links(self) {
  self
}

///|
pub extend TextLinks with IsTextLinks::{as_text_links}
