///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.EngineInfo>
/// java: android.speech.tts.TextToSpeech$EngineInfo
pub struct TextToSpeech_EngineInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextToSpeech_EngineInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextToSpeech_EngineInfo with fn from_jobject(
  obj,
) {
  TextToSpeech_EngineInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextToSpeech_EngineInfo with fn static_class_name() {
  Some(b"android/speech/tts/TextToSpeech$EngineInfo")
}

///|
pub impl Eq for TextToSpeech_EngineInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextToSpeech_EngineInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextToSpeech_EngineInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextToSpeech_EngineInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextToSpeech_EngineInfo with Eq::{equal, not_equal}

///|
pub extend TextToSpeech_EngineInfo with Hash::{hash_combine, hash}

///|
pub extend TextToSpeech_EngineInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for TextToSpeech_EngineInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextToSpeech_EngineInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextToSpeech_EngineInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextToSpeech_EngineInfo {
  fn as_text_to_speech_engine_info(Self) -> TextToSpeech_EngineInfo
}

///|
pub impl IsTextToSpeech_EngineInfo for TextToSpeech_EngineInfo with fn as_text_to_speech_engine_info(
  self,
) {
  self
}

///|
pub extend TextToSpeech_EngineInfo with IsTextToSpeech_EngineInfo::{
  as_text_to_speech_engine_info,
}

///|
pub impl @JavaLang.IsObject for TextToSpeech_EngineInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextToSpeech_EngineInfo with @JavaLang.IsObject::{as_object}

///|
let f_text_to_speech_engine_info__icon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/speech/tts/TextToSpeech$EngineInfo", b"icon", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.EngineInfo#icon>
pub fn TextToSpeech_EngineInfo::get_icon(
  self : TextToSpeech_EngineInfo,
) -> Int32 {
  f_text_to_speech_engine_info__icon.get_i32(self.0)
}

///|
pub fn TextToSpeech_EngineInfo::set_icon(
  self : TextToSpeech_EngineInfo,
  value : Int32,
) -> Unit {
  f_text_to_speech_engine_info__icon.set_i32(self.0, value)
}

///|
let f_text_to_speech_engine_info__label : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/speech/tts/TextToSpeech$EngineInfo", b"label", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.EngineInfo#label>
pub fn TextToSpeech_EngineInfo::get_label(
  self : TextToSpeech_EngineInfo,
) -> String? {
  match f_text_to_speech_engine_info__label.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn TextToSpeech_EngineInfo::set_label(
  self : TextToSpeech_EngineInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_text_to_speech_engine_info__label.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_text_to_speech_engine_info__name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/speech/tts/TextToSpeech$EngineInfo", b"name", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.EngineInfo#name>
pub fn TextToSpeech_EngineInfo::get_name(
  self : TextToSpeech_EngineInfo,
) -> String? {
  match f_text_to_speech_engine_info__name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn TextToSpeech_EngineInfo::set_name(
  self : TextToSpeech_EngineInfo,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_text_to_speech_engine_info__name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_text_to_speech_engine_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech$EngineInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.EngineInfo#EngineInfo()>
pub fn TextToSpeech_EngineInfo::new() -> TextToSpeech_EngineInfo {
  let made = m_text_to_speech_engine_info__new.invoke_new_0()
  match made {
    Some(obj) => TextToSpeech_EngineInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextToSpeech_EngineInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_to_speech_engine_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/TextToSpeech$EngineInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/TextToSpeech.EngineInfo#toString()>
pub fn TextToSpeech_EngineInfo::to_string_(
  self : TextToSpeech_EngineInfo,
) -> String? {
  let value = m_text_to_speech_engine_info__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TextToSpeech_EngineInfo::cast(
  obj : T,
) -> TextToSpeech_EngineInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
