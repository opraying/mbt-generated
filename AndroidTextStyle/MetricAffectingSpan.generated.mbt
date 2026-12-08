///|
/// Docs: <https://developer.android.com/reference/android/text/style/MetricAffectingSpan>
/// java: android.text.style.MetricAffectingSpan
pub struct MetricAffectingSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MetricAffectingSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MetricAffectingSpan with fn from_jobject(
  obj,
) {
  MetricAffectingSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for MetricAffectingSpan with fn static_class_name() {
  Some(b"android/text/style/MetricAffectingSpan")
}

///|
pub impl Eq for MetricAffectingSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MetricAffectingSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MetricAffectingSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MetricAffectingSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MetricAffectingSpan with Eq::{equal, not_equal}

///|
pub extend MetricAffectingSpan with Hash::{hash_combine, hash}

///|
pub extend MetricAffectingSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for MetricAffectingSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MetricAffectingSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MetricAffectingSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsMetricAffectingSpan {
  fn as_metric_affecting_span(Self) -> MetricAffectingSpan
}

///|
pub impl IsMetricAffectingSpan for MetricAffectingSpan with fn as_metric_affecting_span(
  self,
) {
  self
}

///|
pub extend MetricAffectingSpan with IsMetricAffectingSpan::{
  as_metric_affecting_span,
}

///|
pub impl IsCharacterStyle for MetricAffectingSpan with fn as_character_style(
  self,
) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend MetricAffectingSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsUpdateAppearance for MetricAffectingSpan with fn as_update_appearance(
  self,
) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend MetricAffectingSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl IsUpdateLayout for MetricAffectingSpan with fn as_update_layout(self) {
  UpdateLayout::from_jobject(self.0)
}

///|
pub extend MetricAffectingSpan with IsUpdateLayout::{as_update_layout}

///|
pub impl @JavaLang.IsObject for MetricAffectingSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MetricAffectingSpan with @JavaLang.IsObject::{as_object}

///|
let m_metric_affecting_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/MetricAffectingSpan", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MetricAffectingSpan#MetricAffectingSpan()>
pub fn MetricAffectingSpan::new() -> MetricAffectingSpan {
  let made = m_metric_affecting_span__new.invoke_new_0()
  match made {
    Some(obj) => MetricAffectingSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MetricAffectingSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_metric_affecting_span__underlying : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/MetricAffectingSpan", b"getUnderlying", b"()Landroid/text/style/MetricAffectingSpan;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MetricAffectingSpan#getUnderlying()>
pub fn MetricAffectingSpan::underlying(
  self : MetricAffectingSpan,
) -> MetricAffectingSpan? {
  let value = m_metric_affecting_span__underlying.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MetricAffectingSpan::from_jobject(obj))
  }
}

///|
let m_metric_affecting_span__update_measure_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/MetricAffectingSpan", b"updateMeasureState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MetricAffectingSpan#updateMeasureState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] MetricAffectingSpan::update_measure_state(
  self : MetricAffectingSpan,
  arg0 : T,
) -> Unit {
  m_metric_affecting_span__update_measure_state.invoke_void_obj(
    self.0,
    arg0.as_text_paint().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MetricAffectingSpan::cast(
  obj : T,
) -> MetricAffectingSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/CharacterStyle#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] MetricAffectingSpan::update_draw_state(
  self : MetricAffectingSpan,
  arg0 : T,
) -> Unit {
  self.as_character_style().update_draw_state(arg0)
}
