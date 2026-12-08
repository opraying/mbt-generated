///|
/// Docs: <https://developer.android.com/reference/android/text/style/BackgroundColorSpan>
/// java: android.text.style.BackgroundColorSpan
pub struct BackgroundColorSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BackgroundColorSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BackgroundColorSpan with fn from_jobject(
  obj,
) {
  BackgroundColorSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for BackgroundColorSpan with fn static_class_name() {
  Some(b"android/text/style/BackgroundColorSpan")
}

///|
pub impl Eq for BackgroundColorSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BackgroundColorSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BackgroundColorSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BackgroundColorSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BackgroundColorSpan with Eq::{equal, not_equal}

///|
pub extend BackgroundColorSpan with Hash::{hash_combine, hash}

///|
pub extend BackgroundColorSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for BackgroundColorSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BackgroundColorSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BackgroundColorSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsBackgroundColorSpan {
  fn as_background_color_span(Self) -> BackgroundColorSpan
}

///|
pub impl IsBackgroundColorSpan for BackgroundColorSpan with fn as_background_color_span(
  self,
) {
  self
}

///|
pub extend BackgroundColorSpan with IsBackgroundColorSpan::{
  as_background_color_span,
}

///|
pub impl @AndroidOs.IsParcelable for BackgroundColorSpan with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend BackgroundColorSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for BackgroundColorSpan with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend BackgroundColorSpan with @AndroidText.IsParcelableSpan::{
  as_parcelable_span,
}

///|
pub impl IsCharacterStyle for BackgroundColorSpan with fn as_character_style(
  self,
) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend BackgroundColorSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsUpdateAppearance for BackgroundColorSpan with fn as_update_appearance(
  self,
) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend BackgroundColorSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl @JavaLang.IsObject for BackgroundColorSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BackgroundColorSpan with @JavaLang.IsObject::{as_object}

///|
let m_background_color_span__background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BackgroundColorSpan", b"getBackgroundColor", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BackgroundColorSpan#getBackgroundColor()>
pub fn BackgroundColorSpan::background_color(
  self : BackgroundColorSpan,
) -> Int32 {
  let value = m_background_color_span__background_color.invoke_i32_0(self.0)
  value
}

///|
let m_background_color_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BackgroundColorSpan", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BackgroundColorSpan#describeContents()>
pub fn BackgroundColorSpan::describe_contents(
  self : BackgroundColorSpan,
) -> Int32 {
  let value = m_background_color_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_background_color_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BackgroundColorSpan", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BackgroundColorSpan#BackgroundColorSpan(int)>
pub fn BackgroundColorSpan::new(color : Int32) -> BackgroundColorSpan {
  let made = m_background_color_span__new.invoke_new_i32(color)
  match made {
    Some(obj) => BackgroundColorSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BackgroundColorSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_background_color_span__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BackgroundColorSpan", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BackgroundColorSpan#BackgroundColorSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] BackgroundColorSpan::new_parcel(
  src : T,
) -> BackgroundColorSpan {
  let made = m_background_color_span__new_parcel.invoke_new_obj(
    src.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => BackgroundColorSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BackgroundColorSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_background_color_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BackgroundColorSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BackgroundColorSpan#getSpanTypeId()>
pub fn BackgroundColorSpan::span_type_id(self : BackgroundColorSpan) -> Int32 {
  let value = m_background_color_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_background_color_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BackgroundColorSpan", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BackgroundColorSpan#toString()>
pub fn BackgroundColorSpan::to_string_(self : BackgroundColorSpan) -> String? {
  let value = m_background_color_span__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_background_color_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BackgroundColorSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BackgroundColorSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] BackgroundColorSpan::update_draw_state(
  self : BackgroundColorSpan,
  text_paint : T,
) -> Unit {
  m_background_color_span__update_draw_state.invoke_void_obj(
    self.0,
    text_paint.as_text_paint().as_jobject(),
  )
}

///|
let m_background_color_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/BackgroundColorSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/BackgroundColorSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] BackgroundColorSpan::write_to_parcel(
  self : BackgroundColorSpan,
  dest : T,
  flags : Int32,
) -> Unit {
  m_background_color_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BackgroundColorSpan::cast(
  obj : T,
) -> BackgroundColorSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/CharacterStyle#getUnderlying()>
pub fn BackgroundColorSpan::underlying(
  self : BackgroundColorSpan,
) -> CharacterStyle? {
  self.as_character_style().underlying()
}
