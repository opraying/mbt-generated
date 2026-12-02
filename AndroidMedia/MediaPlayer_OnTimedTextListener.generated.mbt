/// Interface definition of a callback to be invoked when a timed text is available for display.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnTimedTextListener>
/// java: android.media.MediaPlayer$OnTimedTextListener
pub struct MediaPlayer_OnTimedTextListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MediaPlayer_OnTimedTextListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MediaPlayer_OnTimedTextListener with from_jobject(obj) {
  MediaPlayer_OnTimedTextListener(obj)
}

pub impl @JniRuntime.JavaObject for MediaPlayer_OnTimedTextListener with static_class_name() {
  Some(b"android/media/MediaPlayer$OnTimedTextListener")
}

pub impl Eq for MediaPlayer_OnTimedTextListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MediaPlayer_OnTimedTextListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MediaPlayer_OnTimedTextListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MediaPlayer_OnTimedTextListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MediaPlayer_OnTimedTextListener with Eq::{equal, not_equal}

pub extend MediaPlayer_OnTimedTextListener with Hash::{hash_combine, hash}

pub extend MediaPlayer_OnTimedTextListener with Show::{output, to_string}

pub impl @debug.Debug for MediaPlayer_OnTimedTextListener with to_repr(self) {
  @debug.Repr::opaque_("MediaPlayer_OnTimedTextListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend MediaPlayer_OnTimedTextListener with @debug.Debug::{to_repr}

pub(open) trait IsMediaPlayer_OnTimedTextListener {
  as_media_player_on_timed_text_listener(Self) -> MediaPlayer_OnTimedTextListener
}

pub impl IsMediaPlayer_OnTimedTextListener for MediaPlayer_OnTimedTextListener with as_media_player_on_timed_text_listener(self) {
  self
}

pub extend MediaPlayer_OnTimedTextListener with IsMediaPlayer_OnTimedTextListener::{as_media_player_on_timed_text_listener}

pub impl @JavaLang.IsObject for MediaPlayer_OnTimedTextListener with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MediaPlayer_OnTimedTextListener with @JavaLang.IsObject::{as_object}

let m_media_player_on_timed_text_listener__on_timed_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaPlayer$OnTimedTextListener", b"onTimedText", b"(Landroid/media/MediaPlayer;Landroid/media/TimedText;)V", false)
/// Called to indicate an avaliable timed text
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnTimedTextListener#onTimedText(android.media.MediaPlayer,%20android.media.TimedText)>
pub fn[T0 : IsMediaPlayer, T1 : IsTimedText] MediaPlayer_OnTimedTextListener::on_timed_text(self : MediaPlayer_OnTimedTextListener, mp : T0, text : T1) -> Unit {
  let args = m_media_player_on_timed_text_listener__on_timed_text.borrow_args(2)
  let held0 = mp.as_media_player().as_jobject()
  args.set_obj(0, held0)
  let held1 = text.as_timed_text().as_jobject()
  args.set_obj(1, held1)
  m_media_player_on_timed_text_listener__on_timed_text.invoke_void(self.0, args)
  m_media_player_on_timed_text_listener__on_timed_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] MediaPlayer_OnTimedTextListener::cast(obj : T) -> MediaPlayer_OnTimedTextListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaPlayer$OnTimedTextListener.onTimedText`.
pub fn MediaPlayer_OnTimedTextListener::implement(on_timed_text : (MediaPlayer?, TimedText?) -> Unit raise?) -> MediaPlayer_OnTimedTextListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/media/MediaPlayer$OnTimedTextListener"], (__sig, __args) => {
    if __sig == "onTimedText(Landroid/media/MediaPlayer;Landroid/media/TimedText;)V" && __args.length() >= 2 {
      let __a0 : MediaPlayer? = match __args[0] {
        None => None
        Some(obj) => Some(MediaPlayer::from_jobject(obj))
      }
      let __a1 : TimedText? = match __args[1] {
        None => None
        Some(obj) => Some(TimedText::from_jobject(obj))
      }
      on_timed_text(__a0, __a1)
      None
    } else {
      None
    }
  })
  MediaPlayer_OnTimedTextListener::from_jobject(__proxy)
}

