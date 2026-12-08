///|
/// Docs: <https://developer.android.com/reference/android/text/style/UnderlineSpan>
/// java: android.text.style.UnderlineSpan
pub struct UnderlineSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnderlineSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnderlineSpan with fn from_jobject(obj) {
  UnderlineSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnderlineSpan with fn static_class_name() {
  Some(b"android/text/style/UnderlineSpan")
}

///|
pub impl Eq for UnderlineSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnderlineSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnderlineSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnderlineSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnderlineSpan with Eq::{equal, not_equal}

///|
pub extend UnderlineSpan with Hash::{hash_combine, hash}

///|
pub extend UnderlineSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for UnderlineSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnderlineSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnderlineSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnderlineSpan {
  fn as_underline_span(Self) -> UnderlineSpan
}

///|
pub impl IsUnderlineSpan for UnderlineSpan with fn as_underline_span(self) {
  self
}

///|
pub extend UnderlineSpan with IsUnderlineSpan::{as_underline_span}

///|
pub impl @AndroidOs.IsParcelable for UnderlineSpan with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend UnderlineSpan with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidText.IsParcelableSpan for UnderlineSpan with fn as_parcelable_span(
  self,
) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

///|
pub extend UnderlineSpan with @AndroidText.IsParcelableSpan::{
  as_parcelable_span,
}

///|
pub impl IsCharacterStyle for UnderlineSpan with fn as_character_style(self) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend UnderlineSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsUpdateAppearance for UnderlineSpan with fn as_update_appearance(self) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend UnderlineSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl @JavaLang.IsObject for UnderlineSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnderlineSpan with @JavaLang.IsObject::{as_object}

///|
let m_underline_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/UnderlineSpan", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/UnderlineSpan#describeContents()>
pub fn UnderlineSpan::describe_contents(self : UnderlineSpan) -> Int32 {
  let value = m_underline_span__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_underline_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/UnderlineSpan", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/UnderlineSpan#UnderlineSpan()>
pub fn UnderlineSpan::new() -> UnderlineSpan {
  let made = m_underline_span__new.invoke_new_0()
  match made {
    Some(obj) => UnderlineSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnderlineSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_underline_span__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/UnderlineSpan", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/UnderlineSpan#UnderlineSpan(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] UnderlineSpan::new_parcel(
  src : T,
) -> UnderlineSpan {
  let made = m_underline_span__new_parcel.invoke_new_obj(
    src.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => UnderlineSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnderlineSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_underline_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/UnderlineSpan", b"getSpanTypeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/UnderlineSpan#getSpanTypeId()>
pub fn UnderlineSpan::span_type_id(self : UnderlineSpan) -> Int32 {
  let value = m_underline_span__span_type_id.invoke_i32_0(self.0)
  value
}

///|
let m_underline_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/UnderlineSpan", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/UnderlineSpan#toString()>
pub fn UnderlineSpan::to_string_(self : UnderlineSpan) -> String? {
  let value = m_underline_span__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_underline_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/UnderlineSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/UnderlineSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] UnderlineSpan::update_draw_state(
  self : UnderlineSpan,
  ds : T,
) -> Unit {
  m_underline_span__update_draw_state.invoke_void_obj(
    self.0,
    ds.as_text_paint().as_jobject(),
  )
}

///|
let m_underline_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/UnderlineSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/UnderlineSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] UnderlineSpan::write_to_parcel(
  self : UnderlineSpan,
  dest : T,
  flags : Int32,
) -> Unit {
  m_underline_span__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] UnderlineSpan::cast(
  obj : T,
) -> UnderlineSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/CharacterStyle#getUnderlying()>
pub fn UnderlineSpan::underlying(self : UnderlineSpan) -> CharacterStyle? {
  self.as_character_style().underlying()
}
