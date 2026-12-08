///|
/// Docs: <https://developer.android.com/reference/android/text/style/IconMarginSpan>
/// java: android.text.style.IconMarginSpan
pub struct IconMarginSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IconMarginSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IconMarginSpan with fn from_jobject(obj) {
  IconMarginSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for IconMarginSpan with fn static_class_name() {
  Some(b"android/text/style/IconMarginSpan")
}

///|
pub impl Eq for IconMarginSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IconMarginSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IconMarginSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IconMarginSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IconMarginSpan with Eq::{equal, not_equal}

///|
pub extend IconMarginSpan with Hash::{hash_combine, hash}

///|
pub extend IconMarginSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for IconMarginSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IconMarginSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IconMarginSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsIconMarginSpan {
  fn as_icon_margin_span(Self) -> IconMarginSpan
}

///|
pub impl IsIconMarginSpan for IconMarginSpan with fn as_icon_margin_span(self) {
  self
}

///|
pub extend IconMarginSpan with IsIconMarginSpan::{as_icon_margin_span}

///|
pub impl IsLeadingMarginSpan for IconMarginSpan with fn as_leading_margin_span(
  self,
) {
  LeadingMarginSpan::from_jobject(self.0)
}

///|
pub extend IconMarginSpan with IsLeadingMarginSpan::{as_leading_margin_span}

///|
pub impl IsLineHeightSpan for IconMarginSpan with fn as_line_height_span(self) {
  LineHeightSpan::from_jobject(self.0)
}

///|
pub extend IconMarginSpan with IsLineHeightSpan::{as_line_height_span}

///|
pub impl IsParagraphStyle for IconMarginSpan with fn as_paragraph_style(self) {
  ParagraphStyle::from_jobject(self.0)
}

///|
pub extend IconMarginSpan with IsParagraphStyle::{as_paragraph_style}

///|
pub impl IsWrapTogetherSpan for IconMarginSpan with fn as_wrap_together_span(
  self,
) {
  WrapTogetherSpan::from_jobject(self.0)
}

///|
pub extend IconMarginSpan with IsWrapTogetherSpan::{as_wrap_together_span}

///|
pub impl @JavaLang.IsObject for IconMarginSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IconMarginSpan with @JavaLang.IsObject::{as_object}

///|
let m_icon_margin_span__bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/IconMarginSpan", b"getBitmap", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/IconMarginSpan#getBitmap()>
pub fn IconMarginSpan::bitmap(
  self : IconMarginSpan,
) -> @AndroidGraphics.Bitmap raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_icon_margin_span__bitmap.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Bitmap::from_jobject(obj)
  }
}

///|
pub fn IconMarginSpan::bitmap_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_icon_margin_span__choose_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/IconMarginSpan", b"chooseHeight", b"(Ljava/lang/CharSequence;IIIILandroid/graphics/Paint$FontMetricsInt;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/IconMarginSpan#chooseHeight(java.lang.CharSequence,%20int,%20int,%20int,%20int,%20android.graphics.Paint.FontMetricsInt)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T5 : @AndroidGraphics.IsPaint_FontMetricsInt,
] IconMarginSpan::choose_height(
  self : IconMarginSpan,
  text : T0,
  start : Int32,
  end : Int32,
  istartv : Int32,
  v : Int32,
  fm : T5,
) -> Unit {
  let args = m_icon_margin_span__choose_height.borrow_args(6)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_i32(3, istartv)
  args.set_i32(4, v)
  let held5 = fm.as_paint_font_metrics_int().as_jobject()
  args.set_obj(5, held5)
  m_icon_margin_span__choose_height.invoke_void(self.0, args)
  m_icon_margin_span__choose_height.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
}

///|
let m_icon_margin_span__draw_leading_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/IconMarginSpan", b"drawLeadingMargin", b"(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;IIZLandroid/text/Layout;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/IconMarginSpan#drawLeadingMargin(android.graphics.Canvas,%20android.graphics.Paint,%20int,%20int,%20int,%20int,%20int,%20java.lang.CharSequence,%20int,%20int,%20boolean,%20android.text.Layout)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsPaint,
  T7 : @JavaLang.ToCharSequence,
  T11 : @AndroidText.IsLayout,
] IconMarginSpan::draw_leading_margin(
  self : IconMarginSpan,
  c : T0,
  p : T1,
  x : Int32,
  dir : Int32,
  top : Int32,
  baseline : Int32,
  bottom : Int32,
  text : T7,
  start : Int32,
  end : Int32,
  first : Bool,
  layout : T11,
) -> Unit {
  let args = m_icon_margin_span__draw_leading_margin.borrow_args(12)
  let held0 = c.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, x)
  args.set_i32(3, dir)
  args.set_i32(4, top)
  args.set_i32(5, baseline)
  args.set_i32(6, bottom)
  let held7 = text.to_char_sequence()
  args.set_obj(7, held7)
  args.set_i32(8, start)
  args.set_i32(9, end)
  args.set_bool(10, first)
  let held11 = layout.as_layout().as_jobject()
  args.set_obj(11, held11)
  m_icon_margin_span__draw_leading_margin.invoke_void(self.0, args)
  m_icon_margin_span__draw_leading_margin.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held11)
}

///|
let m_icon_margin_span__get_leading_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/IconMarginSpan", b"getLeadingMargin", b"(Z)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/IconMarginSpan#getLeadingMargin(boolean)>
pub fn IconMarginSpan::get_leading_margin(
  self : IconMarginSpan,
  first : Bool,
) -> Int32 {
  let args = m_icon_margin_span__get_leading_margin.borrow_args(1)
  args.set_bool(0, first)
  let value = m_icon_margin_span__get_leading_margin.invoke_i32(self.0, args)
  m_icon_margin_span__get_leading_margin.release_args()
  value
}

///|
let m_icon_margin_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/IconMarginSpan", b"<init>", b"(Landroid/graphics/Bitmap;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/IconMarginSpan#IconMarginSpan(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] IconMarginSpan::new(
  bitmap : T,
) -> IconMarginSpan {
  let made = m_icon_margin_span__new.invoke_new_obj(
    bitmap.as_bitmap().as_jobject(),
  )
  match made {
    Some(obj) => IconMarginSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IconMarginSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_icon_margin_span__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/IconMarginSpan", b"<init>", b"(Landroid/graphics/Bitmap;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/IconMarginSpan#IconMarginSpan(android.graphics.Bitmap,%20int)>
pub fn[T : @AndroidGraphics.IsBitmap] IconMarginSpan::new_int(
  bitmap : T,
  pad : Int32,
) -> IconMarginSpan {
  let args = m_icon_margin_span__new_int.borrow_args(2)
  let held0 = bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pad)
  let made = m_icon_margin_span__new_int.invoke_new(args)
  m_icon_margin_span__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => IconMarginSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IconMarginSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_icon_margin_span__padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/IconMarginSpan", b"getPadding", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/IconMarginSpan#getPadding()>
pub fn IconMarginSpan::padding(
  self : IconMarginSpan,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_icon_margin_span__padding.invoke_i32_0(self.0)
  value
}

///|
pub fn IconMarginSpan::padding_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_icon_margin_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/IconMarginSpan", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/IconMarginSpan#toString()>
pub fn IconMarginSpan::to_string_(self : IconMarginSpan) -> String? {
  let value = m_icon_margin_span__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] IconMarginSpan::cast(
  obj : T,
) -> IconMarginSpan? {
  @JniRuntime.cast(obj.as_jobject())
}
