/// Docs: <https://developer.android.com/reference/android/text/style/SubscriptSpan>
/// java: android.text.style.SubscriptSpan
pub struct SubscriptSpan(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for SubscriptSpan with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for SubscriptSpan with from_jobject(obj) {
  SubscriptSpan(obj)
}

pub impl @JniRuntime.JavaObject for SubscriptSpan with static_class_name() {
  Some(b"android/text/style/SubscriptSpan")
}

pub impl Eq for SubscriptSpan with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for SubscriptSpan with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for SubscriptSpan with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend SubscriptSpan with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend SubscriptSpan with Eq::{equal, not_equal}

pub extend SubscriptSpan with Hash::{hash_combine, hash}

pub extend SubscriptSpan with Show::{output, to_string}

pub impl @debug.Debug for SubscriptSpan with to_repr(self) {
  @debug.Repr::opaque_("SubscriptSpan", @debug.Repr::literal(self.0.to_string()))
}

pub extend SubscriptSpan with @debug.Debug::{to_repr}

pub(open) trait IsSubscriptSpan {
  as_subscript_span(Self) -> SubscriptSpan
}

pub impl IsSubscriptSpan for SubscriptSpan with as_subscript_span(self) {
  self
}

pub extend SubscriptSpan with IsSubscriptSpan::{as_subscript_span}

pub impl @AndroidOs.IsParcelable for SubscriptSpan with as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

pub extend SubscriptSpan with @AndroidOs.IsParcelable::{as_parcelable}

pub impl @AndroidText.IsParcelableSpan for SubscriptSpan with as_parcelable_span(self) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

pub extend SubscriptSpan with @AndroidText.IsParcelableSpan::{as_parcelable_span}

pub impl IsCharacterStyle for SubscriptSpan with as_character_style(self) {
  CharacterStyle::from_jobject(self.0)
}

pub extend SubscriptSpan with IsCharacterStyle::{as_character_style}

pub impl IsMetricAffectingSpan for SubscriptSpan with as_metric_affecting_span(self) {
  MetricAffectingSpan::from_jobject(self.0)
}

pub extend SubscriptSpan with IsMetricAffectingSpan::{as_metric_affecting_span}

pub impl IsUpdateAppearance for SubscriptSpan with as_update_appearance(self) {
  UpdateAppearance::from_jobject(self.0)
}

pub extend SubscriptSpan with IsUpdateAppearance::{as_update_appearance}

pub impl IsUpdateLayout for SubscriptSpan with as_update_layout(self) {
  UpdateLayout::from_jobject(self.0)
}

pub extend SubscriptSpan with IsUpdateLayout::{as_update_layout}

pub impl @JavaLang.IsObject for SubscriptSpan with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend SubscriptSpan with @JavaLang.IsObject::{as_object}

let m_subscript_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/SubscriptSpan", b"describeContents", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/text/style/SubscriptSpan#describeContents()>
pub fn SubscriptSpan::describe_contents(self : SubscriptSpan) -> Int {
  let value = m_subscript_span__describe_contents.invoke_i32_0(self.0)
  value
}

let m_subscript_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/SubscriptSpan", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/text/style/SubscriptSpan#SubscriptSpan()>
pub fn SubscriptSpan::new() -> SubscriptSpan {
  let made = m_subscript_span__new.invoke_new_0()
  match made {
    Some(obj) => SubscriptSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SubscriptSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_subscript_span__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/SubscriptSpan", b"<init>", b"(Landroid/os/Parcel;)V", false)
/// Docs: <https://developer.android.com/reference/android/text/style/SubscriptSpan#SubscriptSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] SubscriptSpan::new_parcel(src : T) -> SubscriptSpan {
  let made = m_subscript_span__new_parcel.invoke_new_obj(src.as_parcel().as_jobject())
  match made {
    Some(obj) => SubscriptSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SubscriptSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_subscript_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/SubscriptSpan", b"getSpanTypeId", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/text/style/SubscriptSpan#getSpanTypeId()>
pub fn SubscriptSpan::span_type_id(self : SubscriptSpan) -> Int {
  let value = m_subscript_span__span_type_id.invoke_i32_0(self.0)
  value
}

let m_subscript_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/SubscriptSpan", b"toString", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/text/style/SubscriptSpan#toString()>
pub fn SubscriptSpan::to_string_(self : SubscriptSpan) -> String? {
  let value = m_subscript_span__to_string_.invoke_string_0(self.0)
  value
}

let m_subscript_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/SubscriptSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V", false)
/// Docs: <https://developer.android.com/reference/android/text/style/SubscriptSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] SubscriptSpan::update_draw_state(self : SubscriptSpan, text_paint : T) -> Unit {
  m_subscript_span__update_draw_state.invoke_void_obj(self.0, text_paint.as_text_paint().as_jobject())
}

let m_subscript_span__update_measure_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/SubscriptSpan", b"updateMeasureState", b"(Landroid/text/TextPaint;)V", false)
/// Docs: <https://developer.android.com/reference/android/text/style/SubscriptSpan#updateMeasureState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] SubscriptSpan::update_measure_state(self : SubscriptSpan, text_paint : T) -> Unit {
  m_subscript_span__update_measure_state.invoke_void_obj(self.0, text_paint.as_text_paint().as_jobject())
}

let m_subscript_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/SubscriptSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Docs: <https://developer.android.com/reference/android/text/style/SubscriptSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SubscriptSpan::write_to_parcel(self : SubscriptSpan, dest : T, flags : Int) -> Unit {
  let args = m_subscript_span__write_to_parcel.borrow_args(2)
  let held0 = dest.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_subscript_span__write_to_parcel.invoke_void(self.0, args)
  m_subscript_span__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] SubscriptSpan::cast(obj : T) -> SubscriptSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Docs: <https://developer.android.com/reference/android/text/style/MetricAffectingSpan#getUnderlying()>
pub fn SubscriptSpan::underlying(self : SubscriptSpan) -> MetricAffectingSpan? {
  self.as_metric_affecting_span().underlying()
}

