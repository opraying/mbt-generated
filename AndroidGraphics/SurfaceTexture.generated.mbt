///|
/// Captures frames from an image stream as an OpenGL ES texture.
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture>
/// java: android.graphics.SurfaceTexture
pub struct SurfaceTexture(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SurfaceTexture with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SurfaceTexture with fn from_jobject(obj) {
  SurfaceTexture(obj)
}

///|
pub impl @JniRuntime.JavaObject for SurfaceTexture with fn static_class_name() {
  Some(b"android/graphics/SurfaceTexture")
}

///|
pub impl Eq for SurfaceTexture with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SurfaceTexture with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SurfaceTexture with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SurfaceTexture with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SurfaceTexture with Eq::{equal, not_equal}

///|
pub extend SurfaceTexture with Hash::{hash_combine, hash}

///|
pub extend SurfaceTexture with Show::{output, to_string}

///|
pub impl @debug.Debug for SurfaceTexture with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SurfaceTexture",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SurfaceTexture with @debug.Debug::{to_repr}

///|
pub(open) trait IsSurfaceTexture {
  fn as_surface_texture(Self) -> SurfaceTexture
}

///|
pub impl IsSurfaceTexture for SurfaceTexture with fn as_surface_texture(self) {
  self
}

///|
pub extend SurfaceTexture with IsSurfaceTexture::{as_surface_texture}

///|
pub impl @JavaLang.IsObject for SurfaceTexture with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SurfaceTexture with @JavaLang.IsObject::{as_object}

///|
let m_surface_texture__attach_to_gl_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SurfaceTexture", b"attachToGLContext", b"(I)V", false,
)

///|
/// Attach the SurfaceTexture to the OpenGL ES context that is current on the calling thread.
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture#attachToGLContext(int)>
pub fn SurfaceTexture::attach_to_gl_context(
  self : SurfaceTexture,
  tex_name : Int32,
) -> Unit {
  m_surface_texture__attach_to_gl_context.invoke_void_i32(self.0, tex_name)
}

///|
let m_surface_texture__data_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SurfaceTexture", b"getDataSpace", b"()I", false,
)

///|
/// Retrieve the dataspace associated with the texture image.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture#getDataSpace()>
pub fn SurfaceTexture::data_space(
  self : SurfaceTexture,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_surface_texture__data_space.invoke_i32_0(self.0)
  value
}

///|
pub fn SurfaceTexture::data_space_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_surface_texture__detach_from_gl_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SurfaceTexture", b"detachFromGLContext", b"()V", false,
)

///|
/// Detach the SurfaceTexture from the OpenGL ES context that owns the OpenGL ES texture object.
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture#detachFromGLContext()>
pub fn SurfaceTexture::detach_from_gl_context(self : SurfaceTexture) -> Unit {
  m_surface_texture__detach_from_gl_context.invoke_void_0(self.0)
}

///|
let m_surface_texture__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SurfaceTexture", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture#finalize()>
pub fn SurfaceTexture::finalize(
  self : SurfaceTexture,
) -> Unit raise @JniRuntime.JniError {
  m_surface_texture__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_surface_texture__get_transform_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SurfaceTexture", b"getTransformMatrix", b"([F)V", false,
)

///|
/// Retrieve the 4x4 texture coordinate transform matrix associated with the texture image set by the most recent call to `#updateTexImage`.
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture#getTransformMatrix(float[])>
pub fn SurfaceTexture::get_transform_matrix(
  self : SurfaceTexture,
  mtx : @JniRuntime.JFloatArray,
) -> Unit {
  m_surface_texture__get_transform_matrix.invoke_void_obj(
    self.0,
    mtx.as_jobject(),
  )
}

///|
let m_surface_texture__is_released : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SurfaceTexture", b"isReleased", b"()Z", false,
)

///|
/// Returns `true` if the SurfaceTexture was released.
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture#isReleased()>
pub fn SurfaceTexture::is_released(self : SurfaceTexture) -> Bool {
  let value = m_surface_texture__is_released.invoke_bool_0(self.0)
  value
}

///|
let m_surface_texture__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SurfaceTexture", b"<init>", b"(I)V", false,
)

