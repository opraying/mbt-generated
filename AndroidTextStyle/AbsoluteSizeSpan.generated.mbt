///|
/// Docs: <https://developer.android.com/reference/android/text/style/AbsoluteSizeSpan>
/// java: android.text.style.AbsoluteSizeSpan
pub struct AbsoluteSizeSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AbsoluteSizeSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AbsoluteSizeSpan with fn from_jobject(obj) {
  AbsoluteSizeSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for AbsoluteSizeSpan with fn static_class_name() {
  Some(b"android/text/style/AbsoluteSizeSpan")
}

///|
pub impl Eq for AbsoluteSizeSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AbsoluteSizeSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AbsoluteSizeSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbsoluteSizeSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbsoluteSizeSpan with Eq::{equal, not_equal}

///|
pub extend AbsoluteSizeSpan with Hash::{hash_combine, hash}

///|
pub extend AbsoluteSizeSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for AbsoluteSizeSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AbsoluteSizeSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbsoluteSizeSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbsoluteSizeSpan {
  fn as_absolute_size_span(Self) -> AbsoluteSizeSpan
}

///|
pub impl IsAbsoluteSizeSpan for AbsoluteSizeSpan with fn as_absolute_size_span(
  self,
) {
  self
}

///|
pub extend AbsoluteSizeSpan with IsAbsoluteSizeSpan::{as_absolute_size_span}

///|
pub impl @AndroidOs.IsParcelable for AbsoluteSizeSpan with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AbsoluteSizeSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for AbsoluteSizeSpan with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend AbsoluteSizeSpan with @AndroidText.IsParcelableSpan::{
  as_parcelable_span,
}

///|
pub impl IsCharacterStyle for AbsoluteSizeSpan with fn as_character_style(self) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend AbsoluteSizeSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsMetricAffectingSpan for AbsoluteSizeSpan with fn as_metric_affecting_span(
  self,
) {
  MetricAffectingSpan::from_jobject(self.0)
}

///|
pub extend AbsoluteSizeSpan with IsMetricAffectingSpan::{
  as_metric_affecting_span,
}

///|
pub impl IsUpdateAppearance for AbsoluteSizeSpan with fn as_update_appearance(
  self,
) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend AbsoluteSizeSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl IsUpdateLayout for AbsoluteSizeSpan with fn as_update_layout(self) {
  UpdateLayout::from_jobject(self.0)
}

///|
pub extend AbsoluteSizeSpan with IsUpdateLayout::{as_update_layout}

///|
pub impl @JavaLang.IsObject for AbsoluteSizeSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbsoluteSizeSpan with @JavaLang.IsObject::{as_object}

///|
let m_absolute_size_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AbsoluteSizeSpan", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AbsoluteSizeSpan#describeContents()>
pub fn AbsoluteSizeSpan::describe_contents(self : AbsoluteSizeSpan) -> Int32 {
  let value = m_absolute_size_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_absolute_size_span__dip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AbsoluteSizeSpan", b"getDip", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AbsoluteSizeSpan#getDip()>
pub fn AbsoluteSizeSpan::dip(self : AbsoluteSizeSpan) -> Bool {
  let value = m_absolute_size_span__dip.invoke_bool_0(self.0)
  value
}

///|
let m_absolute_size_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AbsoluteSizeSpan", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AbsoluteSizeSpan#AbsoluteSizeSpan(int)>
pub fn AbsoluteSizeSpan::new(size : Int32) -> AbsoluteSizeSpan {
  let made = m_absolute_size_span__new.invoke_new_i32(size)
  match made {
    Some(obj) => AbsoluteSizeSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbsoluteSizeSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_absolute_size_span__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AbsoluteSizeSpan", b"<init>", b"(IZ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AbsoluteSizeSpan#AbsoluteSizeSpan(int,%20boolean)>
pub fn AbsoluteSizeSpan::new_bool(size : Int32, dip : Bool) -> AbsoluteSizeSpan {
  let args = m_absolute_size_span__new_bool.borrow_args(2)
  args.set_i32(0, size)
  args.set_bool(1, dip)
  let made = m_absolute_size_span__new_bool.invoke_new(args)
  m_absolute_size_span__new_bool.release_args()
  match made {
    Some(obj) => AbsoluteSizeSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbsoluteSizeSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_absolute_size_span__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AbsoluteSizeSpan", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AbsoluteSizeSpan#AbsoluteSizeSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] AbsoluteSizeSpan::new_parcel(
  src : T,
) -> AbsoluteSizeSpan {
  let made = m_absolute_size_span__new_parcel.invoke_new_obj(
    src.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => AbsoluteSizeSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbsoluteSizeSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_absolute_size_span__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AbsoluteSizeSpan", b"getSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AbsoluteSizeSpan#getSize()>
pub fn AbsoluteSizeSpan::size(self : AbsoluteSizeSpan) -> Int32 {
  let value = m_absolute_size_span__size.invoke_i32_0(self.0)
  value
}

///|
let m_absolute_size_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AbsoluteSizeSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AbsoluteSizeSpan#getSpanTypeId()>
pub fn AbsoluteSizeSpan::span_type_id(self : AbsoluteSizeSpan) -> Int32 {
  let value = m_absolute_size_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_absolute_size_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AbsoluteSizeSpan", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AbsoluteSizeSpan#toString()>
pub fn AbsoluteSizeSpan::to_string_(self : AbsoluteSizeSpan) -> String? {
  let value = m_absolute_size_span__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_absolute_size_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AbsoluteSizeSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AbsoluteSizeSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] AbsoluteSizeSpan::update_draw_state(
  self : AbsoluteSizeSpan,
  ds : T,
) -> Unit {
  m_absolute_size_span__update_draw_state.invoke_void_obj(
    self.0,
    ds.as_text_paint().as_jobject(),
  )
}

///|
let m_absolute_size_span__update_measure_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AbsoluteSizeSpan", b"updateMeasureState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AbsoluteSizeSpan#updateMeasureState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] AbsoluteSizeSpan::update_measure_state(
  self : AbsoluteSizeSpan,
  ds : T,
) -> Unit {
  m_absolute_size_span__update_measure_state.invoke_void_obj(
    self.0,
    ds.as_text_paint().as_jobject(),
  )
}

///|
let m_absolute_size_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/AbsoluteSizeSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/AbsoluteSizeSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AbsoluteSizeSpan::write_to_parcel(
  self : AbsoluteSizeSpan,
  dest : T,
  flags : Int32,
) -> Unit {
  m_absolute_size_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AbsoluteSizeSpan::cast(
  obj : T,
) -> AbsoluteSizeSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MetricAffectingSpan#getUnderlying()>
pub fn AbsoluteSizeSpan::underlying(
  self : AbsoluteSizeSpan,
) -> MetricAffectingSpan? {
  self.as_metric_affecting_span().underlying()
}
