///|
/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan.LeadingMarginSpan2>
/// java: android.text.style.LeadingMarginSpan$LeadingMarginSpan2
pub struct LeadingMarginSpan_LeadingMarginSpan2(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LeadingMarginSpan_LeadingMarginSpan2 with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LeadingMarginSpan_LeadingMarginSpan2 with fn from_jobject(
  obj,
) {
  LeadingMarginSpan_LeadingMarginSpan2(obj)
}

///|
pub impl @JniRuntime.JavaObject for LeadingMarginSpan_LeadingMarginSpan2 with fn static_class_name() {
  Some(b"android/text/style/LeadingMarginSpan$LeadingMarginSpan2")
}

///|
pub impl Eq for LeadingMarginSpan_LeadingMarginSpan2 with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LeadingMarginSpan_LeadingMarginSpan2 with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LeadingMarginSpan_LeadingMarginSpan2 with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LeadingMarginSpan_LeadingMarginSpan2 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LeadingMarginSpan_LeadingMarginSpan2 with Eq::{equal, not_equal}

///|
pub extend LeadingMarginSpan_LeadingMarginSpan2 with Hash::{hash_combine, hash}

///|
pub extend LeadingMarginSpan_LeadingMarginSpan2 with Show::{output, to_string}

///|
pub impl @debug.Debug for LeadingMarginSpan_LeadingMarginSpan2 with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LeadingMarginSpan_LeadingMarginSpan2",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LeadingMarginSpan_LeadingMarginSpan2 with @debug.Debug::{to_repr}

///|
pub(open) trait IsLeadingMarginSpan_LeadingMarginSpan2 {
  fn as_leading_margin_span_leading_margin_span2(Self) -> LeadingMarginSpan_LeadingMarginSpan2
}

///|
pub impl IsLeadingMarginSpan_LeadingMarginSpan2 for LeadingMarginSpan_LeadingMarginSpan2 with fn as_leading_margin_span_leading_margin_span2(
  self,
) {
  self
}

///|
pub extend LeadingMarginSpan_LeadingMarginSpan2 with IsLeadingMarginSpan_LeadingMarginSpan2::{
  as_leading_margin_span_leading_margin_span2,
}

///|
pub impl IsLeadingMarginSpan for LeadingMarginSpan_LeadingMarginSpan2 with fn as_leading_margin_span(
  self,
) {
  LeadingMarginSpan::from_jobject(self.0)
}

///|
pub extend LeadingMarginSpan_LeadingMarginSpan2 with IsLeadingMarginSpan::{
  as_leading_margin_span,
}

///|
pub impl IsParagraphStyle for LeadingMarginSpan_LeadingMarginSpan2 with fn as_paragraph_style(
  self,
) {
  ParagraphStyle::from_jobject(self.0)
}

///|
pub extend LeadingMarginSpan_LeadingMarginSpan2 with IsParagraphStyle::{
  as_paragraph_style,
}

///|
pub impl IsWrapTogetherSpan for LeadingMarginSpan_LeadingMarginSpan2 with fn as_wrap_together_span(
  self,
) {
  WrapTogetherSpan::from_jobject(self.0)
}

///|
pub extend LeadingMarginSpan_LeadingMarginSpan2 with IsWrapTogetherSpan::{
  as_wrap_together_span,
}

///|
pub impl @JavaLang.IsObject for LeadingMarginSpan_LeadingMarginSpan2 with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LeadingMarginSpan_LeadingMarginSpan2 with @JavaLang.IsObject::{
  as_object,
}

///|
let m_leading_margin_span_leading_margin_span2__leading_margin_line_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LeadingMarginSpan$LeadingMarginSpan2", b"getLeadingMarginLineCount",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan.LeadingMarginSpan2#getLeadingMarginLineCount()>
pub fn LeadingMarginSpan_LeadingMarginSpan2::leading_margin_line_count(
  self : LeadingMarginSpan_LeadingMarginSpan2,
) -> Int32 {
  let value = m_leading_margin_span_leading_margin_span2__leading_margin_line_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LeadingMarginSpan_LeadingMarginSpan2::cast(
  obj : T,
) -> LeadingMarginSpan_LeadingMarginSpan2? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan#getLeadingMargin(boolean)>
pub fn LeadingMarginSpan_LeadingMarginSpan2::get_leading_margin(
  self : LeadingMarginSpan_LeadingMarginSpan2,
  arg0 : Bool,
) -> Int32 {
  self.as_leading_margin_span().get_leading_margin(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan#drawLeadingMargin(android.graphics.Canvas,%20android.graphics.Paint,%20int,%20int,%20int,%20int,%20int,%20java.lang.CharSequence,%20int,%20int,%20boolean,%20android.text.Layout)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsPaint,
  T7 : @JavaLang.ToCharSequence,
  T11 : @AndroidText.IsLayout,
] LeadingMarginSpan_LeadingMarginSpan2::draw_leading_margin(
  self : LeadingMarginSpan_LeadingMarginSpan2,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
  arg3 : Int32,
  arg4 : Int32,
  arg5 : Int32,
  arg6 : Int32,
  arg7 : T7,
  arg8 : Int32,
  arg9 : Int32,
  arg10 : Bool,
  arg11 : T11,
) -> Unit {
  self
  .as_leading_margin_span()
  .draw_leading_margin(
    arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11,
  )
}

///|
/// Proxy implementing `android.text.style.LeadingMarginSpan$LeadingMarginSpan2`.
pub fn LeadingMarginSpan_LeadingMarginSpan2::implement(
  leading_margin_line_count? : () -> Int32 raise?,
  get_leading_margin? : (Bool) -> Int32 raise?,
  draw_leading_margin? : (
    @AndroidGraphics.Canvas?,
    @AndroidGraphics.Paint?,
    Int32,
    Int32,
    Int32,
    Int32,
    Int32,
    @JavaLang.CharSequence?,
    Int32,
    Int32,
    Bool,
    @AndroidText.Layout?,
  ) -> Unit raise?,
) -> LeadingMarginSpan_LeadingMarginSpan2 raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/text/style/LeadingMarginSpan$LeadingMarginSpan2"],
    (__sig, __args) => {
      if __sig == "getLeadingMarginLineCount()I" {
        match leading_margin_line_count {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "getLeadingMargin(Z)I" && __args.length() >= 1 {
        match get_leading_margin {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_bool(__args[0])
            Some(@JniRuntime.box_int(__cb(__a0)))
          }
        }
      } else if __sig ==
        "drawLeadingMargin(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;IIZLandroid/text/Layout;)V" &&
        __args.length() >= 12 {
        match draw_leading_margin {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidGraphics.Canvas? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidGraphics.Canvas::from_jobject(obj))
            }
            let __a1 : @AndroidGraphics.Paint? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidGraphics.Paint::from_jobject(obj))
            }
            let __a2 = @JniRuntime.unbox_int(__args[2])
            let __a3 = @JniRuntime.unbox_int(__args[3])
            let __a4 = @JniRuntime.unbox_int(__args[4])
            let __a5 = @JniRuntime.unbox_int(__args[5])
            let __a6 = @JniRuntime.unbox_int(__args[6])
            let __a7 : @JavaLang.CharSequence? = match __args[7] {
              None => None
              Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
            }
            let __a8 = @JniRuntime.unbox_int(__args[8])
            let __a9 = @JniRuntime.unbox_int(__args[9])
            let __a10 = @JniRuntime.unbox_bool(__args[10])
            let __a11 : @AndroidText.Layout? = match __args[11] {
              None => None
              Some(obj) => Some(@AndroidText.Layout::from_jobject(obj))
            }
            __cb(
              __a0, __a1, __a2, __a3, __a4, __a5, __a6, __a7, __a8, __a9, __a10,
              __a11,
            )
            None
          }
        }
      } else {
        None
      }
    },
  )
  LeadingMarginSpan_LeadingMarginSpan2::from_jobject(__proxy)
}
