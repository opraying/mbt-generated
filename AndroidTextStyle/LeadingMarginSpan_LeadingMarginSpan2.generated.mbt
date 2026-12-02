/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan.LeadingMarginSpan2>
/// java: android.text.style.LeadingMarginSpan$LeadingMarginSpan2
pub struct LeadingMarginSpan_LeadingMarginSpan2(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LeadingMarginSpan_LeadingMarginSpan2 with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LeadingMarginSpan_LeadingMarginSpan2 with from_jobject(obj) {
  LeadingMarginSpan_LeadingMarginSpan2(obj)
}

pub impl @JniRuntime.JavaObject for LeadingMarginSpan_LeadingMarginSpan2 with static_class_name() {
  Some(b"android/text/style/LeadingMarginSpan$LeadingMarginSpan2")
}

pub impl Eq for LeadingMarginSpan_LeadingMarginSpan2 with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LeadingMarginSpan_LeadingMarginSpan2 with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LeadingMarginSpan_LeadingMarginSpan2 with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LeadingMarginSpan_LeadingMarginSpan2 with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LeadingMarginSpan_LeadingMarginSpan2 with Eq::{equal, not_equal}

pub extend LeadingMarginSpan_LeadingMarginSpan2 with Hash::{hash_combine, hash}

pub extend LeadingMarginSpan_LeadingMarginSpan2 with Show::{output, to_string}

pub impl @debug.Debug for LeadingMarginSpan_LeadingMarginSpan2 with to_repr(self) {
  @debug.Repr::opaque_("LeadingMarginSpan_LeadingMarginSpan2", @debug.Repr::literal(self.0.to_string()))
}

pub extend LeadingMarginSpan_LeadingMarginSpan2 with @debug.Debug::{to_repr}

pub(open) trait IsLeadingMarginSpan_LeadingMarginSpan2 {
  as_leading_margin_span_leading_margin_span2(Self) -> LeadingMarginSpan_LeadingMarginSpan2
}

pub impl IsLeadingMarginSpan_LeadingMarginSpan2 for LeadingMarginSpan_LeadingMarginSpan2 with as_leading_margin_span_leading_margin_span2(self) {
  self
}

pub extend LeadingMarginSpan_LeadingMarginSpan2 with IsLeadingMarginSpan_LeadingMarginSpan2::{as_leading_margin_span_leading_margin_span2}

pub impl IsLeadingMarginSpan for LeadingMarginSpan_LeadingMarginSpan2 with as_leading_margin_span(self) {
  LeadingMarginSpan::from_jobject(self.0)
}

pub extend LeadingMarginSpan_LeadingMarginSpan2 with IsLeadingMarginSpan::{as_leading_margin_span}

pub impl IsParagraphStyle for LeadingMarginSpan_LeadingMarginSpan2 with as_paragraph_style(self) {
  ParagraphStyle::from_jobject(self.0)
}

pub extend LeadingMarginSpan_LeadingMarginSpan2 with IsParagraphStyle::{as_paragraph_style}

pub impl IsWrapTogetherSpan for LeadingMarginSpan_LeadingMarginSpan2 with as_wrap_together_span(self) {
  WrapTogetherSpan::from_jobject(self.0)
}

pub extend LeadingMarginSpan_LeadingMarginSpan2 with IsWrapTogetherSpan::{as_wrap_together_span}

pub impl @JavaLang.IsObject for LeadingMarginSpan_LeadingMarginSpan2 with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend LeadingMarginSpan_LeadingMarginSpan2 with @JavaLang.IsObject::{as_object}

let m_leading_margin_span_leading_margin_span2__leading_margin_line_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/LeadingMarginSpan$LeadingMarginSpan2", b"getLeadingMarginLineCount", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan.LeadingMarginSpan2#getLeadingMarginLineCount()>
pub fn LeadingMarginSpan_LeadingMarginSpan2::leading_margin_line_count(self : LeadingMarginSpan_LeadingMarginSpan2) -> Int {
  let value = m_leading_margin_span_leading_margin_span2__leading_margin_line_count.invoke_i32_0(self.0)
  value
}

pub fn[T : @JniRuntime.JavaObject] LeadingMarginSpan_LeadingMarginSpan2::cast(obj : T) -> LeadingMarginSpan_LeadingMarginSpan2? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan#getLeadingMargin(boolean)>
pub fn LeadingMarginSpan_LeadingMarginSpan2::get_leading_margin(self : LeadingMarginSpan_LeadingMarginSpan2, arg0 : Bool) -> Int {
  self.as_leading_margin_span().get_leading_margin(arg0)
}

/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan#drawLeadingMargin(android.graphics.Canvas,%20android.graphics.Paint,%20int,%20int,%20int,%20int,%20int,%20java.lang.CharSequence,%20int,%20int,%20boolean,%20android.text.Layout)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : @AndroidGraphics.IsPaint, T7 : @JavaLang.ToCharSequence, T11 : @AndroidText.IsLayout] LeadingMarginSpan_LeadingMarginSpan2::draw_leading_margin(self : LeadingMarginSpan_LeadingMarginSpan2, arg0 : T0, arg1 : T1, arg2 : Int, arg3 : Int, arg4 : Int, arg5 : Int, arg6 : Int, arg7 : T7, arg8 : Int, arg9 : Int, arg10 : Bool, arg11 : T11) -> Unit {
  self.as_leading_margin_span().draw_leading_margin(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11)
}

