///|
/// Docs: <https://developer.android.com/reference/android/text/style/CharacterStyle>
/// java: android.text.style.CharacterStyle
pub struct CharacterStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CharacterStyle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CharacterStyle with fn from_jobject(obj) {
  CharacterStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for CharacterStyle with fn static_class_name() {
  Some(b"android/text/style/CharacterStyle")
}

///|
pub impl Eq for CharacterStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CharacterStyle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CharacterStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CharacterStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CharacterStyle with Eq::{equal, not_equal}

///|
pub extend CharacterStyle with Hash::{hash_combine, hash}

///|
pub extend CharacterStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for CharacterStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CharacterStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CharacterStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsCharacterStyle {
  fn as_character_style(Self) -> CharacterStyle
}

///|
pub impl IsCharacterStyle for CharacterStyle with fn as_character_style(self) {
  self
}

///|
pub extend CharacterStyle with IsCharacterStyle::{as_character_style}

///|
pub impl @JavaLang.IsObject for CharacterStyle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CharacterStyle with @JavaLang.IsObject::{as_object}

///|
let m_character_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/CharacterStyle", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/CharacterStyle#CharacterStyle()>
pub fn CharacterStyle::new() -> CharacterStyle {
  let made = m_character_style__new.invoke_new_0()
  match made {
    Some(obj) => CharacterStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CharacterStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_character_style__underlying : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/CharacterStyle", b"getUnderlying", b"()Landroid/text/style/CharacterStyle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/CharacterStyle#getUnderlying()>
pub fn CharacterStyle::underlying(self : CharacterStyle) -> CharacterStyle? {
  let value = m_character_style__underlying.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CharacterStyle::from_jobject(obj))
  }
}

///|
let m_character_style__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/CharacterStyle", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/CharacterStyle#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] CharacterStyle::update_draw_state(
  self : CharacterStyle,
  arg0 : T,
) -> Unit {
  m_character_style__update_draw_state.invoke_void_obj(
    self.0,
    arg0.as_text_paint().as_jobject(),
  )
}

///|
let m_character_style__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/CharacterStyle", b"wrap", b"(Landroid/text/style/CharacterStyle;)Landroid/text/style/CharacterStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/CharacterStyle#wrap(android.text.style.CharacterStyle)>
pub fn[T : IsCharacterStyle] CharacterStyle::wrap(cs : T) -> CharacterStyle? {
  let value = m_character_style__wrap.invoke_static_obj_obj(
    cs.as_character_style().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CharacterStyle::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CharacterStyle::cast(
  obj : T,
) -> CharacterStyle? {
  @JniRuntime.cast(obj.as_jobject())
}
