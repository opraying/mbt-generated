///|
/// Docs: <https://developer.android.com/reference/android/text/style/RelativeSizeSpan>
/// java: android.text.style.RelativeSizeSpan
pub struct RelativeSizeSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RelativeSizeSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RelativeSizeSpan with fn from_jobject(obj) {
  RelativeSizeSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for RelativeSizeSpan with fn static_class_name() {
  Some(b"android/text/style/RelativeSizeSpan")
}

///|
pub impl Eq for RelativeSizeSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RelativeSizeSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RelativeSizeSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RelativeSizeSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RelativeSizeSpan with Eq::{equal, not_equal}

///|
pub extend RelativeSizeSpan with Hash::{hash_combine, hash}

///|
pub extend RelativeSizeSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for RelativeSizeSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RelativeSizeSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RelativeSizeSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsRelativeSizeSpan {
  fn as_relative_size_span(Self) -> RelativeSizeSpan
}

///|
pub impl IsRelativeSizeSpan for RelativeSizeSpan with fn as_relative_size_span(
  self,
) {
  self
}

///|
pub extend RelativeSizeSpan with IsRelativeSizeSpan::{as_relative_size_span}

///|
pub impl @AndroidOs.IsParcelable for RelativeSizeSpan with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend RelativeSizeSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for RelativeSizeSpan with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend RelativeSizeSpan with @AndroidText.IsParcelableSpan::{
  as_parcelable_span,
}

///|
pub impl IsCharacterStyle for RelativeSizeSpan with fn as_character_style(self) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend RelativeSizeSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsMetricAffectingSpan for RelativeSizeSpan with fn as_metric_affecting_span(
  self,
) {
  MetricAffectingSpan::from_jobject(self.0)
}

///|
pub extend RelativeSizeSpan with IsMetricAffectingSpan::{
  as_metric_affecting_span,
}

///|
pub impl IsUpdateAppearance for RelativeSizeSpan with fn as_update_appearance(
  self,
) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend RelativeSizeSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl IsUpdateLayout for RelativeSizeSpan with fn as_update_layout(self) {
  UpdateLayout::from_jobject(self.0)
}

///|
pub extend RelativeSizeSpan with IsUpdateLayout::{as_update_layout}

///|
pub impl @JavaLang.IsObject for RelativeSizeSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RelativeSizeSpan with @JavaLang.IsObject::{as_object}

///|
let m_relative_size_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/RelativeSizeSpan", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/RelativeSizeSpan#describeContents()>
pub fn RelativeSizeSpan::describe_contents(self : RelativeSizeSpan) -> Int32 {
  let value = m_relative_size_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_relative_size_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/RelativeSizeSpan", b"<init>", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/RelativeSizeSpan#RelativeSizeSpan(float)>
pub fn RelativeSizeSpan::new(proportion : Float) -> RelativeSizeSpan {
  let args = m_relative_size_span__new.borrow_args(1)
  args.set_f32(0, proportion)
  let made = m_relative_size_span__new.invoke_new(args)
  m_relative_size_span__new.release_args()
  match made {
    Some(obj) => RelativeSizeSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RelativeSizeSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_relative_size_span__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/RelativeSizeSpan", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/RelativeSizeSpan#RelativeSizeSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] RelativeSizeSpan::new_parcel(
  src : T,
) -> RelativeSizeSpan {
  let made = m_relative_size_span__new_parcel.invoke_new_obj(
    src.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => RelativeSizeSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RelativeSizeSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_relative_size_span__size_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/RelativeSizeSpan", b"getSizeChange", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/RelativeSizeSpan#getSizeChange()>
pub fn RelativeSizeSpan::size_change(self : RelativeSizeSpan) -> Float {
  let value = m_relative_size_span__size_change.invoke_f32_0(self.0)
  value
}

///|
let m_relative_size_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/RelativeSizeSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/RelativeSizeSpan#getSpanTypeId()>
pub fn RelativeSizeSpan::span_type_id(self : RelativeSizeSpan) -> Int32 {
  let value = m_relative_size_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_relative_size_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/RelativeSizeSpan", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/RelativeSizeSpan#toString()>
pub fn RelativeSizeSpan::to_string_(self : RelativeSizeSpan) -> String? {
  let value = m_relative_size_span__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_relative_size_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/RelativeSizeSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/RelativeSizeSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] RelativeSizeSpan::update_draw_state(
  self : RelativeSizeSpan,
  ds : T,
) -> Unit {
  m_relative_size_span__update_draw_state.invoke_void_obj(
    self.0,
    ds.as_text_paint().as_jobject(),
  )
}

///|
let m_relative_size_span__update_measure_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/RelativeSizeSpan", b"updateMeasureState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/RelativeSizeSpan#updateMeasureState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] RelativeSizeSpan::update_measure_state(
  self : RelativeSizeSpan,
  ds : T,
) -> Unit {
  m_relative_size_span__update_measure_state.invoke_void_obj(
    self.0,
    ds.as_text_paint().as_jobject(),
  )
}

///|
let m_relative_size_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/RelativeSizeSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/RelativeSizeSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RelativeSizeSpan::write_to_parcel(
  self : RelativeSizeSpan,
  dest : T,
  flags : Int32,
) -> Unit {
  m_relative_size_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RelativeSizeSpan::cast(
  obj : T,
) -> RelativeSizeSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MetricAffectingSpan#getUnderlying()>
pub fn RelativeSizeSpan::underlying(
  self : RelativeSizeSpan,
) -> MetricAffectingSpan? {
  self.as_metric_affecting_span().underlying()
}