///|
/// Construct a new SurfaceTexture to stream images to a given OpenGL texture.
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture#SurfaceTexture(int)>
pub fn SurfaceTexture::new(tex_name : Int32) -> SurfaceTexture {
  let made = m_surface_texture__new.invoke_new_i32(tex_name)
  match made {
    Some(obj) => SurfaceTexture::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SurfaceTexture::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_surface_texture__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SurfaceTexture", b"<init>", b"(IZ)V", false,
)

///|
/// Construct a new SurfaceTexture to stream images to a given OpenGL texture.
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture#SurfaceTexture(int,%20boolean)>
pub fn SurfaceTexture::new_bool(
  tex_name : Int32,
  single_buffer_mode : Bool,
) -> SurfaceTexture {
  let args = m_surface_texture__new_bool.borrow_args(2)
  args.set_i32(0, tex_name)
  args.set_bool(1, single_buffer_mode)
  let made = m_surface_texture__new_bool.invoke_new(args)
  m_surface_texture__new_bool.release_args()
  match made {
    Some(obj) => SurfaceTexture::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SurfaceTexture::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_surface_texture__new_bool_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SurfaceTexture", b"<init>", b"(Z)V", false,
)

///|
/// Construct a new SurfaceTexture to stream images to a given OpenGL texture.
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture#SurfaceTexture(boolean)>
pub fn SurfaceTexture::new_bool_void(
  single_buffer_mode : Bool,
) -> SurfaceTexture {
  let args = m_surface_texture__new_bool_void.borrow_args(1)
  args.set_bool(0, single_buffer_mode)
  let made = m_surface_texture__new_bool_void.invoke_new(args)
  m_surface_texture__new_bool_void.release_args()
  match made {
    Some(obj) => SurfaceTexture::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SurfaceTexture::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_surface_texture__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SurfaceTexture", b"release", b"()V", false,
)

///|
/// `release()` frees all the buffers and puts the SurfaceTexture into the 'abandoned' state.
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture#release()>
pub fn SurfaceTexture::release(self : SurfaceTexture) -> Unit {
  m_surface_texture__release.invoke_void_0(self.0)
}

///|
let m_surface_texture__release_tex_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SurfaceTexture", b"releaseTexImage", b"()V", false,
)

///|
/// Releases the texture content.
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture#releaseTexImage()>
pub fn SurfaceTexture::release_tex_image(self : SurfaceTexture) -> Unit {
  m_surface_texture__release_tex_image.invoke_void_0(self.0)
}

///|
let m_surface_texture__set_default_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SurfaceTexture", b"setDefaultBufferSize", b"(II)V", false,
)

///|
/// Set the default size of the image buffers.
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture#setDefaultBufferSize(int,%20int)>
pub fn SurfaceTexture::set_default_buffer_size(
  self : SurfaceTexture,
  width : Int32,
  height : Int32,
) -> Unit {
  m_surface_texture__set_default_buffer_size.invoke_void_i32_i32(
    self.0,
    width,
    height,
  )
}

///|
let m_surface_texture__set_on_frame_available_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SurfaceTexture", b"setOnFrameAvailableListener", b"(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V",
  false,
)

///|
/// Register a callback to be invoked when a new image frame becomes available to the SurfaceTexture.
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture#setOnFrameAvailableListener(android.graphics.SurfaceTexture.OnFrameAvailableListener)>
pub fn[T : IsSurfaceTexture_OnFrameAvailableListener] SurfaceTexture::set_on_frame_available_listener(
  self : SurfaceTexture,
  listener : T?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_surface_texture_on_frame_available_listener().as_jobject()
  }
  m_surface_texture__set_on_frame_available_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_surface_texture__set_on_frame_available_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SurfaceTexture", b"setOnFrameAvailableListener", b"(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Register a callback to be invoked when a new image frame becomes available to the SurfaceTexture.
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture#setOnFrameAvailableListener(android.graphics.SurfaceTexture.OnFrameAvailableListener,%20android.os.Handler)>
pub fn[
  T0 : IsSurfaceTexture_OnFrameAvailableListener,
  T1 : @AndroidOs.IsHandler,
] SurfaceTexture::set_on_frame_available_listener_handler(
  self : SurfaceTexture,
  listener : T0?,
  handler : T1?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_surface_texture_on_frame_available_listener().as_jobject()
  }
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  m_surface_texture__set_on_frame_available_listener_handler.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
let m_surface_texture__timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SurfaceTexture", b"getTimestamp", b"()J", false,
)

///|
/// Retrieve the timestamp associated with the texture image set by the most recent call to `#updateTexImage`.
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture#getTimestamp()>
pub fn SurfaceTexture::timestamp(self : SurfaceTexture) -> Int64 {
  let value = m_surface_texture__timestamp.invoke_i64_0(self.0)
  value
}

///|
let m_surface_texture__update_tex_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/SurfaceTexture", b"updateTexImage", b"()V", false,
)

///|
/// Update the texture image to the most recent frame from the image stream.
/// Docs: <https://developer.android.com/reference/android/graphics/SurfaceTexture#updateTexImage()>
pub fn SurfaceTexture::update_tex_image(self : SurfaceTexture) -> Unit {
  m_surface_texture__update_tex_image.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] SurfaceTexture::cast(
  obj : T,
) -> SurfaceTexture? {
  @JniRuntime.cast(obj.as_jobject())
}
