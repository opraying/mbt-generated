///|
/// Sets the parameters that can be used to control a render request for a HardwareBufferRenderer}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareBufferRenderer.RenderRequest>
/// java: android.graphics.HardwareBufferRenderer$RenderRequest
pub struct HardwareBufferRenderer_RenderRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HardwareBufferRenderer_RenderRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HardwareBufferRenderer_RenderRequest with fn from_jobject(
  obj,
) {
  HardwareBufferRenderer_RenderRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for HardwareBufferRenderer_RenderRequest with fn static_class_name() {
  Some(b"android/graphics/HardwareBufferRenderer$RenderRequest")
}

///|
pub impl Eq for HardwareBufferRenderer_RenderRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HardwareBufferRenderer_RenderRequest with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HardwareBufferRenderer_RenderRequest with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HardwareBufferRenderer_RenderRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HardwareBufferRenderer_RenderRequest with Eq::{equal, not_equal}

///|
pub extend HardwareBufferRenderer_RenderRequest with Hash::{hash_combine, hash}

///|
pub extend HardwareBufferRenderer_RenderRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for HardwareBufferRenderer_RenderRequest with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "HardwareBufferRenderer_RenderRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HardwareBufferRenderer_RenderRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsHardwareBufferRenderer_RenderRequest {
  fn as_hardware_buffer_renderer_render_request(Self) -> HardwareBufferRenderer_RenderRequest
}

///|
pub impl IsHardwareBufferRenderer_RenderRequest for HardwareBufferRenderer_RenderRequest with fn as_hardware_buffer_renderer_render_request(
  self,
) {
  self
}

///|
pub extend HardwareBufferRenderer_RenderRequest with IsHardwareBufferRenderer_RenderRequest::{
  as_hardware_buffer_renderer_render_request,
}

///|
pub impl @JavaLang.IsObject for HardwareBufferRenderer_RenderRequest with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HardwareBufferRenderer_RenderRequest with @JavaLang.IsObject::{
  as_object,
}

///|
let m_hardware_buffer_renderer_render_request__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareBufferRenderer$RenderRequest", b"draw", b"(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Syncs the RenderNode tree to the render thread and requests content to be drawn.
/// signature: (Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Landroid/graphics/HardwareBufferRenderer$RenderResult;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareBufferRenderer.RenderRequest#draw(java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : @JavaUtilFunction.IsConsumer] HardwareBufferRenderer_RenderRequest::draw(
  self : HardwareBufferRenderer_RenderRequest,
  executor : T0,
  render_callback : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_hardware_buffer_renderer_render_request__draw.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    render_callback.as_consumer().as_jobject(),
  )
}

///|
pub fn HardwareBufferRenderer_RenderRequest::draw_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hardware_buffer_renderer_render_request__set_buffer_transform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareBufferRenderer$RenderRequest", b"setBufferTransform",
  b"(I)Landroid/graphics/HardwareBufferRenderer$RenderRequest;", false,
)

///|
/// Specifies a transform to be applied before content is rendered.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareBufferRenderer.RenderRequest#setBufferTransform(int)>
pub fn HardwareBufferRenderer_RenderRequest::set_buffer_transform(
  self : HardwareBufferRenderer_RenderRequest,
  buffer_transform : Int32,
) -> HardwareBufferRenderer_RenderRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hardware_buffer_renderer_render_request__set_buffer_transform.invoke_obj_i32(
    self.0,
    buffer_transform,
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
pub fn HardwareBufferRenderer_RenderRequest::set_buffer_transform_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hardware_buffer_renderer_render_request__set_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareBufferRenderer$RenderRequest", b"setColorSpace", b"(Landroid/graphics/ColorSpace;)Landroid/graphics/HardwareBufferRenderer$RenderRequest;",
  false,
)

///|
/// Configures the color space which the content should be rendered in.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareBufferRenderer.RenderRequest#setColorSpace(android.graphics.ColorSpace)>
pub fn[T : IsColorSpace] HardwareBufferRenderer_RenderRequest::set_color_space(
  self : HardwareBufferRenderer_RenderRequest,
  color_space : T?,
) -> HardwareBufferRenderer_RenderRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match color_space {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_space().as_jobject()
  }
  let value = m_hardware_buffer_renderer_render_request__set_color_space.invoke_obj_obj(
    self.0,
    held0,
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
pub fn HardwareBufferRenderer_RenderRequest::set_color_space_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] HardwareBufferRenderer_RenderRequest::cast(
  obj : T,
) -> HardwareBufferRenderer_RenderRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
