///|
/// Interface definition for a callback to be invoked when the media playback position is queried.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient.OnGetPlaybackPositionListener>
/// java: android.media.RemoteControlClient$OnGetPlaybackPositionListener
pub struct RemoteControlClient_OnGetPlaybackPositionListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for RemoteControlClient_OnGetPlaybackPositionListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteControlClient_OnGetPlaybackPositionListener with fn from_jobject(
  obj,
) {
  RemoteControlClient_OnGetPlaybackPositionListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteControlClient_OnGetPlaybackPositionListener with fn static_class_name() {
  Some(b"android/media/RemoteControlClient$OnGetPlaybackPositionListener")
}

///|
pub impl Eq for RemoteControlClient_OnGetPlaybackPositionListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteControlClient_OnGetPlaybackPositionListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteControlClient_OnGetPlaybackPositionListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteControlClient_OnGetPlaybackPositionListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteControlClient_OnGetPlaybackPositionListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend RemoteControlClient_OnGetPlaybackPositionListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RemoteControlClient_OnGetPlaybackPositionListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RemoteControlClient_OnGetPlaybackPositionListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RemoteControlClient_OnGetPlaybackPositionListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteControlClient_OnGetPlaybackPositionListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsRemoteControlClient_OnGetPlaybackPositionListener {
  fn as_remote_control_client_on_get_playback_position_listener(Self) -> RemoteControlClient_OnGetPlaybackPositionListener
}

///|
pub impl IsRemoteControlClient_OnGetPlaybackPositionListener for RemoteControlClient_OnGetPlaybackPositionListener with fn as_remote_control_client_on_get_playback_position_listener(
  self,
) {
  self
}

///|
pub extend RemoteControlClient_OnGetPlaybackPositionListener with IsRemoteControlClient_OnGetPlaybackPositionListener::{
  as_remote_control_client_on_get_playback_position_listener,
}

///|
pub impl @JavaLang.IsObject for RemoteControlClient_OnGetPlaybackPositionListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteControlClient_OnGetPlaybackPositionListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_remote_control_client_on_get_playback_position_listener__on_get_playback_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RemoteControlClient$OnGetPlaybackPositionListener", b"onGetPlaybackPosition",
  b"()J", false,
)

///|
/// Called on the implementer of the interface to query the current playback position.
/// Docs: <https://developer.android.com/reference/android/media/RemoteControlClient.OnGetPlaybackPositionListener#onGetPlaybackPosition()>
pub fn RemoteControlClient_OnGetPlaybackPositionListener::on_get_playback_position(
  self : RemoteControlClient_OnGetPlaybackPositionListener,
) -> Int64 {
  let value = m_remote_control_client_on_get_playback_position_listener__on_get_playback_position.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteControlClient_OnGetPlaybackPositionListener::cast(
  obj : T,
) -> RemoteControlClient_OnGetPlaybackPositionListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.RemoteControlClient$OnGetPlaybackPositionListener.onGetPlaybackPosition`.
pub fn RemoteControlClient_OnGetPlaybackPositionListener::implement(
  on_get_playback_position : () -> Int64 raise?,
) -> RemoteControlClient_OnGetPlaybackPositionListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/RemoteControlClient$OnGetPlaybackPositionListener"],
    (__sig, _args) => {
      if __sig == "onGetPlaybackPosition()J" {
        Some(@JniRuntime.box_long(on_get_playback_position()))
      } else {
        None
      }
    },
  )
  RemoteControlClient_OnGetPlaybackPositionListener::from_jobject(__proxy)
}
