///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuperscriptSpan>
/// java: android.text.style.SuperscriptSpan
pub struct SuperscriptSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SuperscriptSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SuperscriptSpan with fn from_jobject(obj) {
  SuperscriptSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for SuperscriptSpan with fn static_class_name() {
  Some(b"android/text/style/SuperscriptSpan")
}

///|
pub impl Eq for SuperscriptSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SuperscriptSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SuperscriptSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SuperscriptSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SuperscriptSpan with Eq::{equal, not_equal}

///|
pub extend SuperscriptSpan with Hash::{hash_combine, hash}

///|
pub extend SuperscriptSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for SuperscriptSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SuperscriptSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SuperscriptSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsSuperscriptSpan {
  fn as_superscript_span(Self) -> SuperscriptSpan
}

///|
pub impl IsSuperscriptSpan for SuperscriptSpan with fn as_superscript_span(self) {
  self
}

///|
pub extend SuperscriptSpan with IsSuperscriptSpan::{as_superscript_span}

///|
pub impl @AndroidOs.IsParcelable for SuperscriptSpan with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SuperscriptSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for SuperscriptSpan with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend SuperscriptSpan with @AndroidText.IsParcelableSpan::{
  as_parcelable_span,
}

///|
pub impl IsCharacterStyle for SuperscriptSpan with fn as_character_style(self) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend SuperscriptSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsMetricAffectingSpan for SuperscriptSpan with fn as_metric_affecting_span(
  self,
) {
  MetricAffectingSpan::from_jobject(self.0)
}

///|
pub extend SuperscriptSpan with IsMetricAffectingSpan::{
  as_metric_affecting_span,
}

///|
pub impl IsUpdateAppearance for SuperscriptSpan with fn as_update_appearance(
  self,
) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend SuperscriptSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl IsUpdateLayout for SuperscriptSpan with fn as_update_layout(self) {
  UpdateLayout::from_jobject(self.0)
}

///|
pub extend SuperscriptSpan with IsUpdateLayout::{as_update_layout}

///|
pub impl @JavaLang.IsObject for SuperscriptSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SuperscriptSpan with @JavaLang.IsObject::{as_object}

///|
let m_superscript_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuperscriptSpan", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuperscriptSpan#describeContents()>
pub fn SuperscriptSpan::describe_contents(self : SuperscriptSpan) -> Int32 {
  let value = m_superscript_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_superscript_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuperscriptSpan", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuperscriptSpan#SuperscriptSpan()>
pub fn SuperscriptSpan::new() -> SuperscriptSpan {
  let made = m_superscript_span__new.invoke_new_0()
  match made {
    Some(obj) => SuperscriptSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SuperscriptSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_superscript_span__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuperscriptSpan", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuperscriptSpan#SuperscriptSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] SuperscriptSpan::new_parcel(
  src : T,
) -> SuperscriptSpan {
  let made = m_superscript_span__new_parcel.invoke_new_obj(
    src.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => SuperscriptSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SuperscriptSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_superscript_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuperscriptSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuperscriptSpan#getSpanTypeId()>
pub fn SuperscriptSpan::span_type_id(self : SuperscriptSpan) -> Int32 {
  let value = m_superscript_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_superscript_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuperscriptSpan", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuperscriptSpan#toString()>
pub fn SuperscriptSpan::to_string_(self : SuperscriptSpan) -> String? {
  let value = m_superscript_span__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_superscript_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuperscriptSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuperscriptSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] SuperscriptSpan::update_draw_state(
  self : SuperscriptSpan,
  text_paint : T,
) -> Unit {
  m_superscript_span__update_draw_state.invoke_void_obj(
    self.0,
    text_paint.as_text_paint().as_jobject(),
  )
}

///|
let m_superscript_span__update_measure_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuperscriptSpan", b"updateMeasureState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuperscriptSpan#updateMeasureState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] SuperscriptSpan::update_measure_state(
  self : SuperscriptSpan,
  text_paint : T,
) -> Unit {
  m_superscript_span__update_measure_state.invoke_void_obj(
    self.0,
    text_paint.as_text_paint().as_jobject(),
  )
}

///|
let m_superscript_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuperscriptSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/SuperscriptSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SuperscriptSpan::write_to_parcel(
  self : SuperscriptSpan,
  dest : T,
  flags : Int32,
) -> Unit {
  m_superscript_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SuperscriptSpan::cast(
  obj : T,
) -> SuperscriptSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MetricAffectingSpan#getUnderlying()>
pub fn SuperscriptSpan::underlying(
  self : SuperscriptSpan,
) -> MetricAffectingSpan? {
  self.as_metric_affecting_span().underlying()
}
