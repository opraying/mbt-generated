///|
/// Docs: <https://developer.android.com/reference/android/text/style/LineHeightSpan.WithDensity>
/// java: android.text.style.LineHeightSpan$WithDensity
pub struct LineHeightSpan_WithDensity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LineHeightSpan_WithDensity with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LineHeightSpan_WithDensity with fn from_jobject(
  obj,
) {
  LineHeightSpan_WithDensity(obj)
}

///|
pub impl @JniRuntime.JavaObject for LineHeightSpan_WithDensity with fn static_class_name() {
  Some(b"android/text/style/LineHeightSpan$WithDensity")
}

///|
pub impl Eq for LineHeightSpan_WithDensity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LineHeightSpan_WithDensity with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LineHeightSpan_WithDensity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LineHeightSpan_WithDensity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LineHeightSpan_WithDensity with Eq::{equal, not_equal}

///|
pub extend LineHeightSpan_WithDensity with Hash::{hash_combine, hash}

///|
pub extend LineHeightSpan_WithDensity with Show::{output, to_string}

///|
pub impl @debug.Debug for LineHeightSpan_WithDensity with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LineHeightSpan_WithDensity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LineHeightSpan_WithDensity with @debug.Debug::{to_repr}

///|
pub(open) trait IsLineHeightSpan_WithDensity {
  fn as_line_height_span_with_density(Self) -> LineHeightSpan_WithDensity
}

///|
pub impl IsLineHeightSpan_WithDensity for LineHeightSpan_WithDensity with fn as_line_height_span_with_density(
  self,
) {
  self
}

///|
pub extend LineHeightSpan_WithDensity with IsLineHeightSpan_WithDensity::{
  as_line_height_span_with_density,
}

///|
pub impl IsLineHeightSpan for LineHeightSpan_WithDensity with fn as_line_height_span(
  self,
) {
  LineHeightSpan::from_jobject(self.0)
}

///|
pub extend LineHeightSpan_WithDensity with IsLineHeightSpan::{
  as_line_height_span,
}

///|
pub impl IsParagraphStyle for LineHeightSpan_WithDensity with fn as_paragraph_style(
  self,
) {
  ParagraphStyle::from_jobject(self.0)
}

///|
pub extend LineHeightSpan_WithDensity with IsParagraphStyle::{
  as_paragraph_style,
}

///|
pub impl IsWrapTogetherSpan for LineHeightSpan_WithDensity with fn as_wrap_together_span(
  self,
) {
  WrapTogetherSpan::from_jobject(self.0)
}

///|
pub extend LineHeightSpan_WithDensity with IsWrapTogetherSpan::{
  as_wrap_together_span,
}

///|
pub impl @JavaLang.IsObject for LineHeightSpan_WithDensity with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LineHeightSpan_WithDensity with @JavaLang.IsObject::{as_object}

///|
let m_line_height_span_with_density__choose_height_text_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LineHeightSpan$WithDensity", b"chooseHeight", b"(Ljava/lang/CharSequence;IIIILandroid/graphics/Paint$FontMetricsInt;Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LineHeightSpan.WithDensity#chooseHeight(java.lang.CharSequence,%20int,%20int,%20int,%20int,%20android.graphics.Paint.FontMetricsInt,%20android.text.TextPaint)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T5 : @AndroidGraphics.IsPaint_FontMetricsInt,
  T6 : @AndroidText.IsTextPaint,
] LineHeightSpan_WithDensity::choose_height_text_paint(
  self : LineHeightSpan_WithDensity,
  arg0 : T0,
  arg1 : Int32,
  arg2 : Int32,
  arg3 : Int32,
  arg4 : Int32,
  arg5 : T5,
  arg6 : T6,
) -> Unit {
  let args = m_line_height_span_with_density__choose_height_text_paint.borrow_args(
    7,
  )
  let held0 = arg0.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  args.set_i32(3, arg3)
  args.set_i32(4, arg4)
  let held5 = arg5.as_paint_font_metrics_int().as_jobject()
  args.set_obj(5, held5)
  let held6 = arg6.as_text_paint().as_jobject()
  args.set_obj(6, held6)
  m_line_height_span_with_density__choose_height_text_paint.invoke_void(
    self.0,
    args,
  )
  m_line_height_span_with_density__choose_height_text_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
}

