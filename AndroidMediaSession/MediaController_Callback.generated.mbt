///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.Callback>
/// java: android.media.session.MediaController$Callback
pub struct MediaController_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaController_Callback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaController_Callback with fn from_jobject(
  obj,
) {
  MediaController_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaController_Callback with fn static_class_name() {
  Some(b"android/media/session/MediaController$Callback")
}

///|
pub impl Eq for MediaController_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaController_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaController_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaController_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaController_Callback with Eq::{equal, not_equal}

///|
pub extend MediaController_Callback with Hash::{hash_combine, hash}

///|
pub extend MediaController_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaController_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaController_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaController_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaController_Callback {
  fn as_media_controller_callback(Self) -> MediaController_Callback
}

///|
pub impl IsMediaController_Callback for MediaController_Callback with fn as_media_controller_callback(
  self,
) {
  self
}

///|
pub extend MediaController_Callback with IsMediaController_Callback::{
  as_media_controller_callback,
}

///|
pub impl @JavaLang.IsObject for MediaController_Callback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaController_Callback with @JavaLang.IsObject::{as_object}

///|
let m_media_controller_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$Callback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.Callback#Callback()>
pub fn MediaController_Callback::new() -> MediaController_Callback {
  let made = m_media_controller_callback__new.invoke_new_0()
  match made {
    Some(obj) => MediaController_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaController_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_controller_callback__on_audio_info_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$Callback", b"onAudioInfoChanged", b"(Landroid/media/session/MediaController$PlaybackInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.Callback#onAudioInfoChanged(android.media.session.MediaController.PlaybackInfo)>
pub fn[T : IsMediaController_PlaybackInfo] MediaController_Callback::on_audio_info_changed(
  self : MediaController_Callback,
  playback_info : T,
) -> Unit {
  m_media_controller_callback__on_audio_info_changed.invoke_void_obj(
    self.0,
    playback_info.as_media_controller_playback_info().as_jobject(),
  )
}

///|
let m_media_controller_callback__on_extras_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$Callback", b"onExtrasChanged", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.Callback#onExtrasChanged(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaController_Callback::on_extras_changed(
  self : MediaController_Callback,
  extras : T?,
) -> Unit {
  let held0 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_media_controller_callback__on_extras_changed.invoke_void_obj(self.0, held0)
}

///|
let m_media_controller_callback__on_metadata_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$Callback", b"onMetadataChanged", b"(Landroid/media/MediaMetadata;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.Callback#onMetadataChanged(android.media.MediaMetadata)>
pub fn MediaController_Callback::on_metadata_changed(
  self : MediaController_Callback,
  metadata : @JniRuntime.JObject?,
) -> Unit {
  let held0 = match metadata {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  m_media_controller_callback__on_metadata_changed.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_media_controller_callback__on_playback_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$Callback", b"onPlaybackStateChanged", b"(Landroid/media/session/PlaybackState;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.Callback#onPlaybackStateChanged(android.media.session.PlaybackState)>
pub fn[T : IsPlaybackState] MediaController_Callback::on_playback_state_changed(
  self : MediaController_Callback,
  state : T?,
) -> Unit {
  let held0 = match state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_playback_state().as_jobject()
  }
  m_media_controller_callback__on_playback_state_changed.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_media_controller_callback__on_queue_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$Callback", b"onQueueChanged", b"(Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/media/session/MediaSession$QueueItem;>;)V
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.Callback#onQueueChanged(java.util.List)>
pub fn[T : @JavaUtil.IsList] MediaController_Callback::on_queue_changed(
  self : MediaController_Callback,
  queue : T?,
) -> Unit {
  let held0 = match queue {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  m_media_controller_callback__on_queue_changed.invoke_void_obj(self.0, held0)
}

///|
let m_media_controller_callback__on_queue_title_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$Callback", b"onQueueTitleChanged", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.Callback#onQueueTitleChanged(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MediaController_Callback::on_queue_title_changed(
  self : MediaController_Callback,
  title : T,
) -> Unit {
  m_media_controller_callback__on_queue_title_changed.invoke_void_obj(
    self.0,
    title.to_char_sequence(),
  )
}

///|
let m_media_controller_callback__on_session_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$Callback", b"onSessionDestroyed", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.Callback#onSessionDestroyed()>
pub fn MediaController_Callback::on_session_destroyed(
  self : MediaController_Callback,
) -> Unit {
  m_media_controller_callback__on_session_destroyed.invoke_void_0(self.0)
}

///|
let m_media_controller_callback__on_session_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$Callback", b"onSessionEvent", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.Callback#onSessionEvent(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaController_Callback::on_session_event(
  self : MediaController_Callback,
  event : String,
  extras : T?,
) -> Unit {
  let args = m_media_controller_callback__on_session_event.borrow_args(2)
  args.set_string(0, event)
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  m_media_controller_callback__on_session_event.invoke_void(self.0, args)
  args.drop_locals()
  m_media_controller_callback__on_session_event.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaController_Callback::cast(
  obj : T,
) -> MediaController_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}
