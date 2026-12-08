///|
/// Interface definition for a callback to be invoked when the media playback position is requested to be updated.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient.OnPlaybackPositionUpdateListener>
/// java: android.media.RemoteControlClient$OnPlaybackPositionUpdateListener
pub struct RemoteControlClient_OnPlaybackPositionUpdateListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for RemoteControlClient_OnPlaybackPositionUpdateListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteControlClient_OnPlaybackPositionUpdateListener with fn from_jobject(
  obj,
) {
  RemoteControlClient_OnPlaybackPositionUpdateListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteControlClient_OnPlaybackPositionUpdateListener with fn static_class_name() {
  Some(b"android/media/RemoteControlClient$OnPlaybackPositionUpdateListener")
}

///|
pub impl Eq for RemoteControlClient_OnPlaybackPositionUpdateListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteControlClient_OnPlaybackPositionUpdateListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteControlClient_OnPlaybackPositionUpdateListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteControlClient_OnPlaybackPositionUpdateListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteControlClient_OnPlaybackPositionUpdateListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend RemoteControlClient_OnPlaybackPositionUpdateListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RemoteControlClient_OnPlaybackPositionUpdateListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RemoteControlClient_OnPlaybackPositionUpdateListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RemoteControlClient_OnPlaybackPositionUpdateListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteControlClient_OnPlaybackPositionUpdateListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsRemoteControlClient_OnPlaybackPositionUpdateListener {
  fn as_remote_control_client_on_playback_position_update_listener(Self) -> RemoteControlClient_OnPlaybackPositionUpdateListener
}

///|
pub impl IsRemoteControlClient_OnPlaybackPositionUpdateListener for RemoteControlClient_OnPlaybackPositionUpdateListener with fn as_remote_control_client_on_playback_position_update_listener(
  self,
) {
  self
}

///|
pub extend RemoteControlClient_OnPlaybackPositionUpdateListener with IsRemoteControlClient_OnPlaybackPositionUpdateListener::{
  as_remote_control_client_on_playback_position_update_listener,
}

///|
pub impl @JavaLang.IsObject for RemoteControlClient_OnPlaybackPositionUpdateListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteControlClient_OnPlaybackPositionUpdateListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_remote_control_client_on_playback_position_update_listener__on_playback_position_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient$OnPlaybackPositionUpdateListener", b"onPlaybackPositionUpdate",
  b"(J)V", false,
)

///|
/// Called on the implementer to notify it that the playback head should be set at the given position.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient.OnPlaybackPositionUpdateListener#onPlaybackPositionUpdate(long)>
pub fn RemoteControlClient_OnPlaybackPositionUpdateListener::on_playback_position_update(
  self : RemoteControlClient_OnPlaybackPositionUpdateListener,
  new_position_ms : Int64,
) -> Unit {
  m_remote_control_client_on_playback_position_update_listener__on_playback_position_update.invoke_void_i64(
    self.0,
    new_position_ms,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteControlClient_OnPlaybackPositionUpdateListener::cast(
  obj : T,
) -> RemoteControlClient_OnPlaybackPositionUpdateListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.RemoteControlClient$OnPlaybackPositionUpdateListener.onPlaybackPositionUpdate`.
pub fn RemoteControlClient_OnPlaybackPositionUpdateListener::implement(
  on_playback_position_update : (Int64) -> Unit raise?,
) -> RemoteControlClient_OnPlaybackPositionUpdateListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/RemoteControlClient$OnPlaybackPositionUpdateListener"],
    (__sig, __args) => {
      if __sig == "onPlaybackPositionUpdate(J)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_long(__args[0])
        on_playback_position_update(__a0)
        None
      } else {
        None
      }
    },
  )
  RemoteControlClient_OnPlaybackPositionUpdateListener::from_jobject(__proxy)
}
