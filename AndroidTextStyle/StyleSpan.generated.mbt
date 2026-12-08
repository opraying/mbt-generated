///|
/// Docs: <https://developer.android.com/reference/android/text/style/StyleSpan>
/// java: android.text.style.StyleSpan
pub struct StyleSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StyleSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StyleSpan with fn from_jobject(obj) {
  StyleSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for StyleSpan with fn static_class_name() {
  Some(b"android/text/style/StyleSpan")
}

///|
pub impl Eq for StyleSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StyleSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StyleSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StyleSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StyleSpan with Eq::{equal, not_equal}

///|
pub extend StyleSpan with Hash::{hash_combine, hash}

///|
pub extend StyleSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for StyleSpan with fn to_repr(self) {
  @debug.Repr::opaque_("StyleSpan", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend StyleSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsStyleSpan {
  fn as_style_span(Self) -> StyleSpan
}

///|
pub impl IsStyleSpan for StyleSpan with fn as_style_span(self) {
  self
}

///|
pub extend StyleSpan with IsStyleSpan::{as_style_span}

///|
pub impl @AndroidOs.IsParcelable for StyleSpan with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend StyleSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for StyleSpan with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend StyleSpan with @AndroidText.IsParcelableSpan::{as_parcelable_span}

///|
pub impl IsCharacterStyle for StyleSpan with fn as_character_style(self) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend StyleSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsMetricAffectingSpan for StyleSpan with fn as_metric_affecting_span(
  self,
) {
  MetricAffectingSpan::from_jobject(self.0)
}

///|
pub extend StyleSpan with IsMetricAffectingSpan::{as_metric_affecting_span}

///|
pub impl IsUpdateAppearance for StyleSpan with fn as_update_appearance(self) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend StyleSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl IsUpdateLayout for StyleSpan with fn as_update_layout(self) {
  UpdateLayout::from_jobject(self.0)
}

///|
pub extend StyleSpan with IsUpdateLayout::{as_update_layout}

///|
pub impl @JavaLang.IsObject for StyleSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StyleSpan with @JavaLang.IsObject::{as_object}

///|
let m_style_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StyleSpan", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/StyleSpan#describeContents()>
pub fn StyleSpan::describe_contents(self : StyleSpan) -> Int32 {
  let value = m_style_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_style_span__font_weight_adjustment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StyleSpan", b"getFontWeightAdjustment", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/StyleSpan#getFontWeightAdjustment()>
pub fn StyleSpan::font_weight_adjustment(
  self : StyleSpan,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_style_span__font_weight_adjustment.invoke_i32_0(self.0)
  value
}

///|
pub fn StyleSpan::font_weight_adjustment_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_style_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StyleSpan", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/StyleSpan#StyleSpan(int)>
pub fn StyleSpan::new(style : Int32) -> StyleSpan {
  let made = m_style_span__new.invoke_new_i32(style)
  match made {
    Some(obj) => StyleSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StyleSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_style_span__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StyleSpan", b"<init>", b"(II)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/StyleSpan#StyleSpan(int,%20int)>
pub fn StyleSpan::new_int(
  style : Int32,
  font_weight_adjustment : Int32,
) -> StyleSpan raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_style_span__new_int.borrow_args(2)
  args.set_i32(0, style)
  args.set_i32(1, font_weight_adjustment)
  let made = m_style_span__new_int.invoke_new(args)
  m_style_span__new_int.release_args()
  match made {
    Some(obj) => StyleSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StyleSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn StyleSpan::new_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_style_span__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StyleSpan", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/StyleSpan#StyleSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] StyleSpan::new_parcel(src : T) -> StyleSpan {
  let made = m_style_span__new_parcel.invoke_new_obj(
    src.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => StyleSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StyleSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_style_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StyleSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/StyleSpan#getSpanTypeId()>
pub fn StyleSpan::span_type_id(self : StyleSpan) -> Int32 {
  let value = m_style_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_style_span__style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StyleSpan", b"getStyle", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/StyleSpan#getStyle()>
pub fn StyleSpan::style(self : StyleSpan) -> Int32 {
  let value = m_style_span__style.invoke_i32_0(self.0)
  value
}

///|
let m_style_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StyleSpan", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/StyleSpan#toString()>
pub fn StyleSpan::to_string_(self : StyleSpan) -> String? {
  let value = m_style_span__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_style_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StyleSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/StyleSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] StyleSpan::update_draw_state(
  self : StyleSpan,
  ds : T,
) -> Unit {
  m_style_span__update_draw_state.invoke_void_obj(
    self.0,
    ds.as_text_paint().as_jobject(),
  )
}

///|
let m_style_span__update_measure_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StyleSpan", b"updateMeasureState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/StyleSpan#updateMeasureState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] StyleSpan::update_measure_state(
  self : StyleSpan,
  paint : T,
) -> Unit {
  m_style_span__update_measure_state.invoke_void_obj(
    self.0,
    paint.as_text_paint().as_jobject(),
  )
}

///|
let m_style_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StyleSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/StyleSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] StyleSpan::write_to_parcel(
  self : StyleSpan,
  dest : T,
  flags : Int32,
) -> Unit {
  m_style_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] StyleSpan::cast(obj : T) -> StyleSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MetricAffectingSpan#getUnderlying()>
pub fn StyleSpan::underlying(self : StyleSpan) -> MetricAffectingSpan? {
  self.as_metric_affecting_span().underlying()
}