///|
pub fn[T : @JniRuntime.JavaObject] LineHeightSpan_WithDensity::cast(
  obj : T,
) -> LineHeightSpan_WithDensity? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LineHeightSpan#chooseHeight(java.lang.CharSequence,%20int,%20int,%20int,%20int,%20android.graphics.Paint.FontMetricsInt)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T5 : @AndroidGraphics.IsPaint_FontMetricsInt,
] LineHeightSpan_WithDensity::choose_height(
  self : LineHeightSpan_WithDensity,
  arg0 : T0,
  arg1 : Int32,
  arg2 : Int32,
  arg3 : Int32,
  arg4 : Int32,
  arg5 : T5,
) -> Unit {
  self.as_line_height_span().choose_height(arg0, arg1, arg2, arg3, arg4, arg5)
}

///|
/// Proxy implementing `android.text.style.LineHeightSpan$WithDensity`.
pub fn LineHeightSpan_WithDensity::implement(
  choose_height_text_paint? : (
    @JavaLang.CharSequence?,
    Int32,
    Int32,
    Int32,
    Int32,
    @AndroidGraphics.Paint_FontMetricsInt?,
    @AndroidText.TextPaint?,
  ) -> Unit raise?,
  choose_height? : (
    @JavaLang.CharSequence?,
    Int32,
    Int32,
    Int32,
    Int32,
    @AndroidGraphics.Paint_FontMetricsInt?,
  ) -> Unit raise?,
) -> LineHeightSpan_WithDensity raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/text/style/LineHeightSpan$WithDensity"],
    (__sig, __args) => {
      if __sig ==
        "chooseHeight(Ljava/lang/CharSequence;IIIILandroid/graphics/Paint$FontMetricsInt;Landroid/text/TextPaint;)V" &&
        __args.length() >= 7 {
        match choose_height_text_paint {
          None => None
          Some(__cb) => {
            let __a0 : @JavaLang.CharSequence? = match __args[0] {
              None => None
              Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            let __a3 = @JniRuntime.unbox_int(__args[3])
            let __a4 = @JniRuntime.unbox_int(__args[4])
            let __a5 : @AndroidGraphics.Paint_FontMetricsInt? = match
              __args[5] {
              None => None
              Some(obj) =>
                Some(@AndroidGraphics.Paint_FontMetricsInt::from_jobject(obj))
            }
            let __a6 : @AndroidText.TextPaint? = match __args[6] {
              None => None
              Some(obj) => Some(@AndroidText.TextPaint::from_jobject(obj))
            }
            __cb(__a0, __a1, __a2, __a3, __a4, __a5, __a6)
            None
          }
        }
      } else if __sig ==
        "chooseHeight(Ljava/lang/CharSequence;IIIILandroid/graphics/Paint$FontMetricsInt;)V" &&
        __args.length() >= 6 {
        match choose_height {
          None => None
          Some(__cb) => {
            let __a0 : @JavaLang.CharSequence? = match __args[0] {
              None => None
              Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            let __a3 = @JniRuntime.unbox_int(__args[3])
            let __a4 = @JniRuntime.unbox_int(__args[4])
            let __a5 : @AndroidGraphics.Paint_FontMetricsInt? = match
              __args[5] {
              None => None
              Some(obj) =>
                Some(@AndroidGraphics.Paint_FontMetricsInt::from_jobject(obj))
            }
            __cb(__a0, __a1, __a2, __a3, __a4, __a5)
            None
          }
        }
      } else {
        None
      }
    },
  )
  LineHeightSpan_WithDensity::from_jobject(__proxy)
}
