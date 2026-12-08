///|
/// JetPlayer provides access to JET content playback and control.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer>
/// java: android.media.JetPlayer
pub struct JetPlayer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JetPlayer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JetPlayer with fn from_jobject(obj) {
  JetPlayer(obj)
}

///|
pub impl @JniRuntime.JavaObject for JetPlayer with fn static_class_name() {
  Some(b"android/media/JetPlayer")
}

///|
pub impl Eq for JetPlayer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JetPlayer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JetPlayer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JetPlayer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JetPlayer with Eq::{equal, not_equal}

///|
pub extend JetPlayer with Hash::{hash_combine, hash}

///|
pub extend JetPlayer with Show::{output, to_string}

///|
pub impl @debug.Debug for JetPlayer with fn to_repr(self) {
  @debug.Repr::opaque_("JetPlayer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend JetPlayer with @debug.Debug::{to_repr}

///|
pub(open) trait IsJetPlayer {
  fn as_jet_player(Self) -> JetPlayer
}

///|
pub impl IsJetPlayer for JetPlayer with fn as_jet_player(self) {
  self
}

///|
pub extend JetPlayer with IsJetPlayer::{as_jet_player}

///|
pub impl @JavaLang.IsObject for JetPlayer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JetPlayer with @JavaLang.IsObject::{as_object}

///|
let m_jet_player__clear_queue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"clearQueue", b"()Z", false,
)

///|
/// Empties the segment queue, and clears all clips that are scheduled for playback.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#clearQueue()>
pub fn JetPlayer::clear_queue(self : JetPlayer) -> Bool {
  let value = m_jet_player__clear_queue.invoke_bool_0(self.0)
  value
}

///|
let m_jet_player__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Cloning a JetPlayer instance is not supported.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#clone()>
pub fn JetPlayer::clone(
  self : JetPlayer,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_jet_player__clone.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_jet_player__close_jet_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"closeJetFile", b"()Z", false,
)

///|
/// Closes the resource containing the JET content.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#closeJetFile()>
pub fn JetPlayer::close_jet_file(self : JetPlayer) -> Bool {
  let value = m_jet_player__close_jet_file.invoke_bool_0(self.0)
  value
}

///|
let m_jet_player__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#finalize()>
pub fn JetPlayer::finalize(self : JetPlayer) -> Unit {
  m_jet_player__finalize.invoke_void_0(self.0)
}

///|
let m_jet_player__jet_player : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"getJetPlayer", b"()Landroid/media/JetPlayer;", true,
)

///|
/// Factory method for the JetPlayer class.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#getJetPlayer()>
pub fn JetPlayer::jet_player() -> JetPlayer? {
  let value = m_jet_player__jet_player.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(JetPlayer::from_jobject(obj))
  }
}

///|
let m_jet_player__load_jet_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"loadJetFile", b"(Landroid/content/res/AssetFileDescriptor;)Z",
  false,
)

///|
/// Loads a .jet file from an asset file descriptor.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#loadJetFile(android.content.res.AssetFileDescriptor)>
pub fn[T : @AndroidContentRes.IsAssetFileDescriptor] JetPlayer::load_jet_file(
  self : JetPlayer,
  afd : T,
) -> Bool {
  let value = m_jet_player__load_jet_file.invoke_bool_obj(
    self.0,
    afd.as_asset_file_descriptor().as_jobject(),
  )
  value
}

///|
let m_jet_player__load_jet_file_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"loadJetFile", b"(Ljava/lang/String;)Z", false,
)

///|
/// Loads a .jet file from a given path.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#loadJetFile(java.lang.String)>
pub fn JetPlayer::load_jet_file_string(self : JetPlayer, path : String) -> Bool {
  let args = m_jet_player__load_jet_file_string.borrow_args(1)
  args.set_string(0, path)
  let value = m_jet_player__load_jet_file_string.invoke_bool(self.0, args)
  args.drop_locals()
  m_jet_player__load_jet_file_string.release_args()
  value
}

///|
let m_jet_player__max_tracks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"getMaxTracks", b"()I", true,
)

///|
/// Gets the maximum number of simultaneous MIDI tracks supported by JetPlayer.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#getMaxTracks()>
pub fn JetPlayer::max_tracks() -> Int32 {
  let value = m_jet_player__max_tracks.invoke_static_i32_0()
  value
}

///|
let m_jet_player__pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"pause", b"()Z", false,
)

///|
/// Pauses the playback of the JET segment queue.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#pause()>
pub fn JetPlayer::pause(self : JetPlayer) -> Bool {
  let value = m_jet_player__pause.invoke_bool_0(self.0)
  value
}

///|
let m_jet_player__play : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"play", b"()Z", false,
)

///|
/// Starts playing the JET segment queue.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#play()>
pub fn JetPlayer::play(self : JetPlayer) -> Bool {
  let value = m_jet_player__play.invoke_bool_0(self.0)
  value
}

///|
let m_jet_player__queue_jet_segment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"queueJetSegment", b"(IIIIIB)Z", false,
)

///|
/// Queues the specified segment in the JET queue.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#queueJetSegment(int,%20int,%20int,%20int,%20int,%20byte)>
pub fn JetPlayer::queue_jet_segment(
  self : JetPlayer,
  segment_num : Int32,
  lib_num : Int32,
  repeat_count : Int32,
  transpose : Int32,
  mute_flags : Int32,
  user_id : Byte,
) -> Bool {
  let args = m_jet_player__queue_jet_segment.borrow_args(6)
  args.set_i32(0, segment_num)
  args.set_i32(1, lib_num)
  args.set_i32(2, repeat_count)
  args.set_i32(3, transpose)
  args.set_i32(4, mute_flags)
  args.set_byte(5, user_id)
  let value = m_jet_player__queue_jet_segment.invoke_bool(self.0, args)
  m_jet_player__queue_jet_segment.release_args()
  value
}

