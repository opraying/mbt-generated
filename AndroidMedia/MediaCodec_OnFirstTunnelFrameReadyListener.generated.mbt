///|
/// Listener to be called when the first output frame has been decoded and is ready to be rendered for a codec configured for tunnel mode with `KEY_AUDIO_SESSION_ID`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.OnFirstTunnelFrameReadyListener>
/// java: android.media.MediaCodec$OnFirstTunnelFrameReadyListener
pub struct MediaCodec_OnFirstTunnelFrameReadyListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodec_OnFirstTunnelFrameReadyListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_OnFirstTunnelFrameReadyListener with fn from_jobject(
  obj,
) {
  MediaCodec_OnFirstTunnelFrameReadyListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_OnFirstTunnelFrameReadyListener with fn static_class_name() {
  Some(b"android/media/MediaCodec$OnFirstTunnelFrameReadyListener")
}

///|
pub impl Eq for MediaCodec_OnFirstTunnelFrameReadyListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodec_OnFirstTunnelFrameReadyListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodec_OnFirstTunnelFrameReadyListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodec_OnFirstTunnelFrameReadyListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodec_OnFirstTunnelFrameReadyListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend MediaCodec_OnFirstTunnelFrameReadyListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MediaCodec_OnFirstTunnelFrameReadyListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MediaCodec_OnFirstTunnelFrameReadyListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaCodec_OnFirstTunnelFrameReadyListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodec_OnFirstTunnelFrameReadyListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMediaCodec_OnFirstTunnelFrameReadyListener {
  fn as_media_codec_on_first_tunnel_frame_ready_listener(Self) -> MediaCodec_OnFirstTunnelFrameReadyListener
}

///|
pub impl IsMediaCodec_OnFirstTunnelFrameReadyListener for MediaCodec_OnFirstTunnelFrameReadyListener with fn as_media_codec_on_first_tunnel_frame_ready_listener(
  self,
) {
  self
}

///|
pub extend MediaCodec_OnFirstTunnelFrameReadyListener with IsMediaCodec_OnFirstTunnelFrameReadyListener::{
  as_media_codec_on_first_tunnel_frame_ready_listener,
}

///|
pub impl @JavaLang.IsObject for MediaCodec_OnFirstTunnelFrameReadyListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodec_OnFirstTunnelFrameReadyListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_codec_on_first_tunnel_frame_ready_listener__on_first_tunnel_frame_ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$OnFirstTunnelFrameReadyListener", b"onFirstTunnelFrameReady",
  b"(Landroid/media/MediaCodec;)V", false,
)

///|
/// Called when the first output frame has been decoded and is ready to be rendered.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.OnFirstTunnelFrameReadyListener#onFirstTunnelFrameReady(android.media.MediaCodec)>
pub fn[T : IsMediaCodec] MediaCodec_OnFirstTunnelFrameReadyListener::on_first_tunnel_frame_ready(
  self : MediaCodec_OnFirstTunnelFrameReadyListener,
  codec : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_media_codec_on_first_tunnel_frame_ready_listener__on_first_tunnel_frame_ready.invoke_void_obj(
    self.0,
    codec.as_media_codec().as_jobject(),
  )
}

///|
pub fn MediaCodec_OnFirstTunnelFrameReadyListener::on_first_tunnel_frame_ready_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodec_OnFirstTunnelFrameReadyListener::cast(
  obj : T,
) -> MediaCodec_OnFirstTunnelFrameReadyListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaCodec$OnFirstTunnelFrameReadyListener.onFirstTunnelFrameReady`.
pub fn MediaCodec_OnFirstTunnelFrameReadyListener::implement(
  on_first_tunnel_frame_ready : (MediaCodec) -> Unit raise?,
) -> MediaCodec_OnFirstTunnelFrameReadyListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaCodec$OnFirstTunnelFrameReadyListener"],
    (__sig, __args) => {
      if __sig == "onFirstTunnelFrameReady(Landroid/media/MediaCodec;)V" &&
        __args.length() >= 1 {
        let __a0 : MediaCodec = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            MediaCodec::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => MediaCodec::from_jobject(obj)
        }
        on_first_tunnel_frame_ready(__a0)
        None
      } else {
        None
      }
    },
  )
  MediaCodec_OnFirstTunnelFrameReadyListener::from_jobject(__proxy)
}
