///|
/// Docs: <https://developer.android.com/reference/android/text/style/LineHeightSpan>
/// java: android.text.style.LineHeightSpan
pub struct LineHeightSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LineHeightSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LineHeightSpan with fn from_jobject(obj) {
  LineHeightSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for LineHeightSpan with fn static_class_name() {
  Some(b"android/text/style/LineHeightSpan")
}

///|
pub impl Eq for LineHeightSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LineHeightSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LineHeightSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LineHeightSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LineHeightSpan with Eq::{equal, not_equal}

///|
pub extend LineHeightSpan with Hash::{hash_combine, hash}

///|
pub extend LineHeightSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for LineHeightSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LineHeightSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LineHeightSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsLineHeightSpan {
  fn as_line_height_span(Self) -> LineHeightSpan
}

///|
pub impl IsLineHeightSpan for LineHeightSpan with fn as_line_height_span(self) {
  self
}

///|
pub extend LineHeightSpan with IsLineHeightSpan::{as_line_height_span}

///|
pub impl IsParagraphStyle for LineHeightSpan with fn as_paragraph_style(self) {
  ParagraphStyle::from_jobject(self.0)
}

///|
pub extend LineHeightSpan with IsParagraphStyle::{as_paragraph_style}

///|
pub impl IsWrapTogetherSpan for LineHeightSpan with fn as_wrap_together_span(
  self,
) {
  WrapTogetherSpan::from_jobject(self.0)
}

///|
pub extend LineHeightSpan with IsWrapTogetherSpan::{as_wrap_together_span}

///|
pub impl @JavaLang.IsObject for LineHeightSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LineHeightSpan with @JavaLang.IsObject::{as_object}

///|
let m_line_height_span__choose_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LineHeightSpan", b"chooseHeight", b"(Ljava/lang/CharSequence;IIIILandroid/graphics/Paint$FontMetricsInt;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LineHeightSpan#chooseHeight(java.lang.CharSequence,%20int,%20int,%20int,%20int,%20android.graphics.Paint.FontMetricsInt)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T5 : @AndroidGraphics.IsPaint_FontMetricsInt,
] LineHeightSpan::choose_height(
  self : LineHeightSpan,
  arg0 : T0,
  arg1 : Int32,
  arg2 : Int32,
  arg3 : Int32,
  arg4 : Int32,
  arg5 : T5,
) -> Unit {
  let args = m_line_height_span__choose_height.borrow_args(6)
  let held0 = arg0.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  args.set_i32(3, arg3)
  args.set_i32(4, arg4)
  let held5 = arg5.as_paint_font_metrics_int().as_jobject()
  args.set_obj(5, held5)
  m_line_height_span__choose_height.invoke_void(self.0, args)
  m_line_height_span__choose_height.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
}

///|
pub fn[T : @JniRuntime.JavaObject] LineHeightSpan::cast(
  obj : T,
) -> LineHeightSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.text.style.LineHeightSpan.chooseHeight`.
pub fn LineHeightSpan::implement(
  choose_height : (
    @JavaLang.CharSequence?,
    Int32,
    Int32,
    Int32,
    Int32,
    @AndroidGraphics.Paint_FontMetricsInt?,
  ) -> Unit raise?,
) -> LineHeightSpan raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/text/style/LineHeightSpan"],
    (__sig, __args) => {
      if __sig ==
        "chooseHeight(Ljava/lang/CharSequence;IIIILandroid/graphics/Paint$FontMetricsInt;)V" &&
        __args.length() >= 6 {
        let __a0 : @JavaLang.CharSequence? = match __args[0] {
          None => None
          Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        let __a3 = @JniRuntime.unbox_int(__args[3])
        let __a4 = @JniRuntime.unbox_int(__args[4])
        let __a5 : @AndroidGraphics.Paint_FontMetricsInt? = match __args[5] {
          None => None
          Some(obj) =>
            Some(@AndroidGraphics.Paint_FontMetricsInt::from_jobject(obj))
        }
        choose_height(__a0, __a1, __a2, __a3, __a4, __a5)
        None
      } else {
        None
      }
    },
  )
  LineHeightSpan::from_jobject(__proxy)
}
