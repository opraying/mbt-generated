///|
/// Docs: <https://developer.android.com/reference/android/text/style/LineBackgroundSpan>
/// java: android.text.style.LineBackgroundSpan
pub struct LineBackgroundSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LineBackgroundSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LineBackgroundSpan with fn from_jobject(obj) {
  LineBackgroundSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for LineBackgroundSpan with fn static_class_name() {
  Some(b"android/text/style/LineBackgroundSpan")
}

///|
pub impl Eq for LineBackgroundSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LineBackgroundSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LineBackgroundSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LineBackgroundSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LineBackgroundSpan with Eq::{equal, not_equal}

///|
pub extend LineBackgroundSpan with Hash::{hash_combine, hash}

///|
pub extend LineBackgroundSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for LineBackgroundSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LineBackgroundSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LineBackgroundSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsLineBackgroundSpan {
  fn as_line_background_span(Self) -> LineBackgroundSpan
}

///|
pub impl IsLineBackgroundSpan for LineBackgroundSpan with fn as_line_background_span(
  self,
) {
  self
}

///|
pub extend LineBackgroundSpan with IsLineBackgroundSpan::{
  as_line_background_span,
}

///|
pub impl IsParagraphStyle for LineBackgroundSpan with fn as_paragraph_style(
  self,
) {
  ParagraphStyle::from_jobject(self.0)
}

///|
pub extend LineBackgroundSpan with IsParagraphStyle::{as_paragraph_style}

///|
pub impl @JavaLang.IsObject for LineBackgroundSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LineBackgroundSpan with @JavaLang.IsObject::{as_object}

///|
let m_line_background_span__draw_background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LineBackgroundSpan", b"drawBackground", b"(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;III)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LineBackgroundSpan#drawBackground(android.graphics.Canvas,%20android.graphics.Paint,%20int,%20int,%20int,%20int,%20int,%20java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsPaint,
  T7 : @JavaLang.ToCharSequence,
] LineBackgroundSpan::draw_background(
  self : LineBackgroundSpan,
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
  arg10 : Int32,
) -> Unit {
  let args = m_line_background_span__draw_background.borrow_args(11)
  let held0 = arg0.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, arg2)
  args.set_i32(3, arg3)
  args.set_i32(4, arg4)
  args.set_i32(5, arg5)
  args.set_i32(6, arg6)
  let held7 = arg7.to_char_sequence()
  args.set_obj(7, held7)
  args.set_i32(8, arg8)
  args.set_i32(9, arg9)
  args.set_i32(10, arg10)
  m_line_background_span__draw_background.invoke_void(self.0, args)
  m_line_background_span__draw_background.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held7)
}

///|
pub fn[T : @JniRuntime.JavaObject] LineBackgroundSpan::cast(
  obj : T,
) -> LineBackgroundSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.text.style.LineBackgroundSpan.drawBackground`.
pub fn LineBackgroundSpan::implement(
  draw_background : (
    @AndroidGraphics.Canvas,
    @AndroidGraphics.Paint,
    Int32,
    Int32,
    Int32,
    Int32,
    Int32,
    @JavaLang.CharSequence,
    Int32,
    Int32,
    Int32,
  ) -> Unit raise?,
) -> LineBackgroundSpan raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/text/style/LineBackgroundSpan"],
    (__sig, __args) => {
      if __sig ==
        "drawBackground(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;III)V" &&
        __args.length() >= 11 {
        let __a0 : @AndroidGraphics.Canvas = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @AndroidGraphics.Canvas::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidGraphics.Canvas::from_jobject(obj)
        }
        let __a1 : @AndroidGraphics.Paint = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            @AndroidGraphics.Paint::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidGraphics.Paint::from_jobject(obj)
        }
        let __a2 = @JniRuntime.unbox_int(__args[2])
        let __a3 = @JniRuntime.unbox_int(__args[3])
        let __a4 = @JniRuntime.unbox_int(__args[4])
        let __a5 = @JniRuntime.unbox_int(__args[5])
        let __a6 = @JniRuntime.unbox_int(__args[6])
        let __a7 : @JavaLang.CharSequence = match __args[7] {
          None => {
            @JniRuntime.abort_null()
            @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
        }
        let __a8 = @JniRuntime.unbox_int(__args[8])
        let __a9 = @JniRuntime.unbox_int(__args[9])
        let __a10 = @JniRuntime.unbox_int(__args[10])
        draw_background(
          __a0, __a1, __a2, __a3, __a4, __a5, __a6, __a7, __a8, __a9, __a10,
        )
        None
      } else {
        None
      }
    },
  )
  LineBackgroundSpan::from_jobject(__proxy)
}
