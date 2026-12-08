///|
/// This class is used by `CloudMediaProvider` to send `Surface` state updates to picker launched via `MediaStore#ACTION_PICK_IMAGES`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceStateChangedCallback>
/// java: android.provider.CloudMediaProvider$CloudMediaSurfaceStateChangedCallback
pub struct CloudMediaProvider_CloudMediaSurfaceStateChangedCallback(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for CloudMediaProvider_CloudMediaSurfaceStateChangedCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CloudMediaProvider_CloudMediaSurfaceStateChangedCallback with fn from_jobject(
  obj,
) {
  CloudMediaProvider_CloudMediaSurfaceStateChangedCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for CloudMediaProvider_CloudMediaSurfaceStateChangedCallback with fn static_class_name() {
  Some(
    b"android/provider/CloudMediaProvider$CloudMediaSurfaceStateChangedCallback",
  )
}

///|
pub impl Eq for CloudMediaProvider_CloudMediaSurfaceStateChangedCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CloudMediaProvider_CloudMediaSurfaceStateChangedCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CloudMediaProvider_CloudMediaSurfaceStateChangedCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CloudMediaProvider_CloudMediaSurfaceStateChangedCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CloudMediaProvider_CloudMediaSurfaceStateChangedCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend CloudMediaProvider_CloudMediaSurfaceStateChangedCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CloudMediaProvider_CloudMediaSurfaceStateChangedCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CloudMediaProvider_CloudMediaSurfaceStateChangedCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CloudMediaProvider_CloudMediaSurfaceStateChangedCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CloudMediaProvider_CloudMediaSurfaceStateChangedCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsCloudMediaProvider_CloudMediaSurfaceStateChangedCallback {
  fn as_cloud_media_provider_cloud_media_surface_state_changed_callback(Self) -> CloudMediaProvider_CloudMediaSurfaceStateChangedCallback
}

///|
pub impl IsCloudMediaProvider_CloudMediaSurfaceStateChangedCallback for CloudMediaProvider_CloudMediaSurfaceStateChangedCallback with fn as_cloud_media_provider_cloud_media_surface_state_changed_callback(
  self,
) {
  self
}

///|
pub extend CloudMediaProvider_CloudMediaSurfaceStateChangedCallback with IsCloudMediaProvider_CloudMediaSurfaceStateChangedCallback::{
  as_cloud_media_provider_cloud_media_surface_state_changed_callback,
}

///|
pub impl @JavaLang.IsObject for CloudMediaProvider_CloudMediaSurfaceStateChangedCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CloudMediaProvider_CloudMediaSurfaceStateChangedCallback with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceStateChangedCallback#PLAYBACK_STATE_BUFFERING>
pub const CloudMediaProvider_CloudMediaSurfaceStateChangedCallback_PLAYBACK_STATE_BUFFERING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceStateChangedCallback#PLAYBACK_STATE_COMPLETED>
pub const CloudMediaProvider_CloudMediaSurfaceStateChangedCallback_PLAYBACK_STATE_COMPLETED : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceStateChangedCallback#PLAYBACK_STATE_ERROR_PERMANENT_FAILURE>
pub const CloudMediaProvider_CloudMediaSurfaceStateChangedCallback_PLAYBACK_STATE_ERROR_PERMANENT_FAILURE : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceStateChangedCallback#PLAYBACK_STATE_ERROR_RETRIABLE_FAILURE>
pub const CloudMediaProvider_CloudMediaSurfaceStateChangedCallback_PLAYBACK_STATE_ERROR_RETRIABLE_FAILURE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceStateChangedCallback#PLAYBACK_STATE_MEDIA_SIZE_CHANGED>
pub const CloudMediaProvider_CloudMediaSurfaceStateChangedCallback_PLAYBACK_STATE_MEDIA_SIZE_CHANGED : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceStateChangedCallback#PLAYBACK_STATE_PAUSED>
pub const CloudMediaProvider_CloudMediaSurfaceStateChangedCallback_PLAYBACK_STATE_PAUSED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceStateChangedCallback#PLAYBACK_STATE_READY>
pub const CloudMediaProvider_CloudMediaSurfaceStateChangedCallback_PLAYBACK_STATE_READY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceStateChangedCallback#PLAYBACK_STATE_STARTED>
pub const CloudMediaProvider_CloudMediaSurfaceStateChangedCallback_PLAYBACK_STATE_STARTED : Int32 = 3

///|
let m_cloud_media_provider_cloud_media_surface_state_changed_callback__set_playback_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CloudMediaProvider$CloudMediaSurfaceStateChangedCallback", b"setPlaybackState",
  b"(IILandroid/os/Bundle;)V", false,
)

///|
/// This is called to notify playback state update for a `Surface` on the picker launched via `MediaStore#ACTION_PICK_IMAGES`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/CloudMediaProvider.CloudMediaSurfaceStateChangedCallback#setPlaybackState(int,%20int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CloudMediaProvider_CloudMediaSurfaceStateChangedCallback::set_playback_state(
  self : CloudMediaProvider_CloudMediaSurfaceStateChangedCallback,
  surface_id : Int32,
  playback_state : Int32,
  playback_state_info : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_cloud_media_provider_cloud_media_surface_state_changed_callback__set_playback_state.borrow_args(
    3,
  )
  args.set_i32(0, surface_id)
  args.set_i32(1, playback_state)
  let held2 = match playback_state_info {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  m_cloud_media_provider_cloud_media_surface_state_changed_callback__set_playback_state.invoke_void(
    self.0,
    args,
  )
  m_cloud_media_provider_cloud_media_surface_state_changed_callback__set_playback_state.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn CloudMediaProvider_CloudMediaSurfaceStateChangedCallback::set_playback_state_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] CloudMediaProvider_CloudMediaSurfaceStateChangedCallback::cast(
  obj : T,
) -> CloudMediaProvider_CloudMediaSurfaceStateChangedCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
