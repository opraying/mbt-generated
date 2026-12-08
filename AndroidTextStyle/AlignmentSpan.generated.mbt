///|
/// Docs: <https://developer.android.com/reference/android/text/style/AlignmentSpan>
/// java: android.text.style.AlignmentSpan
pub struct AlignmentSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlignmentSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlignmentSpan with fn from_jobject(obj) {
  AlignmentSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlignmentSpan with fn static_class_name() {
  Some(b"android/text/style/AlignmentSpan")
}

///|
pub impl Eq for AlignmentSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlignmentSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlignmentSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlignmentSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlignmentSpan with Eq::{equal, not_equal}

///|
pub extend AlignmentSpan with Hash::{hash_combine, hash}

///|
pub extend AlignmentSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for AlignmentSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlignmentSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlignmentSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlignmentSpan {
  fn as_alignment_span(Self) -> AlignmentSpan
}

///|
pub impl IsAlignmentSpan for AlignmentSpan with fn as_alignment_span(self) {
  self
}

///|
pub extend AlignmentSpan with IsAlignmentSpan::{as_alignment_span}

///|
pub impl IsParagraphStyle for AlignmentSpan with fn as_paragraph_style(self) {
  ParagraphStyle::from_jobject(self.0)
}

///|
pub extend AlignmentSpan with IsParagraphStyle::{as_paragraph_style}

///|
pub impl @JavaLang.IsObject for AlignmentSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlignmentSpan with @JavaLang.IsObject::{as_object}

///|
let m_alignment_span__alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AlignmentSpan", b"getAlignment", b"()Landroid/text/Layout$Alignment;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AlignmentSpan#getAlignment()>
pub fn AlignmentSpan::alignment(
  self : AlignmentSpan,
) -> @AndroidText.Layout_Alignment? {
  let value = m_alignment_span__alignment.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidText.Layout_Alignment::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AlignmentSpan::cast(
  obj : T,
) -> AlignmentSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.text.style.AlignmentSpan.getAlignment`.
pub fn AlignmentSpan::implement(
  alignment : () -> @AndroidText.Layout_Alignment? raise?,
) -> AlignmentSpan raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/text/style/AlignmentSpan"],
    (__sig, _args) => {
      if __sig == "getAlignment()Landroid/text/Layout$Alignment;" {
        match alignment() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  AlignmentSpan::from_jobject(__proxy)
}
