///|
/// AudioRecordingMonitor defines an interface implemented by `AudioRecord` and `MediaRecorder` allowing applications to install a callback and be notified of changes in the capture path
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingMonitor>
/// java: android.media.AudioRecordingMonitor
pub struct AudioRecordingMonitor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioRecordingMonitor with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioRecordingMonitor with fn from_jobject(
  obj,
) {
  AudioRecordingMonitor(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioRecordingMonitor with fn static_class_name() {
  Some(b"android/media/AudioRecordingMonitor")
}

///|
pub impl Eq for AudioRecordingMonitor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioRecordingMonitor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioRecordingMonitor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioRecordingMonitor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioRecordingMonitor with Eq::{equal, not_equal}

///|
pub extend AudioRecordingMonitor with Hash::{hash_combine, hash}

///|
pub extend AudioRecordingMonitor with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioRecordingMonitor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioRecordingMonitor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioRecordingMonitor with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioRecordingMonitor {
  fn as_audio_recording_monitor(Self) -> AudioRecordingMonitor
}

///|
pub impl IsAudioRecordingMonitor for AudioRecordingMonitor with fn as_audio_recording_monitor(
  self,
) {
  self
}

///|
pub extend AudioRecordingMonitor with IsAudioRecordingMonitor::{
  as_audio_recording_monitor,
}

///|
pub impl @JavaLang.IsObject for AudioRecordingMonitor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioRecordingMonitor with @JavaLang.IsObject::{as_object}

///|
let m_audio_recording_monitor__active_recording_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecordingMonitor", b"getActiveRecordingConfiguration", b"()Landroid/media/AudioRecordingConfiguration;",
  false,
)

///|
/// Returns the current active audio recording for this audio recorder.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingMonitor#getActiveRecordingConfiguration()>
pub fn AudioRecordingMonitor::active_recording_configuration(
  self : AudioRecordingMonitor,
) -> AudioRecordingConfiguration? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_recording_monitor__active_recording_configuration.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(AudioRecordingConfiguration::from_jobject(obj))
  }
}

///|
pub fn AudioRecordingMonitor::active_recording_configuration_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_recording_monitor__register_audio_recording_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecordingMonitor", b"registerAudioRecordingCallback", b"(Ljava/util/concurrent/Executor;Landroid/media/AudioManager$AudioRecordingCallback;)V",
  false,
)

///|
/// Register a callback to be notified of audio capture changes via a `AudioManager.AudioRecordingCallback`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingMonitor#registerAudioRecordingCallback(java.util.concurrent.Executor,%20android.media.AudioManager.AudioRecordingCallback)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsAudioManager_AudioRecordingCallback,
] AudioRecordingMonitor::register_audio_recording_callback(
  self : AudioRecordingMonitor,
  executor : T0,
  cb : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_audio_recording_monitor__register_audio_recording_callback.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    cb.as_audio_manager_audio_recording_callback().as_jobject(),
  )
}

///|
pub fn AudioRecordingMonitor::register_audio_recording_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_recording_monitor__unregister_audio_recording_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecordingMonitor", b"unregisterAudioRecordingCallback", b"(Landroid/media/AudioManager$AudioRecordingCallback;)V",
  false,
)

///|
/// Unregister an audio recording callback previously registered with `#registerAudioRecordingCallback(Executor, AudioManager.AudioRecordingCallback)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingMonitor#unregisterAudioRecordingCallback(android.media.AudioManager.AudioRecordingCallback)>
pub fn[T : IsAudioManager_AudioRecordingCallback] AudioRecordingMonitor::unregister_audio_recording_callback(
  self : AudioRecordingMonitor,
  cb : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_audio_recording_monitor__unregister_audio_recording_callback.invoke_void_obj(
    self.0,
    cb.as_audio_manager_audio_recording_callback().as_jobject(),
  )
}

///|
pub fn AudioRecordingMonitor::unregister_audio_recording_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioRecordingMonitor::cast(
  obj : T,
) -> AudioRecordingMonitor? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.AudioRecordingMonitor`.
pub fn AudioRecordingMonitor::implement(
  register_audio_recording_callback? : (
    @JavaUtilConcurrent.Executor,
    AudioManager_AudioRecordingCallback,
  ) -> Unit raise?,
  unregister_audio_recording_callback? : (AudioManager_AudioRecordingCallback) -> Unit raise?,
  active_recording_configuration? : () -> AudioRecordingConfiguration? raise?,
) -> AudioRecordingMonitor raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/AudioRecordingMonitor"],
    (__sig, __args) => {
      if __sig ==
        "registerAudioRecordingCallback(Ljava/util/concurrent/Executor;Landroid/media/AudioManager$AudioRecordingCallback;)V" &&
        __args.length() >= 2 {
        match register_audio_recording_callback {
          None => None
          Some(__cb) => {
            let __a0 : @JavaUtilConcurrent.Executor = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @JavaUtilConcurrent.Executor::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) => @JavaUtilConcurrent.Executor::from_jobject(obj)
            }
            let __a1 : AudioManager_AudioRecordingCallback = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                AudioManager_AudioRecordingCallback::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) =>
                AudioManager_AudioRecordingCallback::from_jobject(obj)
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "unregisterAudioRecordingCallback(Landroid/media/AudioManager$AudioRecordingCallback;)V" &&
        __args.length() >= 1 {
        match unregister_audio_recording_callback {
          None => None
          Some(__cb) => {
            let __a0 : AudioManager_AudioRecordingCallback = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                AudioManager_AudioRecordingCallback::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) =>
                AudioManager_AudioRecordingCallback::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "getActiveRecordingConfiguration()Landroid/media/AudioRecordingConfiguration;" {
        match active_recording_configuration {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else {
        None
      }
    },
  )
  AudioRecordingMonitor::from_jobject(__proxy)
}
