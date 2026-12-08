///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderBufferTextureKt>
/// java: androidx.wear.watchface.RenderBufferTextureKt
pub struct RenderBufferTextureKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RenderBufferTextureKt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RenderBufferTextureKt with fn from_jobject(
  obj,
) {
  RenderBufferTextureKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for RenderBufferTextureKt with fn static_class_name() {
  Some(b"androidx/wear/watchface/RenderBufferTextureKt")
}

///|
pub impl Eq for RenderBufferTextureKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RenderBufferTextureKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RenderBufferTextureKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RenderBufferTextureKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RenderBufferTextureKt with Eq::{equal, not_equal}

///|
pub extend RenderBufferTextureKt with Hash::{hash_combine, hash}

///|
pub extend RenderBufferTextureKt with Show::{output, to_string}

///|
pub impl @debug.Debug for RenderBufferTextureKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RenderBufferTextureKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RenderBufferTextureKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderBufferTextureKt {
  fn as_render_buffer_texture_kt(Self) -> RenderBufferTextureKt
}

///|
pub impl IsRenderBufferTextureKt for RenderBufferTextureKt with fn as_render_buffer_texture_kt(
  self,
) {
  self
}

///|
pub extend RenderBufferTextureKt with IsRenderBufferTextureKt::{
  as_render_buffer_texture_kt,
}

///|
pub impl @JavaLang.IsObject for RenderBufferTextureKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RenderBufferTextureKt with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderBufferTextureKt#CHECK_GL_ERRORS>
pub const RenderBufferTextureKt_CHECK_GL_ERRORS : Bool = false

///|
let m_render_buffer_texture_kt__check_gl_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderBufferTextureKt", b"checkGlError", b"(Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderBufferTextureKt#checkGlError(java.lang.String)>
pub fn RenderBufferTextureKt::check_gl_error(gl_operation : String) -> Unit {
  let args = m_render_buffer_texture_kt__check_gl_error.borrow_args(1)
  args.set_string(0, gl_operation)
  m_render_buffer_texture_kt__check_gl_error.invoke_static_void(args)
  args.drop_locals()
  m_render_buffer_texture_kt__check_gl_error.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] RenderBufferTextureKt::cast(
  obj : T,
) -> RenderBufferTextureKt? {
  @JniRuntime.cast(obj.as_jobject())
}
