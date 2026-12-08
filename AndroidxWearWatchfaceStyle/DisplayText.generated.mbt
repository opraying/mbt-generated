///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText>
/// java: androidx.wear.watchface.style.DisplayText
pub struct DisplayText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayText with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayText with fn from_jobject(obj) {
  DisplayText(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayText with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/DisplayText")
}

///|
pub impl Eq for DisplayText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayText with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayText with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayText with Eq::{equal, not_equal}

///|
pub extend DisplayText with Hash::{hash_combine, hash}

///|
pub extend DisplayText with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayText with fn to_repr(self) {
  @debug.Repr::opaque_("DisplayText", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DisplayText with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayText {
  fn as_display_text(Self) -> DisplayText
}

///|
pub impl IsDisplayText for DisplayText with fn as_display_text(self) {
  self
}

///|
pub extend DisplayText with IsDisplayText::{as_display_text}

///|
pub impl @JavaLang.IsObject for DisplayText with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayText with @JavaLang.IsObject::{as_object}

///|
let m_display_text__to_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/DisplayText", b"toCharSequence", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText#toCharSequence()>
pub fn DisplayText::to_char_sequence(
  self : DisplayText,
) -> @JavaLang.CharSequence {
  let value = m_display_text__to_char_sequence.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_display_text__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/DisplayText", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText#toString()>
pub fn DisplayText::to_string_(self : DisplayText) -> String {
  let value = m_display_text__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayText::cast(obj : T) -> DisplayText? {
  @JniRuntime.cast(obj.as_jobject())
}
