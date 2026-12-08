///|
/// Docs: <https://developer.android.com/reference/android/text/style/ReplacementSpan>
/// java: android.text.style.ReplacementSpan
pub struct ReplacementSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ReplacementSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ReplacementSpan with fn from_jobject(obj) {
  ReplacementSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for ReplacementSpan with fn static_class_name() {
  Some(b"android/text/style/ReplacementSpan")
}

///|
pub impl Eq for ReplacementSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ReplacementSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ReplacementSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ReplacementSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ReplacementSpan with Eq::{equal, not_equal}

///|
pub extend ReplacementSpan with Hash::{hash_combine, hash}

///|
pub extend ReplacementSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for ReplacementSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ReplacementSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ReplacementSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsReplacementSpan {
  fn as_replacement_span(Self) -> ReplacementSpan
}

///|
pub impl IsReplacementSpan for ReplacementSpan with fn as_replacement_span(self) {
  self
}

///|
pub extend ReplacementSpan with IsReplacementSpan::{as_replacement_span}

///|
pub impl IsCharacterStyle for ReplacementSpan with fn as_character_style(self) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend ReplacementSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsMetricAffectingSpan for ReplacementSpan with fn as_metric_affecting_span(
  self,
) {
  MetricAffectingSpan::from_jobject(self.0)
}

///|
pub extend ReplacementSpan with IsMetricAffectingSpan::{
  as_metric_affecting_span,
}

///|
pub impl IsUpdateAppearance for ReplacementSpan with fn as_update_appearance(
  self,
) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend ReplacementSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl IsUpdateLayout for ReplacementSpan with fn as_update_layout(self) {
  UpdateLayout::from_jobject(self.0)
}

///|
pub extend ReplacementSpan with IsUpdateLayout::{as_update_layout}

///|
pub impl @JavaLang.IsObject for ReplacementSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ReplacementSpan with @JavaLang.IsObject::{as_object}

///|
let m_replacement_span__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ReplacementSpan", b"getContentDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/ReplacementSpan#getContentDescription()>
pub fn ReplacementSpan::content_description(
  self : ReplacementSpan,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_replacement_span__content_description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn ReplacementSpan::content_description_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_replacement_span__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ReplacementSpan", b"draw", b"(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIFIIILandroid/graphics/Paint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ReplacementSpan#draw(android.graphics.Canvas,%20java.lang.CharSequence,%20int,%20int,%20float,%20int,%20int,%20int,%20android.graphics.Paint)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @JavaLang.ToCharSequence,
  T8 : @AndroidGraphics.IsPaint,
] ReplacementSpan::draw(
  self : ReplacementSpan,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
  arg3 : Int32,
  arg4 : Float,
  arg5 : Int32,
  arg6 : Int32,
  arg7 : Int32,
  arg8 : T8,
) -> Unit {
  let args = m_replacement_span__draw.borrow_args(9)
  let held0 = arg0.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, arg2)
  args.set_i32(3, arg3)
  args.set_f32(4, arg4)
  args.set_i32(5, arg5)
  args.set_i32(6, arg6)
  args.set_i32(7, arg7)
  let held8 = arg8.as_paint().as_jobject()
  args.set_obj(8, held8)
  m_replacement_span__draw.invoke_void(self.0, args)
  m_replacement_span__draw.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held8)
}

///|
let m_replacement_span__get_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ReplacementSpan", b"getSize", b"(Landroid/graphics/Paint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ReplacementSpan#getSize(android.graphics.Paint,%20java.lang.CharSequence,%20int,%20int,%20android.graphics.Paint.FontMetricsInt)>
pub fn[
  T0 : @AndroidGraphics.IsPaint,
  T1 : @JavaLang.ToCharSequence,
  T4 : @AndroidGraphics.IsPaint_FontMetricsInt,
] ReplacementSpan::get_size(
  self : ReplacementSpan,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
  arg3 : Int32,
  arg4 : T4?,
) -> Int32 {
  let args = m_replacement_span__get_size.borrow_args(5)
  let held0 = arg0.as_paint().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, arg2)
  args.set_i32(3, arg3)
  let held4 = match arg4 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint_font_metrics_int().as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_replacement_span__get_size.invoke_i32(self.0, args)
  m_replacement_span__get_size.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_replacement_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ReplacementSpan", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ReplacementSpan#ReplacementSpan()>
pub fn ReplacementSpan::new() -> ReplacementSpan {
  let made = m_replacement_span__new.invoke_new_0()
  match made {
    Some(obj) => ReplacementSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ReplacementSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_replacement_span__set_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ReplacementSpan", b"setContentDescription", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/ReplacementSpan#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ReplacementSpan::set_content_description(
  self : ReplacementSpan,
  content_description : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_replacement_span__set_content_description.invoke_void_obj(
    self.0,
    content_description.to_char_sequence(),
  )
}

///|
pub fn ReplacementSpan::set_content_description_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_replacement_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ReplacementSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ReplacementSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] ReplacementSpan::update_draw_state(
  self : ReplacementSpan,
  ds : T,
) -> Unit {
  m_replacement_span__update_draw_state.invoke_void_obj(
    self.0,
    ds.as_text_paint().as_jobject(),
  )
}

///|
let m_replacement_span__update_measure_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ReplacementSpan", b"updateMeasureState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ReplacementSpan#updateMeasureState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] ReplacementSpan::update_measure_state(
  self : ReplacementSpan,
  p : T,
) -> Unit {
  m_replacement_span__update_measure_state.invoke_void_obj(
    self.0,
    p.as_text_paint().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ReplacementSpan::cast(
  obj : T,
) -> ReplacementSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MetricAffectingSpan#getUnderlying()>
pub fn ReplacementSpan::underlying(
  self : ReplacementSpan,
) -> MetricAffectingSpan? {
  self.as_metric_affecting_span().underlying()
}
