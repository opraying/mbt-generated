///|
/// Docs: <https://developer.android.com/reference/android/text/style/ForegroundColorSpan>
/// java: android.text.style.ForegroundColorSpan
pub struct ForegroundColorSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ForegroundColorSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ForegroundColorSpan with fn from_jobject(
  obj,
) {
  ForegroundColorSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for ForegroundColorSpan with fn static_class_name() {
  Some(b"android/text/style/ForegroundColorSpan")
}

///|
pub impl Eq for ForegroundColorSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ForegroundColorSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ForegroundColorSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ForegroundColorSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ForegroundColorSpan with Eq::{equal, not_equal}

///|
pub extend ForegroundColorSpan with Hash::{hash_combine, hash}

///|
pub extend ForegroundColorSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for ForegroundColorSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ForegroundColorSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ForegroundColorSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsForegroundColorSpan {
  fn as_foreground_color_span(Self) -> ForegroundColorSpan
}

///|
pub impl IsForegroundColorSpan for ForegroundColorSpan with fn as_foreground_color_span(
  self,
) {
  self
}

///|
pub extend ForegroundColorSpan with IsForegroundColorSpan::{
  as_foreground_color_span,
}

///|
pub impl @AndroidOs.IsParcelable for ForegroundColorSpan with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ForegroundColorSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for ForegroundColorSpan with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend ForegroundColorSpan with @AndroidText.IsParcelableSpan::{
  as_parcelable_span,
}

///|
pub impl IsCharacterStyle for ForegroundColorSpan with fn as_character_style(
  self,
) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend ForegroundColorSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsUpdateAppearance for ForegroundColorSpan with fn as_update_appearance(
  self,
) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend ForegroundColorSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl @JavaLang.IsObject for ForegroundColorSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ForegroundColorSpan with @JavaLang.IsObject::{as_object}

///|
let m_foreground_color_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ForegroundColorSpan", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ForegroundColorSpan#describeContents()>
pub fn ForegroundColorSpan::describe_contents(
  self : ForegroundColorSpan,
) -> Int32 {
  let value = m_foreground_color_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_foreground_color_span__foreground_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ForegroundColorSpan", b"getForegroundColor", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ForegroundColorSpan#getForegroundColor()>
pub fn ForegroundColorSpan::foreground_color(
  self : ForegroundColorSpan,
) -> Int32 {
  let value = m_foreground_color_span__foreground_color.invoke_i32_0(self.0)
  value
}

///|
let m_foreground_color_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ForegroundColorSpan", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ForegroundColorSpan#ForegroundColorSpan(int)>
pub fn ForegroundColorSpan::new(color : Int32) -> ForegroundColorSpan {
  let made = m_foreground_color_span__new.invoke_new_i32(color)
  match made {
    Some(obj) => ForegroundColorSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ForegroundColorSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_foreground_color_span__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ForegroundColorSpan", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ForegroundColorSpan#ForegroundColorSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ForegroundColorSpan::new_parcel(
  src : T,
) -> ForegroundColorSpan {
  let made = m_foreground_color_span__new_parcel.invoke_new_obj(
    src.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => ForegroundColorSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ForegroundColorSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_foreground_color_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ForegroundColorSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ForegroundColorSpan#getSpanTypeId()>
pub fn ForegroundColorSpan::span_type_id(self : ForegroundColorSpan) -> Int32 {
  let value = m_foreground_color_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_foreground_color_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ForegroundColorSpan", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ForegroundColorSpan#toString()>
pub fn ForegroundColorSpan::to_string_(self : ForegroundColorSpan) -> String? {
  let value = m_foreground_color_span__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_foreground_color_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ForegroundColorSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ForegroundColorSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] ForegroundColorSpan::update_draw_state(
  self : ForegroundColorSpan,
  text_paint : T,
) -> Unit {
  m_foreground_color_span__update_draw_state.invoke_void_obj(
    self.0,
    text_paint.as_text_paint().as_jobject(),
  )
}

///|
let m_foreground_color_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ForegroundColorSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ForegroundColorSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ForegroundColorSpan::write_to_parcel(
  self : ForegroundColorSpan,
  dest : T,
  flags : Int32,
) -> Unit {
  m_foreground_color_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ForegroundColorSpan::cast(
  obj : T,
) -> ForegroundColorSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/CharacterStyle#getUnderlying()>
pub fn ForegroundColorSpan::underlying(
  self : ForegroundColorSpan,
) -> CharacterStyle? {
  self.as_character_style().underlying()
}
