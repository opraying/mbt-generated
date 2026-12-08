///|
/// Callback interface for being notified that a new stream frame is available.
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture.OnFrameAvailableListener>
/// java: android.graphics.SurfaceTexture$OnFrameAvailableListener
pub struct SurfaceTexture_OnFrameAvailableListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SurfaceTexture_OnFrameAvailableListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SurfaceTexture_OnFrameAvailableListener with fn from_jobject(
  obj,
) {
  SurfaceTexture_OnFrameAvailableListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SurfaceTexture_OnFrameAvailableListener with fn static_class_name() {
  Some(b"android/graphics/SurfaceTexture$OnFrameAvailableListener")
}

///|
pub impl Eq for SurfaceTexture_OnFrameAvailableListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for SurfaceTexture_OnFrameAvailableListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SurfaceTexture_OnFrameAvailableListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SurfaceTexture_OnFrameAvailableListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SurfaceTexture_OnFrameAvailableListener with Eq::{equal, not_equal}

///|
pub extend SurfaceTexture_OnFrameAvailableListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend SurfaceTexture_OnFrameAvailableListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for SurfaceTexture_OnFrameAvailableListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SurfaceTexture_OnFrameAvailableListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SurfaceTexture_OnFrameAvailableListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSurfaceTexture_OnFrameAvailableListener {
  fn as_surface_texture_on_frame_available_listener(Self) -> SurfaceTexture_OnFrameAvailableListener
}

///|
pub impl IsSurfaceTexture_OnFrameAvailableListener for SurfaceTexture_OnFrameAvailableListener with fn as_surface_texture_on_frame_available_listener(
  self,
) {
  self
}

///|
pub extend SurfaceTexture_OnFrameAvailableListener with IsSurfaceTexture_OnFrameAvailableListener::{
  as_surface_texture_on_frame_available_listener,
}

///|
pub impl @JavaLang.IsObject for SurfaceTexture_OnFrameAvailableListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SurfaceTexture_OnFrameAvailableListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_surface_texture_on_frame_available_listener__on_frame_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SurfaceTexture$OnFrameAvailableListener", b"onFrameAvailable",
  b"(Landroid/graphics/SurfaceTexture;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture.OnFrameAvailableListener#onFrameAvailable(android.graphics.SurfaceTexture)>
pub fn[T : IsSurfaceTexture] SurfaceTexture_OnFrameAvailableListener::on_frame_available(
  self : SurfaceTexture_OnFrameAvailableListener,
  surface_texture : T,
) -> Unit {
  m_surface_texture_on_frame_available_listener__on_frame_available.invoke_void_obj(
    self.0,
    surface_texture.as_surface_texture().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SurfaceTexture_OnFrameAvailableListener::cast(
  obj : T,
) -> SurfaceTexture_OnFrameAvailableListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.graphics.SurfaceTexture$OnFrameAvailableListener.onFrameAvailable`.
pub fn SurfaceTexture_OnFrameAvailableListener::implement(
  on_frame_available : (SurfaceTexture?) -> Unit raise?,
) -> SurfaceTexture_OnFrameAvailableListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/graphics/SurfaceTexture$OnFrameAvailableListener"],
    (__sig, __args) => {
      if __sig == "onFrameAvailable(Landroid/graphics/SurfaceTexture;)V" &&
        __args.length() >= 1 {
        let __a0 : SurfaceTexture? = match __args[0] {
          None => None
          Some(obj) => Some(SurfaceTexture::from_jobject(obj))
        }
        on_frame_available(__a0)
        None
      } else {
        None
      }
    },
  )
  SurfaceTexture_OnFrameAvailableListener::from_jobject(__proxy)
}
