///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText.CharSequenceDisplayText>
/// java: androidx.wear.watchface.style.DisplayText$CharSequenceDisplayText
pub struct DisplayText_CharSequenceDisplayText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayText_CharSequenceDisplayText with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayText_CharSequenceDisplayText with fn from_jobject(
  obj,
) {
  DisplayText_CharSequenceDisplayText(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayText_CharSequenceDisplayText with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/DisplayText$CharSequenceDisplayText")
}

///|
pub impl Eq for DisplayText_CharSequenceDisplayText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayText_CharSequenceDisplayText with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayText_CharSequenceDisplayText with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayText_CharSequenceDisplayText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayText_CharSequenceDisplayText with Eq::{equal, not_equal}

///|
pub extend DisplayText_CharSequenceDisplayText with Hash::{hash_combine, hash}

///|
pub extend DisplayText_CharSequenceDisplayText with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayText_CharSequenceDisplayText with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DisplayText_CharSequenceDisplayText",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayText_CharSequenceDisplayText with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayText_CharSequenceDisplayText {
  fn as_display_text_char_sequence_display_text(Self) -> DisplayText_CharSequenceDisplayText
}

///|
pub impl IsDisplayText_CharSequenceDisplayText for DisplayText_CharSequenceDisplayText with fn as_display_text_char_sequence_display_text(
  self,
) {
  self
}

///|
pub extend DisplayText_CharSequenceDisplayText with IsDisplayText_CharSequenceDisplayText::{
  as_display_text_char_sequence_display_text,
}

///|
pub impl IsDisplayText for DisplayText_CharSequenceDisplayText with fn as_display_text(
  self,
) {
  DisplayText::from_jobject(self.0)
}

///|
pub extend DisplayText_CharSequenceDisplayText with IsDisplayText::{
  as_display_text,
}

///|
pub impl @JavaLang.IsObject for DisplayText_CharSequenceDisplayText with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayText_CharSequenceDisplayText with @JavaLang.IsObject::{
  as_object,
}

///|
let m_display_text_char_sequence_display_text__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/DisplayText$CharSequenceDisplayText", b"<init>",
  b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText.CharSequenceDisplayText#CharSequenceDisplayText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DisplayText_CharSequenceDisplayText::new(
  char_sequence : T,
) -> DisplayText_CharSequenceDisplayText {
  let made = m_display_text_char_sequence_display_text__new.invoke_new_obj(
    char_sequence.to_char_sequence(),
  )
  match made {
    Some(obj) => DisplayText_CharSequenceDisplayText::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DisplayText_CharSequenceDisplayText::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_display_text_char_sequence_display_text__to_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/DisplayText$CharSequenceDisplayText", b"toCharSequence",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText.CharSequenceDisplayText#toCharSequence()>
pub fn DisplayText_CharSequenceDisplayText::to_char_sequence(
  self : DisplayText_CharSequenceDisplayText,
) -> @JavaLang.CharSequence {
  let value = m_display_text_char_sequence_display_text__to_char_sequence.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayText_CharSequenceDisplayText::cast(
  obj : T,
) -> DisplayText_CharSequenceDisplayText? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/DisplayText#toString()>
pub fn DisplayText_CharSequenceDisplayText::to_string_(
  self : DisplayText_CharSequenceDisplayText,
) -> String {
  self.as_display_text().to_string_()
}
