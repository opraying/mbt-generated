///|
/// Docs: <https://developer.android.com/reference/android/text/style/DynamicDrawableSpan>
/// java: android.text.style.DynamicDrawableSpan
pub struct DynamicDrawableSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicDrawableSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicDrawableSpan with fn from_jobject(
  obj,
) {
  DynamicDrawableSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicDrawableSpan with fn static_class_name() {
  Some(b"android/text/style/DynamicDrawableSpan")
}

///|
pub impl Eq for DynamicDrawableSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicDrawableSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicDrawableSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicDrawableSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicDrawableSpan with Eq::{equal, not_equal}

///|
pub extend DynamicDrawableSpan with Hash::{hash_combine, hash}

///|
pub extend DynamicDrawableSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicDrawableSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicDrawableSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicDrawableSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicDrawableSpan {
  fn as_dynamic_drawable_span(Self) -> DynamicDrawableSpan
}

///|
pub impl IsDynamicDrawableSpan for DynamicDrawableSpan with fn as_dynamic_drawable_span(
  self,
) {
  self
}

///|
pub extend DynamicDrawableSpan with IsDynamicDrawableSpan::{
  as_dynamic_drawable_span,
}

///|
pub impl IsCharacterStyle for DynamicDrawableSpan with fn as_character_style(
  self,
) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend DynamicDrawableSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsMetricAffectingSpan for DynamicDrawableSpan with fn as_metric_affecting_span(
  self,
) {
  MetricAffectingSpan::from_jobject(self.0)
}

///|
pub extend DynamicDrawableSpan with IsMetricAffectingSpan::{
  as_metric_affecting_span,
}

///|
pub impl IsReplacementSpan for DynamicDrawableSpan with fn as_replacement_span(
  self,
) {
  ReplacementSpan::from_jobject(self.0)
}

///|
pub extend DynamicDrawableSpan with IsReplacementSpan::{as_replacement_span}

///|
pub impl IsUpdateAppearance for DynamicDrawableSpan with fn as_update_appearance(
  self,
) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend DynamicDrawableSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl IsUpdateLayout for DynamicDrawableSpan with fn as_update_layout(self) {
  UpdateLayout::from_jobject(self.0)
}

///|
pub extend DynamicDrawableSpan with IsUpdateLayout::{as_update_layout}

///|
pub impl @JavaLang.IsObject for DynamicDrawableSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicDrawableSpan with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/DynamicDrawableSpan#ALIGN_BASELINE>
pub const DynamicDrawableSpan_ALIGN_BASELINE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/text/style/DynamicDrawableSpan#ALIGN_BOTTOM>
pub const DynamicDrawableSpan_ALIGN_BOTTOM : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/text/style/DynamicDrawableSpan#ALIGN_CENTER>
pub const DynamicDrawableSpan_ALIGN_CENTER : Int32 = 2

///|
let f_dynamic_drawable_span__m_vertical_alignment : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/style/DynamicDrawableSpan", b"mVerticalAlignment", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/DynamicDrawableSpan#mVerticalAlignment>
pub fn DynamicDrawableSpan::get_m_vertical_alignment(
  self : DynamicDrawableSpan,
) -> Int32 {
  f_dynamic_drawable_span__m_vertical_alignment.get_i32(self.0)
}

///|
let m_dynamic_drawable_span__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/DynamicDrawableSpan", b"draw", b"(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIFIIILandroid/graphics/Paint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/DynamicDrawableSpan#draw(android.graphics.Canvas,%20java.lang.CharSequence,%20int,%20int,%20float,%20int,%20int,%20int,%20android.graphics.Paint)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @JavaLang.ToCharSequence,
  T8 : @AndroidGraphics.IsPaint,
] DynamicDrawableSpan::draw(
  self : DynamicDrawableSpan,
  canvas : T0,
  text : T1,
  start : Int32,
  end : Int32,
  x : Float,
  top : Int32,
  y : Int32,
  bottom : Int32,
  paint : T8,
) -> Unit {
  let args = m_dynamic_drawable_span__draw.borrow_args(9)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = text.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, start)
  args.set_i32(3, end)
  args.set_f32(4, x)
  args.set_i32(5, top)
  args.set_i32(6, y)
  args.set_i32(7, bottom)
  let held8 = paint.as_paint().as_jobject()
  args.set_obj(8, held8)
  m_dynamic_drawable_span__draw.invoke_void(self.0, args)
  m_dynamic_drawable_span__draw.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held8)
}

