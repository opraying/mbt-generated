///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderBufferTexture>
/// java: androidx.wear.watchface.RenderBufferTexture
pub struct RenderBufferTexture(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RenderBufferTexture with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RenderBufferTexture with fn from_jobject(
  obj,
) {
  RenderBufferTexture(obj)
}

///|
pub impl @JniRuntime.JavaObject for RenderBufferTexture with fn static_class_name() {
  Some(b"androidx/wear/watchface/RenderBufferTexture")
}

///|
pub impl Eq for RenderBufferTexture with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RenderBufferTexture with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RenderBufferTexture with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RenderBufferTexture with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RenderBufferTexture with Eq::{equal, not_equal}

///|
pub extend RenderBufferTexture with Hash::{hash_combine, hash}

///|
pub extend RenderBufferTexture with Show::{output, to_string}

///|
pub impl @debug.Debug for RenderBufferTexture with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RenderBufferTexture",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RenderBufferTexture with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderBufferTexture {
  fn as_render_buffer_texture(Self) -> RenderBufferTexture
}

///|
pub impl IsRenderBufferTexture for RenderBufferTexture with fn as_render_buffer_texture(
  self,
) {
  self
}

///|
pub extend RenderBufferTexture with IsRenderBufferTexture::{
  as_render_buffer_texture,
}

///|
pub impl @JavaLang.IsObject for RenderBufferTexture with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RenderBufferTexture with @JavaLang.IsObject::{as_object}

///|
let m_render_buffer_texture__bind_frame_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderBufferTexture", b"bindFrameBuffer", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderBufferTexture#bindFrameBuffer()>
pub fn RenderBufferTexture::bind_frame_buffer(
  self : RenderBufferTexture,
) -> Unit {
  m_render_buffer_texture__bind_frame_buffer.invoke_void_0(self.0)
}

///|
let m_render_buffer_texture__composite_quad : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderBufferTexture", b"compositeQuad", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderBufferTexture#compositeQuad()>
pub fn RenderBufferTexture::composite_quad(self : RenderBufferTexture) -> Unit {
  m_render_buffer_texture__composite_quad.invoke_void_0(self.0)
}

///|
let m_render_buffer_texture__framebuffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderBufferTexture", b"getFramebuffer", b"()[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderBufferTexture#getFramebuffer()>
pub fn RenderBufferTexture::framebuffer(
  self : RenderBufferTexture,
) -> @JniRuntime.JIntArray {
  let value = m_render_buffer_texture__framebuffer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
let m_render_buffer_texture__full_screen_quad : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderBufferTexture", b"getFullScreenQuad", b"()Landroidx/wear/watchface/Gles2TexturedTriangleList;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderBufferTexture#getFullScreenQuad()>
pub fn RenderBufferTexture::full_screen_quad(
  self : RenderBufferTexture,
) -> Gles2TexturedTriangleList {
  let value = m_render_buffer_texture__full_screen_quad.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Gles2TexturedTriangleList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Gles2TexturedTriangleList::from_jobject(obj)
  }
}

///|
let m_render_buffer_texture__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderBufferTexture", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderBufferTexture#RenderBufferTexture(int,%20int)>
pub fn RenderBufferTexture::new(
  width : Int32,
  height : Int32,
) -> RenderBufferTexture {
  let args = m_render_buffer_texture__new.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_render_buffer_texture__new.invoke_new(args)
  m_render_buffer_texture__new.release_args()
  match made {
    Some(obj) => RenderBufferTexture::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RenderBufferTexture::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_render_buffer_texture__texture_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderBufferTexture", b"getTextureId", b"()[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderBufferTexture#getTextureId()>
pub fn RenderBufferTexture::texture_id(
  self : RenderBufferTexture,
) -> @JniRuntime.JIntArray {
  let value = m_render_buffer_texture__texture_id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RenderBufferTexture::cast(
  obj : T,
) -> RenderBufferTexture? {
  @JniRuntime.cast(obj.as_jobject())
}
