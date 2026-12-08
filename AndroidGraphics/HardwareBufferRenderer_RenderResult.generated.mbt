///|
/// Class that contains data regarding the result of the render request.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareBufferRenderer.RenderResult>
/// java: android.graphics.HardwareBufferRenderer$RenderResult
pub struct HardwareBufferRenderer_RenderResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HardwareBufferRenderer_RenderResult with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HardwareBufferRenderer_RenderResult with fn from_jobject(
  obj,
) {
  HardwareBufferRenderer_RenderResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for HardwareBufferRenderer_RenderResult with fn static_class_name() {
  Some(b"android/graphics/HardwareBufferRenderer$RenderResult")
}

///|
pub impl Eq for HardwareBufferRenderer_RenderResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HardwareBufferRenderer_RenderResult with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HardwareBufferRenderer_RenderResult with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HardwareBufferRenderer_RenderResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HardwareBufferRenderer_RenderResult with Eq::{equal, not_equal}

///|
pub extend HardwareBufferRenderer_RenderResult with Hash::{hash_combine, hash}

///|
pub extend HardwareBufferRenderer_RenderResult with Show::{output, to_string}

///|
pub impl @debug.Debug for HardwareBufferRenderer_RenderResult with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "HardwareBufferRenderer_RenderResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HardwareBufferRenderer_RenderResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsHardwareBufferRenderer_RenderResult {
  fn as_hardware_buffer_renderer_render_result(Self) -> HardwareBufferRenderer_RenderResult
}

///|
pub impl IsHardwareBufferRenderer_RenderResult for HardwareBufferRenderer_RenderResult with fn as_hardware_buffer_renderer_render_result(
  self,
) {
  self
}

///|
pub extend HardwareBufferRenderer_RenderResult with IsHardwareBufferRenderer_RenderResult::{
  as_hardware_buffer_renderer_render_result,
}

///|
pub impl @JavaLang.IsObject for HardwareBufferRenderer_RenderResult with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HardwareBufferRenderer_RenderResult with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareBufferRenderer.RenderResult#ERROR_UNKNOWN>
pub const HardwareBufferRenderer_RenderResult_ERROR_UNKNOWN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareBufferRenderer.RenderResult#SUCCESS>
pub const HardwareBufferRenderer_RenderResult_SUCCESS : Int32 = 0

///|
let m_hardware_buffer_renderer_render_result__fence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareBufferRenderer$RenderResult", b"getFence", b"()Landroid/hardware/SyncFence;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareBufferRenderer.RenderResult#getFence()>
pub fn HardwareBufferRenderer_RenderResult::fence(
  self : HardwareBufferRenderer_RenderResult,
) -> @AndroidHardware.SyncFence raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hardware_buffer_renderer_render_result__fence.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidHardware.SyncFence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidHardware.SyncFence::from_jobject(obj)
  }
}

///|
pub fn HardwareBufferRenderer_RenderResult::fence_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hardware_buffer_renderer_render_result__status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareBufferRenderer$RenderResult", b"getStatus", b"()I",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareBufferRenderer.RenderResult#getStatus()>
pub fn HardwareBufferRenderer_RenderResult::status(
  self : HardwareBufferRenderer_RenderResult,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hardware_buffer_renderer_render_result__status.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn HardwareBufferRenderer_RenderResult::status_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] HardwareBufferRenderer_RenderResult::cast(
  obj : T,
) -> HardwareBufferRenderer_RenderResult? {
  @JniRuntime.cast(obj.as_jobject())
}
