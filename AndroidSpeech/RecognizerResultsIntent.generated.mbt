///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerResultsIntent>
/// java: android.speech.RecognizerResultsIntent
pub struct RecognizerResultsIntent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecognizerResultsIntent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecognizerResultsIntent with fn from_jobject(
  obj,
) {
  RecognizerResultsIntent(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecognizerResultsIntent with fn static_class_name() {
  Some(b"android/speech/RecognizerResultsIntent")
}

///|
pub impl Eq for RecognizerResultsIntent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecognizerResultsIntent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecognizerResultsIntent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecognizerResultsIntent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecognizerResultsIntent with Eq::{equal, not_equal}

///|
pub extend RecognizerResultsIntent with Hash::{hash_combine, hash}

///|
pub extend RecognizerResultsIntent with Show::{output, to_string}

///|
pub impl @debug.Debug for RecognizerResultsIntent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecognizerResultsIntent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecognizerResultsIntent with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecognizerResultsIntent {
  fn as_recognizer_results_intent(Self) -> RecognizerResultsIntent
}

///|
pub impl IsRecognizerResultsIntent for RecognizerResultsIntent with fn as_recognizer_results_intent(
  self,
) {
  self
}

///|
pub extend RecognizerResultsIntent with IsRecognizerResultsIntent::{
  as_recognizer_results_intent,
}

///|
pub impl @JavaLang.IsObject for RecognizerResultsIntent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecognizerResultsIntent with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerResultsIntent#ACTION_VOICE_SEARCH_RESULTS>
pub const RecognizerResultsIntent_ACTION_VOICE_SEARCH_RESULTS : String = "android.speech.action.VOICE_SEARCH_RESULTS"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerResultsIntent#EXTRA_VOICE_SEARCH_RESULT_HTML>
pub const RecognizerResultsIntent_EXTRA_VOICE_SEARCH_RESULT_HTML : String = "android.speech.extras.VOICE_SEARCH_RESULT_HTML"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerResultsIntent#EXTRA_VOICE_SEARCH_RESULT_HTML_BASE_URLS>
pub const RecognizerResultsIntent_EXTRA_VOICE_SEARCH_RESULT_HTML_BASE_URLS : String = "android.speech.extras.VOICE_SEARCH_RESULT_HTML_BASE_URLS"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerResultsIntent#EXTRA_VOICE_SEARCH_RESULT_HTTP_HEADERS>
pub const RecognizerResultsIntent_EXTRA_VOICE_SEARCH_RESULT_HTTP_HEADERS : String = "android.speech.extras.EXTRA_VOICE_SEARCH_RESULT_HTTP_HEADERS"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerResultsIntent#EXTRA_VOICE_SEARCH_RESULT_STRINGS>
pub const RecognizerResultsIntent_EXTRA_VOICE_SEARCH_RESULT_STRINGS : String = "android.speech.extras.VOICE_SEARCH_RESULT_STRINGS"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerResultsIntent#EXTRA_VOICE_SEARCH_RESULT_URLS>
pub const RecognizerResultsIntent_EXTRA_VOICE_SEARCH_RESULT_URLS : String = "android.speech.extras.VOICE_SEARCH_RESULT_URLS"

///|
/// Docs: <https://developer.android.com/reference/android/speech/RecognizerResultsIntent#URI_SCHEME_INLINE>
pub const RecognizerResultsIntent_URI_SCHEME_INLINE : String = "inline"

///|
pub fn[T : @JniRuntime.JavaObject] RecognizerResultsIntent::cast(
  obj : T,
) -> RecognizerResultsIntent? {
  @JniRuntime.cast(obj.as_jobject())
}
