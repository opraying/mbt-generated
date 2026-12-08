///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisRequest>
/// java: android.speech.tts.SynthesisRequest
pub struct SynthesisRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SynthesisRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SynthesisRequest with fn from_jobject(obj) {
  SynthesisRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for SynthesisRequest with fn static_class_name() {
  Some(b"android/speech/tts/SynthesisRequest")
}

///|
pub impl Eq for SynthesisRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SynthesisRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SynthesisRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SynthesisRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SynthesisRequest with Eq::{equal, not_equal}

///|
pub extend SynthesisRequest with Hash::{hash_combine, hash}

///|
pub extend SynthesisRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for SynthesisRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SynthesisRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SynthesisRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsSynthesisRequest {
  fn as_synthesis_request(Self) -> SynthesisRequest
}

///|
pub impl IsSynthesisRequest for SynthesisRequest with fn as_synthesis_request(
  self,
) {
  self
}

///|
pub extend SynthesisRequest with IsSynthesisRequest::{as_synthesis_request}

///|
pub impl @JavaLang.IsObject for SynthesisRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SynthesisRequest with @JavaLang.IsObject::{as_object}

///|
let m_synthesis_request__caller_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisRequest", b"getCallerUid", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisRequest#getCallerUid()>
pub fn SynthesisRequest::caller_uid(self : SynthesisRequest) -> Int32 {
  let value = m_synthesis_request__caller_uid.invoke_i32_0(self.0)
  value
}

///|
let m_synthesis_request__char_sequence_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisRequest", b"getCharSequenceText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisRequest#getCharSequenceText()>
pub fn SynthesisRequest::char_sequence_text(
  self : SynthesisRequest,
) -> @JavaLang.CharSequence? {
  let value = m_synthesis_request__char_sequence_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_synthesis_request__country : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisRequest", b"getCountry", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisRequest#getCountry()>
pub fn SynthesisRequest::country(self : SynthesisRequest) -> String? {
  let value = m_synthesis_request__country.invoke_string_0(self.0)
  value
}

///|
let m_synthesis_request__language : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisRequest", b"getLanguage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisRequest#getLanguage()>
pub fn SynthesisRequest::language(self : SynthesisRequest) -> String? {
  let value = m_synthesis_request__language.invoke_string_0(self.0)
  value
}

///|
let m_synthesis_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisRequest", b"<init>", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisRequest#SynthesisRequest(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] SynthesisRequest::new(
  text : String,
  params : T,
) -> SynthesisRequest {
  let args = m_synthesis_request__new.borrow_args(2)
  args.set_string(0, text)
  let held1 = params.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let made = m_synthesis_request__new.invoke_new(args)
  args.drop_locals()
  m_synthesis_request__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SynthesisRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SynthesisRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_synthesis_request__new_char_sequence_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisRequest", b"<init>", b"(Ljava/lang/CharSequence;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisRequest#SynthesisRequest(java.lang.CharSequence,%20android.os.Bundle)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidOs.IsBundle] SynthesisRequest::new_char_sequence_bundle(
  text : T0,
  params : T1,
) -> SynthesisRequest {
  let args = m_synthesis_request__new_char_sequence_bundle.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = params.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let made = m_synthesis_request__new_char_sequence_bundle.invoke_new(args)
  m_synthesis_request__new_char_sequence_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SynthesisRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SynthesisRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_synthesis_request__params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisRequest", b"getParams", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisRequest#getParams()>
pub fn SynthesisRequest::params(self : SynthesisRequest) -> @AndroidOs.Bundle? {
  let value = m_synthesis_request__params.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_synthesis_request__pitch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisRequest", b"getPitch", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisRequest#getPitch()>
pub fn SynthesisRequest::pitch(self : SynthesisRequest) -> Int32 {
  let value = m_synthesis_request__pitch.invoke_i32_0(self.0)
  value
}

///|
let m_synthesis_request__speech_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisRequest", b"getSpeechRate", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisRequest#getSpeechRate()>
pub fn SynthesisRequest::speech_rate(self : SynthesisRequest) -> Int32 {
  let value = m_synthesis_request__speech_rate.invoke_i32_0(self.0)
  value
}

///|
let m_synthesis_request__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisRequest", b"getText", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisRequest#getText()>
pub fn SynthesisRequest::text(self : SynthesisRequest) -> String? {
  let value = m_synthesis_request__text.invoke_string_0(self.0)
  value
}

///|
let m_synthesis_request__variant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisRequest", b"getVariant", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisRequest#getVariant()>
pub fn SynthesisRequest::variant(self : SynthesisRequest) -> String? {
  let value = m_synthesis_request__variant.invoke_string_0(self.0)
  value
}

///|
let m_synthesis_request__voice_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisRequest", b"getVoiceName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisRequest#getVoiceName()>
pub fn SynthesisRequest::voice_name(self : SynthesisRequest) -> String? {
  let value = m_synthesis_request__voice_name.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SynthesisRequest::cast(
  obj : T,
) -> SynthesisRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
