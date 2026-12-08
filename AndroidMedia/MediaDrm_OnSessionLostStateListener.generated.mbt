///|
/// Interface definition for a callback to be invoked when the session state has been lost and is now invalid
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.OnSessionLostStateListener>
/// java: android.media.MediaDrm$OnSessionLostStateListener
pub struct MediaDrm_OnSessionLostStateListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDrm_OnSessionLostStateListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_OnSessionLostStateListener with fn from_jobject(
  obj,
) {
  MediaDrm_OnSessionLostStateListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_OnSessionLostStateListener with fn static_class_name() {
  Some(b"android/media/MediaDrm$OnSessionLostStateListener")
}

///|
pub impl Eq for MediaDrm_OnSessionLostStateListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDrm_OnSessionLostStateListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDrm_OnSessionLostStateListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDrm_OnSessionLostStateListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDrm_OnSessionLostStateListener with Eq::{equal, not_equal}

///|
pub extend MediaDrm_OnSessionLostStateListener with Hash::{hash_combine, hash}

///|
pub extend MediaDrm_OnSessionLostStateListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDrm_OnSessionLostStateListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaDrm_OnSessionLostStateListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDrm_OnSessionLostStateListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDrm_OnSessionLostStateListener {
  fn as_media_drm_on_session_lost_state_listener(Self) -> MediaDrm_OnSessionLostStateListener
}

///|
pub impl IsMediaDrm_OnSessionLostStateListener for MediaDrm_OnSessionLostStateListener with fn as_media_drm_on_session_lost_state_listener(
  self,
) {
  self
}

///|
pub extend MediaDrm_OnSessionLostStateListener with IsMediaDrm_OnSessionLostStateListener::{
  as_media_drm_on_session_lost_state_listener,
}

///|
pub impl @JavaLang.IsObject for MediaDrm_OnSessionLostStateListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDrm_OnSessionLostStateListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_drm_on_session_lost_state_listener__on_session_lost_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$OnSessionLostStateListener", b"onSessionLostState", b"(Landroid/media/MediaDrm;[B)V",
  false,
)

///|
/// Called when session state has lost state, to inform the app about the condition so it can close the session and open a new one to resume operation.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.OnSessionLostStateListener#onSessionLostState(android.media.MediaDrm,%20byte[])>
pub fn[T : IsMediaDrm] MediaDrm_OnSessionLostStateListener::on_session_lost_state(
  self : MediaDrm_OnSessionLostStateListener,
  md : T,
  session_id : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_drm_on_session_lost_state_listener__on_session_lost_state.invoke_void_obj_obj(
    self.0,
    md.as_media_drm().as_jobject(),
    session_id.as_jobject(),
  )
}

///|
pub fn MediaDrm_OnSessionLostStateListener::on_session_lost_state_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDrm_OnSessionLostStateListener::cast(
  obj : T,
) -> MediaDrm_OnSessionLostStateListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaDrm$OnSessionLostStateListener.onSessionLostState`.
pub fn MediaDrm_OnSessionLostStateListener::implement(
  on_session_lost_state : (MediaDrm, @JniRuntime.JByteArray) -> Unit raise?,
) -> MediaDrm_OnSessionLostStateListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaDrm$OnSessionLostStateListener"],
    (__sig, __args) => {
      if __sig == "onSessionLostState(Landroid/media/MediaDrm;[B)V" &&
        __args.length() >= 2 {
        let __a0 : MediaDrm = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            MediaDrm::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => MediaDrm::from_jobject(obj)
        }
        let __a1 : @JniRuntime.JByteArray = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
        }
        on_session_lost_state(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  MediaDrm_OnSessionLostStateListener::from_jobject(__proxy)
}
