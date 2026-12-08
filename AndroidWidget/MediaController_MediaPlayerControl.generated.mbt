///|
/// Docs: <https://developer.android.com/reference/android/widget/MediaController.MediaPlayerControl>
/// java: android.widget.MediaController$MediaPlayerControl
pub struct MediaController_MediaPlayerControl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaController_MediaPlayerControl with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaController_MediaPlayerControl with fn from_jobject(
  obj,
) {
  MediaController_MediaPlayerControl(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaController_MediaPlayerControl with fn static_class_name() {
  Some(b"android/widget/MediaController$MediaPlayerControl")
}

///|
pub impl Eq for MediaController_MediaPlayerControl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaController_MediaPlayerControl with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaController_MediaPlayerControl with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaController_MediaPlayerControl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaController_MediaPlayerControl with Eq::{equal, not_equal}

///|
pub extend MediaController_MediaPlayerControl with Hash::{hash_combine, hash}

///|
pub extend MediaController_MediaPlayerControl with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaController_MediaPlayerControl with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaController_MediaPlayerControl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaController_MediaPlayerControl with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaController_MediaPlayerControl {
  fn as_media_controller_media_player_control(Self) -> MediaController_MediaPlayerControl
}

///|
pub impl IsMediaController_MediaPlayerControl for MediaController_MediaPlayerControl with fn as_media_controller_media_player_control(
  self,
) {
  self
}

///|
pub extend MediaController_MediaPlayerControl with IsMediaController_MediaPlayerControl::{
  as_media_controller_media_player_control,
}

///|
pub impl @JavaLang.IsObject for MediaController_MediaPlayerControl with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaController_MediaPlayerControl with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_controller_media_player_control__audio_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/MediaController$MediaPlayerControl", b"getAudioSessionId", b"()I",
  false,
)

///|
/// Get the audio session id for the player used by this VideoView.
/// Docs: <https://developer.android.com/reference/android/widget/MediaController.MediaPlayerControl#getAudioSessionId()>
pub fn MediaController_MediaPlayerControl::audio_session_id(
  self : MediaController_MediaPlayerControl,
) -> Int32 {
  let value = m_media_controller_media_player_control__audio_session_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_media_controller_media_player_control__buffer_percentage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/MediaController$MediaPlayerControl", b"getBufferPercentage", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/MediaController.MediaPlayerControl#getBufferPercentage()>
pub fn MediaController_MediaPlayerControl::buffer_percentage(
  self : MediaController_MediaPlayerControl,
) -> Int32 {
  let value = m_media_controller_media_player_control__buffer_percentage.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_media_controller_media_player_control__can_pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/MediaController$MediaPlayerControl", b"canPause", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/MediaController.MediaPlayerControl#canPause()>
pub fn MediaController_MediaPlayerControl::can_pause(
  self : MediaController_MediaPlayerControl,
) -> Bool {
  let value = m_media_controller_media_player_control__can_pause.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_media_controller_media_player_control__can_seek_backward : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/MediaController$MediaPlayerControl", b"canSeekBackward", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/MediaController.MediaPlayerControl#canSeekBackward()>
pub fn MediaController_MediaPlayerControl::can_seek_backward(
  self : MediaController_MediaPlayerControl,
) -> Bool {
  let value = m_media_controller_media_player_control__can_seek_backward.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_media_controller_media_player_control__can_seek_forward : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/MediaController$MediaPlayerControl", b"canSeekForward", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/MediaController.MediaPlayerControl#canSeekForward()>
pub fn MediaController_MediaPlayerControl::can_seek_forward(
  self : MediaController_MediaPlayerControl,
) -> Bool {
  let value = m_media_controller_media_player_control__can_seek_forward.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_media_controller_media_player_control__current_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/MediaController$MediaPlayerControl", b"getCurrentPosition", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/MediaController.MediaPlayerControl#getCurrentPosition()>
pub fn MediaController_MediaPlayerControl::current_position(
  self : MediaController_MediaPlayerControl,
) -> Int32 {
  let value = m_media_controller_media_player_control__current_position.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_media_controller_media_player_control__duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/MediaController$MediaPlayerControl", b"getDuration", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/MediaController.MediaPlayerControl#getDuration()>
pub fn MediaController_MediaPlayerControl::duration(
  self : MediaController_MediaPlayerControl,
) -> Int32 {
  let value = m_media_controller_media_player_control__duration.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_media_controller_media_player_control__is_playing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/MediaController$MediaPlayerControl", b"isPlaying", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/MediaController.MediaPlayerControl#isPlaying()>
pub fn MediaController_MediaPlayerControl::is_playing(
  self : MediaController_MediaPlayerControl,
) -> Bool {
  let value = m_media_controller_media_player_control__is_playing.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_media_controller_media_player_control__pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/MediaController$MediaPlayerControl", b"pause", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/MediaController.MediaPlayerControl#pause()>
pub fn MediaController_MediaPlayerControl::pause(
  self : MediaController_MediaPlayerControl,
) -> Unit {
  m_media_controller_media_player_control__pause.invoke_void_0(self.0)
}

///|
let m_media_controller_media_player_control__seek_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/MediaController$MediaPlayerControl", b"seekTo", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/MediaController.MediaPlayerControl#seekTo(int)>
pub fn MediaController_MediaPlayerControl::seek_to(
  self : MediaController_MediaPlayerControl,
  pos : Int32,
) -> Unit {
  m_media_controller_media_player_control__seek_to.invoke_void_i32(self.0, pos)
}

///|
let m_media_controller_media_player_control__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/MediaController$MediaPlayerControl", b"start", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/MediaController.MediaPlayerControl#start()>
pub fn MediaController_MediaPlayerControl::start(
  self : MediaController_MediaPlayerControl,
) -> Unit {
  m_media_controller_media_player_control__start.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaController_MediaPlayerControl::cast(
  obj : T,
) -> MediaController_MediaPlayerControl? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.MediaController$MediaPlayerControl`.
pub fn MediaController_MediaPlayerControl::implement(
  start? : () -> Unit raise?,
  pause? : () -> Unit raise?,
  duration? : () -> Int32 raise?,
  current_position? : () -> Int32 raise?,
  seek_to? : (Int32) -> Unit raise?,
  is_playing? : () -> Bool raise?,
  buffer_percentage? : () -> Int32 raise?,
  can_pause? : () -> Bool raise?,
  can_seek_backward? : () -> Bool raise?,
  can_seek_forward? : () -> Bool raise?,
  audio_session_id? : () -> Int32 raise?,
) -> MediaController_MediaPlayerControl raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/MediaController$MediaPlayerControl"],
    (__sig, __args) => {
      if __sig == "start()V" {
        match start {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "pause()V" {
        match pause {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "getDuration()I" {
        match duration {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "getCurrentPosition()I" {
        match current_position {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "seekTo(I)V" && __args.length() >= 1 {
        match seek_to {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "isPlaying()Z" {
        match is_playing {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else if __sig == "getBufferPercentage()I" {
        match buffer_percentage {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "canPause()Z" {
        match can_pause {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else if __sig == "canSeekBackward()Z" {
        match can_seek_backward {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else if __sig == "canSeekForward()Z" {
        match can_seek_forward {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else if __sig == "getAudioSessionId()I" {
        match audio_session_id {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else {
        None
      }
    },
  )
  MediaController_MediaPlayerControl::from_jobject(__proxy)
}
