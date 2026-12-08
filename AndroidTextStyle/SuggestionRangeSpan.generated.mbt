///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionRangeSpan>
/// java: android.text.style.SuggestionRangeSpan
pub struct SuggestionRangeSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SuggestionRangeSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SuggestionRangeSpan with fn from_jobject(
  obj,
) {
  SuggestionRangeSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for SuggestionRangeSpan with fn static_class_name() {
  Some(b"android/text/style/SuggestionRangeSpan")
}

///|
pub impl Eq for SuggestionRangeSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SuggestionRangeSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SuggestionRangeSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SuggestionRangeSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SuggestionRangeSpan with Eq::{equal, not_equal}

///|
pub extend SuggestionRangeSpan with Hash::{hash_combine, hash}

///|
pub extend SuggestionRangeSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for SuggestionRangeSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SuggestionRangeSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SuggestionRangeSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsSuggestionRangeSpan {
  fn as_suggestion_range_span(Self) -> SuggestionRangeSpan
}

///|
pub impl IsSuggestionRangeSpan for SuggestionRangeSpan with fn as_suggestion_range_span(
  self,
) {
  self
}

///|
pub extend SuggestionRangeSpan with IsSuggestionRangeSpan::{
  as_suggestion_range_span,
}

///|
pub impl @AndroidOs.IsParcelable for SuggestionRangeSpan with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SuggestionRangeSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for SuggestionRangeSpan with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend SuggestionRangeSpan with @AndroidText.IsParcelableSpan::{
  as_parcelable_span,
}

///|
pub impl IsCharacterStyle for SuggestionRangeSpan with fn as_character_style(
  self,
) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend SuggestionRangeSpan with IsCharacterStyle::{as_character_style}

///|
pub impl @JavaLang.IsObject for SuggestionRangeSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SuggestionRangeSpan with @JavaLang.IsObject::{as_object}

///|
let f_suggestion_range_span__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/style/SuggestionRangeSpan", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/text/style/SuggestionRangeSpan;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionRangeSpan#CREATOR>
pub fn SuggestionRangeSpan::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_suggestion_range_span__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn SuggestionRangeSpan::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_suggestion_range_span__background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionRangeSpan", b"getBackgroundColor", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionRangeSpan#getBackgroundColor()>
pub fn SuggestionRangeSpan::background_color(
  self : SuggestionRangeSpan,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_suggestion_range_span__background_color.invoke_i32_0(self.0)
  value
}

///|
pub fn SuggestionRangeSpan::background_color_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_suggestion_range_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionRangeSpan", b"describeContents", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionRangeSpan#describeContents()>
pub fn SuggestionRangeSpan::describe_contents(
  self : SuggestionRangeSpan,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_suggestion_range_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn SuggestionRangeSpan::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_suggestion_range_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionRangeSpan", b"<init>", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionRangeSpan#SuggestionRangeSpan()>
pub fn SuggestionRangeSpan::new() -> SuggestionRangeSpan raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_suggestion_range_span__new.invoke_new_0()
  match made {
    Some(obj) => SuggestionRangeSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SuggestionRangeSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SuggestionRangeSpan::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_suggestion_range_span__set_background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionRangeSpan", b"setBackgroundColor", b"(I)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionRangeSpan#setBackgroundColor(int)>
pub fn SuggestionRangeSpan::set_background_color(
  self : SuggestionRangeSpan,
  background_color : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_suggestion_range_span__set_background_color.invoke_void_i32(
    self.0,
    background_color,
  )
}

///|
pub fn SuggestionRangeSpan::set_background_color_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_suggestion_range_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionRangeSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionRangeSpan#getSpanTypeId()>
pub fn SuggestionRangeSpan::span_type_id(
  self : SuggestionRangeSpan,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_suggestion_range_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
pub fn SuggestionRangeSpan::span_type_id_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_suggestion_range_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionRangeSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionRangeSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] SuggestionRangeSpan::update_draw_state(
  self : SuggestionRangeSpan,
  tp : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_suggestion_range_span__update_draw_state.invoke_void_obj(
    self.0,
    tp.as_text_paint().as_jobject(),
  )
}

///|
pub fn SuggestionRangeSpan::update_draw_state_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_suggestion_range_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/SuggestionRangeSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/SuggestionRangeSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SuggestionRangeSpan::write_to_parcel(
  self : SuggestionRangeSpan,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_suggestion_range_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn SuggestionRangeSpan::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] SuggestionRangeSpan::cast(
  obj : T,
) -> SuggestionRangeSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/CharacterStyle#getUnderlying()>
pub fn SuggestionRangeSpan::underlying(
  self : SuggestionRangeSpan,
) -> CharacterStyle? {
  self.as_character_style().underlying()
}
