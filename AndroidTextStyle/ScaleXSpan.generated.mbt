///|
/// Docs: <https://developer.android.com/reference/android/text/style/ScaleXSpan>
/// java: android.text.style.ScaleXSpan
pub struct ScaleXSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScaleXSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScaleXSpan with fn from_jobject(obj) {
  ScaleXSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScaleXSpan with fn static_class_name() {
  Some(b"android/text/style/ScaleXSpan")
}

///|
pub impl Eq for ScaleXSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScaleXSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScaleXSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScaleXSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScaleXSpan with Eq::{equal, not_equal}

///|
pub extend ScaleXSpan with Hash::{hash_combine, hash}

///|
pub extend ScaleXSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for ScaleXSpan with fn to_repr(self) {
  @debug.Repr::opaque_("ScaleXSpan", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ScaleXSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsScaleXSpan {
  fn as_scale_x_span(Self) -> ScaleXSpan
}

///|
pub impl IsScaleXSpan for ScaleXSpan with fn as_scale_x_span(self) {
  self
}

///|
pub extend ScaleXSpan with IsScaleXSpan::{as_scale_x_span}

///|
pub impl @AndroidOs.IsParcelable for ScaleXSpan with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ScaleXSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for ScaleXSpan with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend ScaleXSpan with @AndroidText.IsParcelableSpan::{as_parcelable_span}

///|
pub impl IsCharacterStyle for ScaleXSpan with fn as_character_style(self) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend ScaleXSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsMetricAffectingSpan for ScaleXSpan with fn as_metric_affecting_span(
  self,
) {
  MetricAffectingSpan::from_jobject(self.0)
}

///|
pub extend ScaleXSpan with IsMetricAffectingSpan::{as_metric_affecting_span}

///|
pub impl IsUpdateAppearance for ScaleXSpan with fn as_update_appearance(self) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend ScaleXSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl IsUpdateLayout for ScaleXSpan with fn as_update_layout(self) {
  UpdateLayout::from_jobject(self.0)
}

///|
pub extend ScaleXSpan with IsUpdateLayout::{as_update_layout}

///|
pub impl @JavaLang.IsObject for ScaleXSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScaleXSpan with @JavaLang.IsObject::{as_object}

///|
let m_scale_x_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ScaleXSpan", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ScaleXSpan#describeContents()>
pub fn ScaleXSpan::describe_contents(self : ScaleXSpan) -> Int32 {
  let value = m_scale_x_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_scale_x_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ScaleXSpan", b"<init>", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ScaleXSpan#ScaleXSpan(float)>
pub fn ScaleXSpan::new(proportion : Float) -> ScaleXSpan {
  let args = m_scale_x_span__new.borrow_args(1)
  args.set_f32(0, proportion)
  let made = m_scale_x_span__new.invoke_new(args)
  m_scale_x_span__new.release_args()
  match made {
    Some(obj) => ScaleXSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScaleXSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scale_x_span__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ScaleXSpan", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ScaleXSpan#ScaleXSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ScaleXSpan::new_parcel(src : T) -> ScaleXSpan {
  let made = m_scale_x_span__new_parcel.invoke_new_obj(
    src.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => ScaleXSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScaleXSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scale_x_span__scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ScaleXSpan", b"getScaleX", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ScaleXSpan#getScaleX()>
pub fn ScaleXSpan::scale_x(self : ScaleXSpan) -> Float {
  let value = m_scale_x_span__scale_x.invoke_f32_0(self.0)
  value
}

///|
let m_scale_x_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ScaleXSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ScaleXSpan#getSpanTypeId()>
pub fn ScaleXSpan::span_type_id(self : ScaleXSpan) -> Int32 {
  let value = m_scale_x_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_scale_x_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ScaleXSpan", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ScaleXSpan#toString()>
pub fn ScaleXSpan::to_string_(self : ScaleXSpan) -> String? {
  let value = m_scale_x_span__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_scale_x_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ScaleXSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ScaleXSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] ScaleXSpan::update_draw_state(
  self : ScaleXSpan,
  ds : T,
) -> Unit {
  m_scale_x_span__update_draw_state.invoke_void_obj(
    self.0,
    ds.as_text_paint().as_jobject(),
  )
}

///|
let m_scale_x_span__update_measure_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ScaleXSpan", b"updateMeasureState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ScaleXSpan#updateMeasureState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] ScaleXSpan::update_measure_state(
  self : ScaleXSpan,
  ds : T,
) -> Unit {
  m_scale_x_span__update_measure_state.invoke_void_obj(
    self.0,
    ds.as_text_paint().as_jobject(),
  )
}

///|
let m_scale_x_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ScaleXSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ScaleXSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ScaleXSpan::write_to_parcel(
  self : ScaleXSpan,
  dest : T,
  flags : Int32,
) -> Unit {
  m_scale_x_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ScaleXSpan::cast(obj : T) -> ScaleXSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MetricAffectingSpan#getUnderlying()>
pub fn ScaleXSpan::underlying(self : ScaleXSpan) -> MetricAffectingSpan? {
  self.as_metric_affecting_span().underlying()
}
