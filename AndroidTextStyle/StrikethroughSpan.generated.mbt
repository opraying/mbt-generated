///|
/// Docs: <https://developer.android.com/reference/android/text/style/StrikethroughSpan>
/// java: android.text.style.StrikethroughSpan
pub struct StrikethroughSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StrikethroughSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StrikethroughSpan with fn from_jobject(obj) {
  StrikethroughSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for StrikethroughSpan with fn static_class_name() {
  Some(b"android/text/style/StrikethroughSpan")
}

///|
pub impl Eq for StrikethroughSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StrikethroughSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StrikethroughSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StrikethroughSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StrikethroughSpan with Eq::{equal, not_equal}

///|
pub extend StrikethroughSpan with Hash::{hash_combine, hash}

///|
pub extend StrikethroughSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for StrikethroughSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StrikethroughSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StrikethroughSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsStrikethroughSpan {
  fn as_strikethrough_span(Self) -> StrikethroughSpan
}

///|
pub impl IsStrikethroughSpan for StrikethroughSpan with fn as_strikethrough_span(
  self,
) {
  self
}

///|
pub extend StrikethroughSpan with IsStrikethroughSpan::{as_strikethrough_span}

///|
pub impl @AndroidOs.IsParcelable for StrikethroughSpan with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend StrikethroughSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for StrikethroughSpan with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend StrikethroughSpan with @AndroidText.IsParcelableSpan::{
  as_parcelable_span,
}

///|
pub impl IsCharacterStyle for StrikethroughSpan with fn as_character_style(self) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend StrikethroughSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsUpdateAppearance for StrikethroughSpan with fn as_update_appearance(
  self,
) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend StrikethroughSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl @JavaLang.IsObject for StrikethroughSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StrikethroughSpan with @JavaLang.IsObject::{as_object}

///|
let m_strikethrough_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StrikethroughSpan", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/StrikethroughSpan#describeContents()>
pub fn StrikethroughSpan::describe_contents(self : StrikethroughSpan) -> Int32 {
  let value = m_strikethrough_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_strikethrough_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StrikethroughSpan", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/StrikethroughSpan#StrikethroughSpan()>
pub fn StrikethroughSpan::new() -> StrikethroughSpan {
  let made = m_strikethrough_span__new.invoke_new_0()
  match made {
    Some(obj) => StrikethroughSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StrikethroughSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_strikethrough_span__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StrikethroughSpan", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/StrikethroughSpan#StrikethroughSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] StrikethroughSpan::new_parcel(
  src : T,
) -> StrikethroughSpan {
  let made = m_strikethrough_span__new_parcel.invoke_new_obj(
    src.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => StrikethroughSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StrikethroughSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_strikethrough_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StrikethroughSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/StrikethroughSpan#getSpanTypeId()>
pub fn StrikethroughSpan::span_type_id(self : StrikethroughSpan) -> Int32 {
  let value = m_strikethrough_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_strikethrough_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StrikethroughSpan", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/StrikethroughSpan#toString()>
pub fn StrikethroughSpan::to_string_(self : StrikethroughSpan) -> String? {
  let value = m_strikethrough_span__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_strikethrough_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StrikethroughSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/StrikethroughSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] StrikethroughSpan::update_draw_state(
  self : StrikethroughSpan,
  ds : T,
) -> Unit {
  m_strikethrough_span__update_draw_state.invoke_void_obj(
    self.0,
    ds.as_text_paint().as_jobject(),
  )
}

///|
let m_strikethrough_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/StrikethroughSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/StrikethroughSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] StrikethroughSpan::write_to_parcel(
  self : StrikethroughSpan,
  dest : T,
  flags : Int32,
) -> Unit {
  m_strikethrough_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] StrikethroughSpan::cast(
  obj : T,
) -> StrikethroughSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/CharacterStyle#getUnderlying()>
pub fn StrikethroughSpan::underlying(
  self : StrikethroughSpan,
) -> CharacterStyle? {
  self.as_character_style().underlying()
}
