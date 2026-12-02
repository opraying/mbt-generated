/// Handles the notification when the JET engine generates an event.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer.OnJetEventListener>
/// java: android.media.JetPlayer$OnJetEventListener
pub struct JetPlayer_OnJetEventListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for JetPlayer_OnJetEventListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for JetPlayer_OnJetEventListener with from_jobject(obj) {
  JetPlayer_OnJetEventListener(obj)
}

pub impl @JniRuntime.JavaObject for JetPlayer_OnJetEventListener with static_class_name() {
  Some(b"android/media/JetPlayer$OnJetEventListener")
}

pub impl Eq for JetPlayer_OnJetEventListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for JetPlayer_OnJetEventListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for JetPlayer_OnJetEventListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend JetPlayer_OnJetEventListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend JetPlayer_OnJetEventListener with Eq::{equal, not_equal}

pub extend JetPlayer_OnJetEventListener with Hash::{hash_combine, hash}

pub extend JetPlayer_OnJetEventListener with Show::{output, to_string}

pub impl @debug.Debug for JetPlayer_OnJetEventListener with to_repr(self) {
  @debug.Repr::opaque_("JetPlayer_OnJetEventListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend JetPlayer_OnJetEventListener with @debug.Debug::{to_repr}

pub(open) trait IsJetPlayer_OnJetEventListener {
  as_jet_player_on_jet_event_listener(Self) -> JetPlayer_OnJetEventListener
}

pub impl IsJetPlayer_OnJetEventListener for JetPlayer_OnJetEventListener with as_jet_player_on_jet_event_listener(self) {
  self
}

pub extend JetPlayer_OnJetEventListener with IsJetPlayer_OnJetEventListener::{as_jet_player_on_jet_event_listener}

pub impl @JavaLang.IsObject for JetPlayer_OnJetEventListener with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend JetPlayer_OnJetEventListener with @JavaLang.IsObject::{as_object}

let m_jet_player_on_jet_event_listener__on_jet_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/JetPlayer$OnJetEventListener", b"onJetEvent", b"(Landroid/media/JetPlayer;SBBBB)V", false)
/// Callback for when the JET engine generates a new event.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer.OnJetEventListener#onJetEvent(android.media.JetPlayer,%20short,%20byte,%20byte,%20byte,%20byte)>
pub fn[T : IsJetPlayer] JetPlayer_OnJetEventListener::on_jet_event(self : JetPlayer_OnJetEventListener, player : T, segment : Int16, track : Byte, channel : Byte, controller : Byte, value : Byte) -> Unit {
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

let m_jet_player_on_jet_event_listener__on_jet_num_queued_segment_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/JetPlayer$OnJetEventListener", b"onJetNumQueuedSegmentUpdate", b"(Landroid/media/JetPlayer;I)V", false)
/// Callback for when JET's number of queued segments is updated.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer.OnJetEventListener#onJetNumQueuedSegmentUpdate(android.media.JetPlayer,%20int)>
pub fn[T : IsJetPlayer] JetPlayer_OnJetEventListener::on_jet_num_queued_segment_update(self : JetPlayer_OnJetEventListener, player : T, nb_segments : Int) -> Unit {
  let args = m_jet_player_on_jet_event_listener__on_jet_num_queued_segment_update.borrow_args(2)
  let held0 = player.as_jet_player().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, nb_segments)
  m_jet_player_on_jet_event_listener__on_jet_num_queued_segment_update.invoke_void(self.0, args)
  m_jet_player_on_jet_event_listener__on_jet_num_queued_segment_update.release_args()
  @JniRuntime.keepalive(held0)
}

let m_jet_player_on_jet_event_listener__on_jet_pause_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/JetPlayer$OnJetEventListener", b"onJetPauseUpdate", b"(Landroid/media/JetPlayer;I)V", false)
/// Callback for when JET pause state is updated.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer.OnJetEventListener#onJetPauseUpdate(android.media.JetPlayer,%20int)>
pub fn[T : IsJetPlayer] JetPlayer_OnJetEventListener::on_jet_pause_update(self : JetPlayer_OnJetEventListener, player : T, paused : Int) -> Unit {
  let args = m_jet_player_on_jet_event_listener__on_jet_pause_update.borrow_args(2)
  let held0 = player.as_jet_player().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, paused)
  m_jet_player_on_jet_event_listener__on_jet_pause_update.invoke_void(self.0, args)
  m_jet_player_on_jet_event_listener__on_jet_pause_update.release_args()
  @JniRuntime.keepalive(held0)
}

let m_jet_player_on_jet_event_listener__on_jet_user_id_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/JetPlayer$OnJetEventListener", b"onJetUserIdUpdate", b"(Landroid/media/JetPlayer;II)V", false)
/// Callback for when JET's currently playing segment's userID is updated.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer.OnJetEventListener#onJetUserIdUpdate(android.media.JetPlayer,%20int,%20int)>
pub fn[T : IsJetPlayer] JetPlayer_OnJetEventListener::on_jet_user_id_update(self : JetPlayer_OnJetEventListener, player : T, user_id : Int, repeat_count : Int) -> Unit {
  let args = m_jet_player_on_jet_event_listener__on_jet_user_id_update.borrow_args(3)
  let held0 = player.as_jet_player().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, user_id)
  args.set_i32(2, repeat_count)
  m_jet_player_on_jet_event_listener__on_jet_user_id_update.invoke_void(self.0, args)
  m_jet_player_on_jet_event_listener__on_jet_user_id_update.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] JetPlayer_OnJetEventListener::cast(obj : T) -> JetPlayer_OnJetEventListener? {
  @JniRuntime.cast(obj.as_jobject())
}

