///|
/// Docs: <https://developer.android.com/reference/android/text/style/ClickableSpan>
/// java: android.text.style.ClickableSpan
pub struct ClickableSpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ClickableSpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ClickableSpan with fn from_jobject(obj) {
  ClickableSpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for ClickableSpan with fn static_class_name() {
  Some(b"android/text/style/ClickableSpan")
}

///|
pub impl Eq for ClickableSpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ClickableSpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ClickableSpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClickableSpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClickableSpan with Eq::{equal, not_equal}

///|
pub extend ClickableSpan with Hash::{hash_combine, hash}

///|
pub extend ClickableSpan with Show::{output, to_string}

///|
pub impl @debug.Debug for ClickableSpan with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ClickableSpan",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ClickableSpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsClickableSpan {
  fn as_clickable_span(Self) -> ClickableSpan
}

///|
pub impl IsClickableSpan for ClickableSpan with fn as_clickable_span(self) {
  self
}

///|
pub extend ClickableSpan with IsClickableSpan::{as_clickable_span}

///|
pub impl IsCharacterStyle for ClickableSpan with fn as_character_style(self) {
  CharacterStyle::from_jobject(self.0)
}

///|
pub extend ClickableSpan with IsCharacterStyle::{as_character_style}

///|
pub impl IsUpdateAppearance for ClickableSpan with fn as_update_appearance(self) {
  UpdateAppearance::from_jobject(self.0)
}

///|
pub extend ClickableSpan with IsUpdateAppearance::{as_update_appearance}

///|
pub impl @JavaLang.IsObject for ClickableSpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ClickableSpan with @JavaLang.IsObject::{as_object}

///|
let m_clickable_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ClickableSpan", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ClickableSpan#ClickableSpan()>
pub fn ClickableSpan::new() -> ClickableSpan {
  let made = m_clickable_span__new.invoke_new_0()
  match made {
    Some(obj) => ClickableSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClickableSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_clickable_span__on_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ClickableSpan", b"onClick", b"(Landroid/view/View;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ClickableSpan#onClick(android.view.View)>
pub fn[T : @AndroidView.IsView] ClickableSpan::on_click(
  self : ClickableSpan,
  v : T,
) -> Unit {
  m_clickable_span__on_click.invoke_void_obj(self.0, v.as_view().as_jobject())
}

///|
let m_clickable_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ClickableSpan", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ClickableSpan#toString()>
pub fn ClickableSpan::to_string_(self : ClickableSpan) -> String? {
  let value = m_clickable_span__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_clickable_span__update_draw_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/style/ClickableSpan", b"updateDrawState", b"(Landroid/text/TextPaint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/style/ClickableSpan#updateDrawState(android.text.TextPaint)>
pub fn[T : @AndroidText.IsTextPaint] ClickableSpan::update_draw_state(
  self : ClickableSpan,
  ds : T,
) -> Unit {
  m_clickable_span__update_draw_state.invoke_void_obj(
    self.0,
    ds.as_text_paint().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ClickableSpan::cast(
  obj : T,
) -> ClickableSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/style/CharacterStyle#getUnderlying()>
pub fn ClickableSpan::underlying(self : ClickableSpan) -> CharacterStyle? {
  self.as_character_style().underlying()
}