///|
let m_jet_player__queue_jet_segment_mute_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"queueJetSegmentMuteArray", b"(IIII[ZB)Z", false,
)

///|
/// Queues the specified segment in the JET queue.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#queueJetSegmentMuteArray(int,%20int,%20int,%20int,%20boolean[],%20byte)>
pub fn JetPlayer::queue_jet_segment_mute_array(
  self : JetPlayer,
  segment_num : Int32,
  lib_num : Int32,
  repeat_count : Int32,
  transpose : Int32,
  mute_array : @JniRuntime.JBooleanArray,
  user_id : Byte,
) -> Bool {
  let args = m_jet_player__queue_jet_segment_mute_array.borrow_args(6)
  args.set_i32(0, segment_num)
  args.set_i32(1, lib_num)
  args.set_i32(2, repeat_count)
  args.set_i32(3, transpose)
  let held4 = mute_array.as_jobject()
  args.set_obj(4, held4)
  args.set_byte(5, user_id)
  let value = m_jet_player__queue_jet_segment_mute_array.invoke_bool(
    self.0,
    args,
  )
  m_jet_player__queue_jet_segment_mute_array.release_args()
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_jet_player__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"release", b"()V", false,
)

///|
/// Stops the current JET playback, and releases all associated native resources.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#release()>
pub fn JetPlayer::release(self : JetPlayer) -> Unit {
  m_jet_player__release.invoke_void_0(self.0)
}

///|
let m_jet_player__set_event_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"setEventListener", b"(Landroid/media/JetPlayer$OnJetEventListener;)V",
  false,
)

///|
/// Sets the listener JetPlayer notifies when a JET event is generated by the rendering and playback engine.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#setEventListener(android.media.JetPlayer.OnJetEventListener)>
pub fn[T : IsJetPlayer_OnJetEventListener] JetPlayer::set_event_listener(
  self : JetPlayer,
  listener : T,
) -> Unit {
  m_jet_player__set_event_listener.invoke_void_obj(
    self.0,
    listener.as_jet_player_on_jet_event_listener().as_jobject(),
  )
}

///|
let m_jet_player__set_event_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"setEventListener", b"(Landroid/media/JetPlayer$OnJetEventListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Sets the listener JetPlayer notifies when a JET event is generated by the rendering and playback engine.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#setEventListener(android.media.JetPlayer.OnJetEventListener,%20android.os.Handler)>
pub fn[T0 : IsJetPlayer_OnJetEventListener, T1 : @AndroidOs.IsHandler] JetPlayer::set_event_listener_handler(
  self : JetPlayer,
  listener : T0,
  handler : T1,
) -> Unit {
  m_jet_player__set_event_listener_handler.invoke_void_obj_obj(
    self.0,
    listener.as_jet_player_on_jet_event_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
let m_jet_player__set_mute_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"setMuteArray", b"([ZZ)Z", false,
)

///|
/// Modifies the mute flags for the current active segment.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#setMuteArray(boolean[],%20boolean)>
pub fn JetPlayer::set_mute_array(
  self : JetPlayer,
  mute_array : @JniRuntime.JBooleanArray,
  sync : Bool,
) -> Bool {
  let value = m_jet_player__set_mute_array.invoke_bool_obj_bool(
    self.0,
    mute_array.as_jobject(),
    sync,
  )
  value
}

///|
let m_jet_player__set_mute_flag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"setMuteFlag", b"(IZZ)Z", false,
)

///|
/// Mutes or unmutes a single track.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#setMuteFlag(int,%20boolean,%20boolean)>
pub fn JetPlayer::set_mute_flag(
  self : JetPlayer,
  track_id : Int32,
  mute_flag : Bool,
  sync : Bool,
) -> Bool {
  let args = m_jet_player__set_mute_flag.borrow_args(3)
  args.set_i32(0, track_id)
  args.set_bool(1, mute_flag)
  args.set_bool(2, sync)
  let value = m_jet_player__set_mute_flag.invoke_bool(self.0, args)
  m_jet_player__set_mute_flag.release_args()
  value
}

///|
let m_jet_player__set_mute_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"setMuteFlags", b"(IZ)Z", false,
)

///|
/// Modifies the mute flags.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#setMuteFlags(int,%20boolean)>
pub fn JetPlayer::set_mute_flags(
  self : JetPlayer,
  mute_flags : Int32,
  sync : Bool,
) -> Bool {
  let args = m_jet_player__set_mute_flags.borrow_args(2)
  args.set_i32(0, mute_flags)
  args.set_bool(1, sync)
  let value = m_jet_player__set_mute_flags.invoke_bool(self.0, args)
  m_jet_player__set_mute_flags.release_args()
  value
}

///|
let m_jet_player__trigger_clip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/JetPlayer", b"triggerClip", b"(I)Z", false,
)

///|
/// Schedules the playback of a clip.
/// Docs: <https://developer.android.com/reference/android/media/JetPlayer#triggerClip(int)>
pub fn JetPlayer::trigger_clip(self : JetPlayer, clip_id : Int32) -> Bool {
  let value = m_jet_player__trigger_clip.invoke_bool_i32(self.0, clip_id)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] JetPlayer::cast(obj : T) -> JetPlayer? {
  @JniRuntime.cast(obj.as_jobject())
}
