///|
/// Docs: <https://developer.android.com/reference/android/text/style/MaskFilterSpan>
/// java: android.text.style.MaskFilterSpan
pub struct MaskFilterSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MaskFilterSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MaskFilterSpan with fn from_jobject(obj) {
  MaskFilterSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for MaskFilterSpan with fn static_class_name() {
  Some(b"android/text/style/MaskFilterSpan")
}

///|
pub impl Eq for MaskFilterSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MaskFilterSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MaskFilterSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MaskFilterSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MaskFilterSpan with Eq::{equal, not_equal}

///|
pub extend MaskFilterSpan with Hash::{hash_combine, hash}

///|
pub extend MaskFilterSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for MaskFilterSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MaskFilterSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MaskFilterSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsMaskFilterSpan {
  fn as_mask_filter_span(Self) -> MaskFilterSpan
}

///|
pub impl IsMaskFilterSpan for MaskFilterSpan with fn as_mask_filter_span(self) {
  self
}

///|
pub extend MaskFilterSpan with IsMaskFilterSpan::{as_mask_filter_span}

///|
pub impl IsCharacterStyle for MaskFilterSpan with fn as_character_style(self) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend MaskFilterSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsUpdateAppearance for MaskFilterSpan with fn as_update_appearance(
  self,
) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend MaskFilterSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl @JavaLang.IsObject for MaskFilterSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MaskFilterSpan with @JavaLang.IsObject::{as_object}

///|
let m_mask_filter_span__mask_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/MaskFilterSpan", b"getMaskFilter", b"()Landroid/graphics/MaskFilter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MaskFilterSpan#getMaskFilter()>
pub fn MaskFilterSpan::mask_filter(
  self : MaskFilterSpan,
) -> @AndroidGraphics.MaskFilter? {
  let value = m_mask_filter_span__mask_filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.MaskFilter::from_jobject(obj))
  }
}

///|
let m_mask_filter_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/MaskFilterSpan", b"<init>", b"(Landroid/graphics/MaskFilter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MaskFilterSpan#MaskFilterSpan(android.graphics.MaskFilter)>
pub fn[T : @AndroidGraphics.IsMaskFilter] MaskFilterSpan::new(
  filter : T,
) -> MaskFilterSpan {
  let made = m_mask_filter_span__new.invoke_new_obj(
    filter.as_mask_filter().as_jobject(),
  )
  match made {
    Some(obj) => MaskFilterSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MaskFilterSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_mask_filter_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/MaskFilterSpan", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MaskFilterSpan#toString()>
pub fn MaskFilterSpan::to_string_(self : MaskFilterSpan) -> String? {
  let value = m_mask_filter_span__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_mask_filter_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/MaskFilterSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/MaskFilterSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] MaskFilterSpan::update_draw_state(
  self : MaskFilterSpan,
  ds : T,
) -> Unit {
  m_mask_filter_span__update_draw_state.invoke_void_obj(
    self.0,
    ds.as_text_paint().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MaskFilterSpan::cast(
  obj : T,
) -> MaskFilterSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/CharacterStyle#getUnderlying()>
pub fn MaskFilterSpan::underlying(self : MaskFilterSpan) -> CharacterStyle? {
  self.as_character_style().underlying()
}
