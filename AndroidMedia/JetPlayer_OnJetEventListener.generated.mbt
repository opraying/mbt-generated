///|
/// Handles the notification when the JET engine generates an event.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer.OnJetEventListener>
/// java: android.media.JetPlayer$OnJetEventListener
pub struct JetPlayer_OnJetEventListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JetPlayer_OnJetEventListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JetPlayer_OnJetEventListener with fn from_jobject(
  obj,
) {
  JetPlayer_OnJetEventListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for JetPlayer_OnJetEventListener with fn static_class_name() {
  Some(b"android/media/JetPlayer$OnJetEventListener")
}

///|
pub impl Eq for JetPlayer_OnJetEventListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JetPlayer_OnJetEventListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JetPlayer_OnJetEventListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JetPlayer_OnJetEventListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JetPlayer_OnJetEventListener with Eq::{equal, not_equal}

///|
pub extend JetPlayer_OnJetEventListener with Hash::{hash_combine, hash}

///|
pub extend JetPlayer_OnJetEventListener with Show::{output, to_string}

///|
pub impl @debug.Debug for JetPlayer_OnJetEventListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "JetPlayer_OnJetEventListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend JetPlayer_OnJetEventListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsJetPlayer_OnJetEventListener {
  fn as_jet_player_on_jet_event_listener(Self) -> JetPlayer_OnJetEventListener
}

///|
pub impl IsJetPlayer_OnJetEventListener for JetPlayer_OnJetEventListener with fn as_jet_player_on_jet_event_listener(
  self,
) {
  self
}

///|
pub extend JetPlayer_OnJetEventListener with IsJetPlayer_OnJetEventListener::{
  as_jet_player_on_jet_event_listener,
}

///|
pub impl @JavaLang.IsObject for JetPlayer_OnJetEventListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JetPlayer_OnJetEventListener with @JavaLang.IsObject::{as_object}

///|
let m_jet_player_on_jet_event_listener__on_jet_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer$OnJetEventListener", b"onJetEvent", b"(Landroid/media/JetPlayer;SBBBB)V",
  false,
)

///|
/// Callback for when the JET engine generates a new event.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer.OnJetEventListener#onJetEvent(android.media.JetPlayer,%20short,%20byte,%20byte,%20byte,%20byte)>
pub fn[T : IsJetPlayer] JetPlayer_OnJetEventListener::on_jet_event(
  self : JetPlayer_OnJetEventListener,
  player : T,
  segment : Int16,
  track : Byte,
  channel : Byte,
  controller : Byte,
  value : Byte,
) -> Unit {
  let args = m_jet_player_on_jet_event_listener__on_jet_event.borrow_args(6)
  let held0 = player.as_jet_player().as_jobject()
  args.set_obj(0, held0)
  args.set_i16(1, segment)
  args.set_byte(2, track)
  args.set_byte(3, channel)
  args.set_byte(4, controller)
  args.set_byte(5, value)
  m_jet_player_on_jet_event_listener__on_jet_event.invoke_void(self.0, args)
  m_jet_player_on_jet_event_listener__on_jet_event.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_jet_player_on_jet_event_listener__on_jet_num_queued_segment_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer$OnJetEventListener", b"onJetNumQueuedSegmentUpdate",
  b"(Landroid/media/JetPlayer;I)V", false,
)

///|
/// Callback for when JET's number of queued segments is updated.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer.OnJetEventListener#onJetNumQueuedSegmentUpdate(android.media.JetPlayer,%20int)>
pub fn[T : IsJetPlayer] JetPlayer_OnJetEventListener::on_jet_num_queued_segment_update(
  self : JetPlayer_OnJetEventListener,
  player : T,
  nb_segments : Int32,
) -> Unit {
  m_jet_player_on_jet_event_listener__on_jet_num_queued_segment_update.invoke_void_obj_i32(
    self.0,
    player.as_jet_player().as_jobject(),
    nb_segments,
  )
}

///|
let m_jet_player_on_jet_event_listener__on_jet_pause_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer$OnJetEventListener", b"onJetPauseUpdate", b"(Landroid/media/JetPlayer;I)V",
  false,
)

