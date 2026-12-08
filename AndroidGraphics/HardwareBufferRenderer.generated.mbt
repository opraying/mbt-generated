///|
/// Creates an instance of a hardware-accelerated renderer.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareBufferRenderer>
/// java: android.graphics.HardwareBufferRenderer
pub struct HardwareBufferRenderer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HardwareBufferRenderer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HardwareBufferRenderer with fn from_jobject(
  obj,
) {
  HardwareBufferRenderer(obj)
}

///|
pub impl @JniRuntime.JavaObject for HardwareBufferRenderer with fn static_class_name() {
  Some(b"android/graphics/HardwareBufferRenderer")
}

///|
pub impl Eq for HardwareBufferRenderer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HardwareBufferRenderer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HardwareBufferRenderer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HardwareBufferRenderer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HardwareBufferRenderer with Eq::{equal, not_equal}

///|
pub extend HardwareBufferRenderer with Hash::{hash_combine, hash}

///|
pub extend HardwareBufferRenderer with Show::{output, to_string}

///|
pub impl @debug.Debug for HardwareBufferRenderer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HardwareBufferRenderer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HardwareBufferRenderer with @debug.Debug::{to_repr}

///|
pub(open) trait IsHardwareBufferRenderer {
  fn as_hardware_buffer_renderer(Self) -> HardwareBufferRenderer
}

///|
pub impl IsHardwareBufferRenderer for HardwareBufferRenderer with fn as_hardware_buffer_renderer(
  self,
) {
  self
}

///|
pub extend HardwareBufferRenderer with IsHardwareBufferRenderer::{
  as_hardware_buffer_renderer,
}

///|
pub impl @JavaLang.IsAutoCloseable for HardwareBufferRenderer with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend HardwareBufferRenderer with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for HardwareBufferRenderer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HardwareBufferRenderer with @JavaLang.IsObject::{as_object}

///|
let m_hardware_buffer_renderer__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareBufferRenderer", b"close", b"()V", false,
)

///|
/// Releases the resources associated with this `HardwareBufferRenderer` instance.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareBufferRenderer#close()>
pub fn HardwareBufferRenderer::close(
  self : HardwareBufferRenderer,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_hardware_buffer_renderer__close.invoke_void_0(self.0)
}

///|
pub fn HardwareBufferRenderer::close_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hardware_buffer_renderer__is_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareBufferRenderer", b"isClosed", b"()Z", false,
)

///|
/// Returns if the `HardwareBufferRenderer` has already been closed.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareBufferRenderer#isClosed()>
pub fn HardwareBufferRenderer::is_closed(
  self : HardwareBufferRenderer,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hardware_buffer_renderer__is_closed.invoke_bool_0(self.0)
  value
}

///|
pub fn HardwareBufferRenderer::is_closed_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hardware_buffer_renderer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareBufferRenderer", b"<init>", b"(Landroid/hardware/HardwareBuffer;)V",
  false,
)

///|
/// Creates a new instance of `HardwareBufferRenderer` with the provided HardwareBuffer} as the output of the rendered scene.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareBufferRenderer#HardwareBufferRenderer(android.hardware.HardwareBuffer)>
pub fn[T : @AndroidHardware.IsHardwareBuffer] HardwareBufferRenderer::new(
  buffer : T,
) -> HardwareBufferRenderer raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_hardware_buffer_renderer__new.invoke_new_obj(
    buffer.as_hardware_buffer().as_jobject(),
  )
  match made {
    Some(obj) => HardwareBufferRenderer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HardwareBufferRenderer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn HardwareBufferRenderer::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hardware_buffer_renderer__obtain_render_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareBufferRenderer", b"obtainRenderRequest", b"()Landroid/graphics/HardwareBufferRenderer$RenderRequest;",
  false,
)

///|
/// Returns a `RenderRequest` that can be used to render into the provided HardwareBuffer}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareBufferRenderer#obtainRenderRequest()>
pub fn HardwareBufferRenderer::obtain_render_request(
  self : HardwareBufferRenderer,
) -> HardwareBufferRenderer_RenderRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hardware_buffer_renderer__obtain_render_request.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      HardwareBufferRenderer_RenderRequest::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => HardwareBufferRenderer_RenderRequest::from_jobject(obj)
  }
}

///|
pub fn HardwareBufferRenderer::obtain_render_request_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hardware_buffer_renderer__set_content_root : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareBufferRenderer", b"setContentRoot", b"(Landroid/graphics/RenderNode;)V",
  false,
)

///|
/// Sets the content root to render.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareBufferRenderer#setContentRoot(android.graphics.RenderNode)>
pub fn[T : IsRenderNode] HardwareBufferRenderer::set_content_root(
  self : HardwareBufferRenderer,
  content : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match content {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_render_node().as_jobject()
  }
  m_hardware_buffer_renderer__set_content_root.invoke_void_obj(self.0, held0)
}

///|
pub fn HardwareBufferRenderer::set_content_root_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hardware_buffer_renderer__set_light_source_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareBufferRenderer", b"setLightSourceAlpha", b"(FF)V", false,
)

///|
/// Configures the ambient & spot shadow alphas.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareBufferRenderer#setLightSourceAlpha(float,%20float)>
pub fn HardwareBufferRenderer::set_light_source_alpha(
  self : HardwareBufferRenderer,
  ambient_shadow_alpha : Float,
  spot_shadow_alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_hardware_buffer_renderer__set_light_source_alpha.invoke_void_f32_f32(
    self.0,
    ambient_shadow_alpha,
    spot_shadow_alpha,
  )
}

///|
pub fn HardwareBufferRenderer::set_light_source_alpha_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hardware_buffer_renderer__set_light_source_geometry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareBufferRenderer", b"setLightSourceGeometry", b"(FFFF)V",
  false,
)

///|
/// Sets the center of the light source.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareBufferRenderer#setLightSourceGeometry(float,%20float,%20float,%20float)>
pub fn HardwareBufferRenderer::set_light_source_geometry(
  self : HardwareBufferRenderer,
  light_x : Float,
  light_y : Float,
  light_z : Float,
  light_radius : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_hardware_buffer_renderer__set_light_source_geometry.invoke_void_f32_f32_f32_f32(
    self.0,
    light_x,
    light_y,
    light_z,
    light_radius,
  )
}

///|
pub fn HardwareBufferRenderer::set_light_source_geometry_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] HardwareBufferRenderer::cast(
  obj : T,
) -> HardwareBufferRenderer? {
  @JniRuntime.cast(obj.as_jobject())
}
