///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/UtteranceProgressListener>
/// java: android.speech.tts.UtteranceProgressListener
pub struct UtteranceProgressListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UtteranceProgressListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UtteranceProgressListener with fn from_jobject(
  obj,
) {
  UtteranceProgressListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for UtteranceProgressListener with fn static_class_name() {
  Some(b"android/speech/tts/UtteranceProgressListener")
}

///|
pub impl Eq for UtteranceProgressListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UtteranceProgressListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UtteranceProgressListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UtteranceProgressListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UtteranceProgressListener with Eq::{equal, not_equal}

///|
pub extend UtteranceProgressListener with Hash::{hash_combine, hash}

///|
pub extend UtteranceProgressListener with Show::{output, to_string}

///|
pub impl @debug.Debug for UtteranceProgressListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UtteranceProgressListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UtteranceProgressListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsUtteranceProgressListener {
  fn as_utterance_progress_listener(Self) -> UtteranceProgressListener
}

///|
pub impl IsUtteranceProgressListener for UtteranceProgressListener with fn as_utterance_progress_listener(
  self,
) {
  self
}

///|
pub extend UtteranceProgressListener with IsUtteranceProgressListener::{
  as_utterance_progress_listener,
}

///|
pub impl @JavaLang.IsObject for UtteranceProgressListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UtteranceProgressListener with @JavaLang.IsObject::{as_object}

///|
let m_utterance_progress_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/UtteranceProgressListener", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/UtteranceProgressListener#UtteranceProgressListener()>
pub fn UtteranceProgressListener::new() -> UtteranceProgressListener {
  let made = m_utterance_progress_listener__new.invoke_new_0()
  match made {
    Some(obj) => UtteranceProgressListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UtteranceProgressListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_utterance_progress_listener__on_audio_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/UtteranceProgressListener", b"onAudioAvailable", b"(Ljava/lang/String;[B)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/UtteranceProgressListener#onAudioAvailable(java.lang.String,%20byte[])>
pub fn UtteranceProgressListener::on_audio_available(
  self : UtteranceProgressListener,
  utterance_id : String,
  audio : @JniRuntime.JByteArray,
) -> Unit {
  let args = m_utterance_progress_listener__on_audio_available.borrow_args(2)
  args.set_string(0, utterance_id)
  let held1 = audio.as_jobject()
  args.set_obj(1, held1)
  m_utterance_progress_listener__on_audio_available.invoke_void(self.0, args)
  args.drop_locals()
  m_utterance_progress_listener__on_audio_available.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_utterance_progress_listener__on_begin_synthesis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/UtteranceProgressListener", b"onBeginSynthesis", b"(Ljava/lang/String;III)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/UtteranceProgressListener#onBeginSynthesis(java.lang.String,%20int,%20int,%20int)>
pub fn UtteranceProgressListener::on_begin_synthesis(
  self : UtteranceProgressListener,
  utterance_id : String,
  sample_rate_in_hz : Int32,
  audio_format : Int32,
  channel_count : Int32,
) -> Unit {
  let args = m_utterance_progress_listener__on_begin_synthesis.borrow_args(4)
  args.set_string(0, utterance_id)
  args.set_i32(1, sample_rate_in_hz)
  args.set_i32(2, audio_format)
  args.set_i32(3, channel_count)
  m_utterance_progress_listener__on_begin_synthesis.invoke_void(self.0, args)
  args.drop_locals()
  m_utterance_progress_listener__on_begin_synthesis.release_args()
}

///|
let m_utterance_progress_listener__on_done : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/UtteranceProgressListener", b"onDone", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/UtteranceProgressListener#onDone(java.lang.String)>
pub fn UtteranceProgressListener::on_done(
  self : UtteranceProgressListener,
  arg0 : String,
) -> Unit {
  let args = m_utterance_progress_listener__on_done.borrow_args(1)
  args.set_string(0, arg0)
  m_utterance_progress_listener__on_done.invoke_void(self.0, args)
  args.drop_locals()
  m_utterance_progress_listener__on_done.release_args()
}

///|
let m_utterance_progress_listener__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/UtteranceProgressListener", b"onError", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/UtteranceProgressListener#onError(java.lang.String)>
pub fn UtteranceProgressListener::on_error(
  self : UtteranceProgressListener,
  arg0 : String,
) -> Unit {
  let args = m_utterance_progress_listener__on_error.borrow_args(1)
  args.set_string(0, arg0)
  m_utterance_progress_listener__on_error.invoke_void(self.0, args)
  args.drop_locals()
  m_utterance_progress_listener__on_error.release_args()
}

///|
let m_utterance_progress_listener__on_error_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/UtteranceProgressListener", b"onError", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/UtteranceProgressListener#onError(java.lang.String,%20int)>
pub fn UtteranceProgressListener::on_error_int(
  self : UtteranceProgressListener,
  utterance_id : String,
  error_code : Int32,
) -> Unit {
  let args = m_utterance_progress_listener__on_error_int.borrow_args(2)
  args.set_string(0, utterance_id)
  args.set_i32(1, error_code)
  m_utterance_progress_listener__on_error_int.invoke_void(self.0, args)
  args.drop_locals()
  m_utterance_progress_listener__on_error_int.release_args()
}

///|
let m_utterance_progress_listener__on_range_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/UtteranceProgressListener", b"onRangeStart", b"(Ljava/lang/String;III)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/UtteranceProgressListener#onRangeStart(java.lang.String,%20int,%20int,%20int)>
pub fn UtteranceProgressListener::on_range_start(
  self : UtteranceProgressListener,
  utterance_id : String,
  start : Int32,
  end : Int32,
  frame : Int32,
) -> Unit {
  let args = m_utterance_progress_listener__on_range_start.borrow_args(4)
  args.set_string(0, utterance_id)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_i32(3, frame)
  m_utterance_progress_listener__on_range_start.invoke_void(self.0, args)
  args.drop_locals()
  m_utterance_progress_listener__on_range_start.release_args()
}

///|
let m_utterance_progress_listener__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/UtteranceProgressListener", b"onStart", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/UtteranceProgressListener#onStart(java.lang.String)>
pub fn UtteranceProgressListener::on_start(
  self : UtteranceProgressListener,
  arg0 : String,
) -> Unit {
  let args = m_utterance_progress_listener__on_start.borrow_args(1)
  args.set_string(0, arg0)
  m_utterance_progress_listener__on_start.invoke_void(self.0, args)
  args.drop_locals()
  m_utterance_progress_listener__on_start.release_args()
}

///|
let m_utterance_progress_listener__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/UtteranceProgressListener", b"onStop", b"(Ljava/lang/String;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/UtteranceProgressListener#onStop(java.lang.String,%20boolean)>
pub fn UtteranceProgressListener::on_stop(
  self : UtteranceProgressListener,
  utterance_id : String,
  interrupted : Bool,
) -> Unit {
  let args = m_utterance_progress_listener__on_stop.borrow_args(2)
  args.set_string(0, utterance_id)
  args.set_bool(1, interrupted)
  m_utterance_progress_listener__on_stop.invoke_void(self.0, args)
  args.drop_locals()
  m_utterance_progress_listener__on_stop.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] UtteranceProgressListener::cast(
  obj : T,
) -> UtteranceProgressListener? {
  @JniRuntime.cast(obj.as_jobject())
}