///|
let m_dynamic_drawable_span__drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/DynamicDrawableSpan", b"getDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/DynamicDrawableSpan#getDrawable()>
pub fn DynamicDrawableSpan::drawable(
  self : DynamicDrawableSpan,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_dynamic_drawable_span__drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_dynamic_drawable_span__get_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/DynamicDrawableSpan", b"getSize", b"(Landroid/graphics/Paint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/DynamicDrawableSpan#getSize(android.graphics.Paint,%20java.lang.CharSequence,%20int,%20int,%20android.graphics.Paint.FontMetricsInt)>
pub fn[
  T0 : @AndroidGraphics.IsPaint,
  T1 : @JavaLang.ToCharSequence,
  T4 : @AndroidGraphics.IsPaint_FontMetricsInt,
] DynamicDrawableSpan::get_size(
  self : DynamicDrawableSpan,
  paint : T0,
  text : T1,
  start : Int32,
  end : Int32,
  fm : T4?,
) -> Int32 {
  let args = m_dynamic_drawable_span__get_size.borrow_args(5)
  let held0 = paint.as_paint().as_jobject()
  args.set_obj(0, held0)
  let held1 = text.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, start)
  args.set_i32(3, end)
  let held4 = match fm {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint_font_metrics_int().as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_dynamic_drawable_span__get_size.invoke_i32(self.0, args)
  m_dynamic_drawable_span__get_size.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_dynamic_drawable_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/DynamicDrawableSpan", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/DynamicDrawableSpan#DynamicDrawableSpan()>
pub fn DynamicDrawableSpan::new() -> DynamicDrawableSpan {
  let made = m_dynamic_drawable_span__new.invoke_new_0()
  match made {
    Some(obj) => DynamicDrawableSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicDrawableSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dynamic_drawable_span__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/DynamicDrawableSpan", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/DynamicDrawableSpan#DynamicDrawableSpan(int)>
pub fn DynamicDrawableSpan::new_int(
  vertical_alignment : Int32,
) -> DynamicDrawableSpan {
  let made = m_dynamic_drawable_span__new_int.invoke_new_i32(vertical_alignment)
  match made {
    Some(obj) => DynamicDrawableSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicDrawableSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dynamic_drawable_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/DynamicDrawableSpan", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/DynamicDrawableSpan#toString()>
pub fn DynamicDrawableSpan::to_string_(self : DynamicDrawableSpan) -> String? {
  let value = m_dynamic_drawable_span__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_dynamic_drawable_span__vertical_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/DynamicDrawableSpan", b"getVerticalAlignment", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/DynamicDrawableSpan#getVerticalAlignment()>
pub fn DynamicDrawableSpan::vertical_alignment(
  self : DynamicDrawableSpan,
) -> Int32 {
  let value = m_dynamic_drawable_span__vertical_alignment.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicDrawableSpan::cast(
  obj : T,
) -> DynamicDrawableSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/ReplacementSpan#getContentDescription()>
pub fn DynamicDrawableSpan::content_description(
  self : DynamicDrawableSpan,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_replacement_span().content_description()
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/ReplacementSpan#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DynamicDrawableSpan::set_content_description(
  self : DynamicDrawableSpan,
  content_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_replacement_span().set_content_description(content_description)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ReplacementSpan#updateMeasureState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] DynamicDrawableSpan::update_measure_state(
  self : DynamicDrawableSpan,
  p : T,
) -> Unit {
  self.as_replacement_span().update_measure_state(p)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ReplacementSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] DynamicDrawableSpan::update_draw_state(
  self : DynamicDrawableSpan,
  ds : T,
) -> Unit {
  self.as_replacement_span().update_draw_state(ds)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MetricAffectingSpan#getUnderlying()>
pub fn DynamicDrawableSpan::underlying(
  self : DynamicDrawableSpan,
) -> MetricAffectingSpan? {
  self.as_metric_affecting_span().underlying()
}
