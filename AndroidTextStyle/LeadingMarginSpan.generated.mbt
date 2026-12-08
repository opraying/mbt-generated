///|
/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan>
/// java: android.text.style.LeadingMarginSpan
pub struct LeadingMarginSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LeadingMarginSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LeadingMarginSpan with fn from_jobject(obj) {
  LeadingMarginSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for LeadingMarginSpan with fn static_class_name() {
  Some(b"android/text/style/LeadingMarginSpan")
}

///|
pub impl Eq for LeadingMarginSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LeadingMarginSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LeadingMarginSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LeadingMarginSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LeadingMarginSpan with Eq::{equal, not_equal}

///|
pub extend LeadingMarginSpan with Hash::{hash_combine, hash}

///|
pub extend LeadingMarginSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for LeadingMarginSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LeadingMarginSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LeadingMarginSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsLeadingMarginSpan {
  fn as_leading_margin_span(Self) -> LeadingMarginSpan
}

///|
pub impl IsLeadingMarginSpan for LeadingMarginSpan with fn as_leading_margin_span(
  self,
) {
  self
}

///|
pub extend LeadingMarginSpan with IsLeadingMarginSpan::{as_leading_margin_span}

///|
pub impl IsParagraphStyle for LeadingMarginSpan with fn as_paragraph_style(self) {
  ParagraphStyle::from_jobject(self.0)
}

///|
pub extend LeadingMarginSpan with IsParagraphStyle::{as_paragraph_style}

///|
pub impl @JavaLang.IsObject for LeadingMarginSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LeadingMarginSpan with @JavaLang.IsObject::{as_object}

///|
let m_leading_margin_span__draw_leading_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LeadingMarginSpan", b"drawLeadingMargin", b"(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;IIZLandroid/text/Layout;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan#drawLeadingMargin(android.graphics.Canvas,%20android.graphics.Paint,%20int,%20int,%20int,%20int,%20int,%20java.lang.CharSequence,%20int,%20int,%20boolean,%20android.text.Layout)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsPaint,
  T7 : @JavaLang.ToCharSequence,
  T11 : @AndroidText.IsLayout,
] LeadingMarginSpan::draw_leading_margin(
  self : LeadingMarginSpan,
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
  let args = m_leading_margin_span__draw_leading_margin.borrow_args(12)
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
  args.set_bool(10, arg10)
  let held11 = arg11.as_layout().as_jobject()
  args.set_obj(11, held11)
  m_leading_margin_span__draw_leading_margin.invoke_void(self.0, args)
  m_leading_margin_span__draw_leading_margin.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held11)
}

///|
let m_leading_margin_span__get_leading_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/LeadingMarginSpan", b"getLeadingMargin", b"(Z)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/LeadingMarginSpan#getLeadingMargin(boolean)>
pub fn LeadingMarginSpan::get_leading_margin(
  self : LeadingMarginSpan,
  arg0 : Bool,
) -> Int32 {
  let args = m_leading_margin_span__get_leading_margin.borrow_args(1)
  args.set_bool(0, arg0)
  let value = m_leading_margin_span__get_leading_margin.invoke_i32(self.0, args)
  m_leading_margin_span__get_leading_margin.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LeadingMarginSpan::cast(
  obj : T,
) -> LeadingMarginSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.text.style.LeadingMarginSpan`.
pub fn LeadingMarginSpan::implement(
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
) -> LeadingMarginSpan raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/text/style/LeadingMarginSpan"],
    (__sig, __args) => {
      if __sig == "getLeadingMargin(Z)I" && __args.length() >= 1 {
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
  LeadingMarginSpan::from_jobject(__proxy)
}
