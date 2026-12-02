/// java: android.media.session.MediaSessionManager$RemoteUserInfo
/// shell: name only
pub struct MediaSessionManager_RemoteUserInfo(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MediaSessionManager_RemoteUserInfo with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MediaSessionManager_RemoteUserInfo with from_jobject(obj) {
  MediaSessionManager_RemoteUserInfo(obj)
}

pub impl @JniRuntime.JavaObject for MediaSessionManager_RemoteUserInfo with static_class_name() {
  Some(b"android/media/session/MediaSessionManager$RemoteUserInfo")
}

pub impl Eq for MediaSessionManager_RemoteUserInfo with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MediaSessionManager_RemoteUserInfo with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MediaSessionManager_RemoteUserInfo with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MediaSessionManager_RemoteUserInfo with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MediaSessionManager_RemoteUserInfo with Eq::{equal, not_equal}

pub extend MediaSessionManager_RemoteUserInfo with Hash::{hash_combine, hash}

pub extend MediaSessionManager_RemoteUserInfo with Show::{output, to_string}

pub impl @debug.Debug for MediaSessionManager_RemoteUserInfo with to_repr(self) {
  @debug.Repr::opaque_("MediaSessionManager_RemoteUserInfo", @debug.Repr::literal(self.0.to_string()))
}

pub extend MediaSessionManager_RemoteUserInfo with @debug.Debug::{to_repr}

pub(open) trait IsMediaSessionManager_RemoteUserInfo {
  as_media_session_manager_remote_user_info(Self) -> MediaSessionManager_RemoteUserInfo
}

pub impl IsMediaSessionManager_RemoteUserInfo for MediaSessionManager_RemoteUserInfo with as_media_session_manager_remote_user_info(self) {
  self
}

pub extend MediaSessionManager_RemoteUserInfo with IsMediaSessionManager_RemoteUserInfo::{as_media_session_manager_remote_user_info}