///|
/// Callback for when JET pause state is updated.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer.OnJetEventListener#onJetPauseUpdate(android.media.JetPlayer,%20int)>
pub fn[T : IsJetPlayer] JetPlayer_OnJetEventListener::on_jet_pause_update(
  self : JetPlayer_OnJetEventListener,
  player : T,
  paused : Int32,
) -> Unit {
  m_jet_player_on_jet_event_listener__on_jet_pause_update.invoke_void_obj_i32(
    self.0,
    player.as_jet_player().as_jobject(),
    paused,
  )
}

///|
let m_jet_player_on_jet_event_listener__on_jet_user_id_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer$OnJetEventListener", b"onJetUserIdUpdate", b"(Landroid/media/JetPlayer;II)V",
  false,
)

///|
/// Callback for when JET's currently playing segment's userID is updated.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer.OnJetEventListener#onJetUserIdUpdate(android.media.JetPlayer,%20int,%20int)>
pub fn[T : IsJetPlayer] JetPlayer_OnJetEventListener::on_jet_user_id_update(
  self : JetPlayer_OnJetEventListener,
  player : T,
  user_id : Int32,
  repeat_count : Int32,
) -> Unit {
  m_jet_player_on_jet_event_listener__on_jet_user_id_update.invoke_void_obj_i32_i32(
    self.0,
    player.as_jet_player().as_jobject(),
    user_id,
    repeat_count,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] JetPlayer_OnJetEventListener::cast(
  obj : T,
) -> JetPlayer_OnJetEventListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.JetPlayer$OnJetEventListener`.
pub fn JetPlayer_OnJetEventListener::implement(
  on_jet_event? : (JetPlayer?, Int16, Byte, Byte, Byte, Byte) -> Unit raise?,
  on_jet_user_id_update? : (JetPlayer?, Int32, Int32) -> Unit raise?,
  on_jet_num_queued_segment_update? : (JetPlayer?, Int32) -> Unit raise?,
  on_jet_pause_update? : (JetPlayer?, Int32) -> Unit raise?,
) -> JetPlayer_OnJetEventListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/JetPlayer$OnJetEventListener"],
    (__sig, __args) => {
      if __sig == "onJetEvent(Landroid/media/JetPlayer;SBBBB)V" &&
        __args.length() >= 6 {
        match on_jet_event {
          None => None
          Some(__cb) => {
            let __a0 : JetPlayer? = match __args[0] {
              None => None
              Some(obj) => Some(JetPlayer::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_short(__args[1])
            let __a2 = @JniRuntime.unbox_byte(__args[2])
            let __a3 = @JniRuntime.unbox_byte(__args[3])
            let __a4 = @JniRuntime.unbox_byte(__args[4])
            let __a5 = @JniRuntime.unbox_byte(__args[5])
            __cb(__a0, __a1, __a2, __a3, __a4, __a5)
            None
          }
        }
      } else if __sig == "onJetUserIdUpdate(Landroid/media/JetPlayer;II)V" &&
        __args.length() >= 3 {
        match on_jet_user_id_update {
          None => None
          Some(__cb) => {
            let __a0 : JetPlayer? = match __args[0] {
              None => None
              Some(obj) => Some(JetPlayer::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            __cb(__a0, __a1, __a2)
            None
          }
        }
      } else if __sig ==
        "onJetNumQueuedSegmentUpdate(Landroid/media/JetPlayer;I)V" &&
        __args.length() >= 2 {
        match on_jet_num_queued_segment_update {
          None => None
          Some(__cb) => {
            let __a0 : JetPlayer? = match __args[0] {
              None => None
              Some(obj) => Some(JetPlayer::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "onJetPauseUpdate(Landroid/media/JetPlayer;I)V" &&
        __args.length() >= 2 {
        match on_jet_pause_update {
          None => None
          Some(__cb) => {
            let __a0 : JetPlayer? = match __args[0] {
              None => None
              Some(obj) => Some(JetPlayer::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else {
        None
      }
    },
  )
  JetPlayer_OnJetEventListener::from_jobject(__proxy)
}
