///|
/// java: android.widget.inline.InlineContentView
/// shell: name only
pub struct InlineContentView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InlineContentView with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InlineContentView with fn from_jobject(obj) {
  InlineContentView(obj)
}

///|
pub impl @JniRuntime.JavaObject for InlineContentView with fn static_class_name() {
  Some(b"android/widget/inline/InlineContentView")
}

///|
pub impl Eq for InlineContentView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InlineContentView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InlineContentView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InlineContentView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InlineContentView with Eq::{equal, not_equal}

///|
pub extend InlineContentView with Hash::{hash_combine, hash}

///|
pub extend InlineContentView with Show::{output, to_string}

///|
pub impl @debug.Debug for InlineContentView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InlineContentView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InlineContentView with @debug.Debug::{to_repr}

///|
pub(open) trait IsInlineContentView {
  fn as_inline_content_view(Self) -> InlineContentView
}

///|
pub impl IsInlineContentView for InlineContentView with fn as_inline_content_view(
  self,
) {
  self
}

///|
pub extend InlineContentView with IsInlineContentView::{as_inline_content_view}
