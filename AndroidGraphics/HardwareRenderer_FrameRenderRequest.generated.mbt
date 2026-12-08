///|
/// Sets the parameters that can be used to control a render request for a `HardwareRenderer`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer.FrameRenderRequest>
/// java: android.graphics.HardwareRenderer$FrameRenderRequest
pub struct HardwareRenderer_FrameRenderRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HardwareRenderer_FrameRenderRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HardwareRenderer_FrameRenderRequest with fn from_jobject(
  obj,
) {
  HardwareRenderer_FrameRenderRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for HardwareRenderer_FrameRenderRequest with fn static_class_name() {
  Some(b"android/graphics/HardwareRenderer$FrameRenderRequest")
}

///|
pub impl Eq for HardwareRenderer_FrameRenderRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HardwareRenderer_FrameRenderRequest with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HardwareRenderer_FrameRenderRequest with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HardwareRenderer_FrameRenderRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HardwareRenderer_FrameRenderRequest with Eq::{equal, not_equal}

///|
pub extend HardwareRenderer_FrameRenderRequest with Hash::{hash_combine, hash}

///|
pub extend HardwareRenderer_FrameRenderRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for HardwareRenderer_FrameRenderRequest with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "HardwareRenderer_FrameRenderRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HardwareRenderer_FrameRenderRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsHardwareRenderer_FrameRenderRequest {
  fn as_hardware_renderer_frame_render_request(Self) -> HardwareRenderer_FrameRenderRequest
}

///|
pub impl IsHardwareRenderer_FrameRenderRequest for HardwareRenderer_FrameRenderRequest with fn as_hardware_renderer_frame_render_request(
  self,
) {
  self
}

///|
pub extend HardwareRenderer_FrameRenderRequest with IsHardwareRenderer_FrameRenderRequest::{
  as_hardware_renderer_frame_render_request,
}

///|
pub impl @JavaLang.IsObject for HardwareRenderer_FrameRenderRequest with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HardwareRenderer_FrameRenderRequest with @JavaLang.IsObject::{
  as_object,
}

///|
let m_hardware_renderer_frame_render_request__set_frame_commit_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer$FrameRenderRequest", b"setFrameCommitCallback",
  b"(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Landroid/graphics/HardwareRenderer$FrameRenderRequest;",
  false,
)

///|
/// Adds a frame commit callback.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer.FrameRenderRequest#setFrameCommitCallback(java.util.concurrent.Executor,%20java.lang.Runnable)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : @JavaLang.IsRunnable] HardwareRenderer_FrameRenderRequest::set_frame_commit_callback(
  self : HardwareRenderer_FrameRenderRequest,
  executor : T0,
  frame_commit_callback : T1,
) -> HardwareRenderer_FrameRenderRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_hardware_renderer_frame_render_request__set_frame_commit_callback.invoke_obj_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    frame_commit_callback.as_runnable().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      HardwareRenderer_FrameRenderRequest::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => HardwareRenderer_FrameRenderRequest::from_jobject(obj)
  }
}

///|
pub fn HardwareRenderer_FrameRenderRequest::set_frame_commit_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_hardware_renderer_frame_render_request__set_vsync_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer$FrameRenderRequest", b"setVsyncTime", b"(J)Landroid/graphics/HardwareRenderer$FrameRenderRequest;",
  false,
)

///|
/// Sets the vsync time that represents the start point of this frame.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer.FrameRenderRequest#setVsyncTime(long)>
pub fn HardwareRenderer_FrameRenderRequest::set_vsync_time(
  self : HardwareRenderer_FrameRenderRequest,
  vsync_time : Int64,
) -> HardwareRenderer_FrameRenderRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_hardware_renderer_frame_render_request__set_vsync_time.invoke_obj_i64(
    self.0,
    vsync_time,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      HardwareRenderer_FrameRenderRequest::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => HardwareRenderer_FrameRenderRequest::from_jobject(obj)
  }
}

///|
pub fn HardwareRenderer_FrameRenderRequest::set_vsync_time_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_hardware_renderer_frame_render_request__set_wait_for_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer$FrameRenderRequest", b"setWaitForPresent",
  b"(Z)Landroid/graphics/HardwareRenderer$FrameRenderRequest;", false,
)

///|
/// Sets whether or not `#syncAndDraw()` should block until the frame has been presented.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer.FrameRenderRequest#setWaitForPresent(boolean)>
pub fn HardwareRenderer_FrameRenderRequest::set_wait_for_present(
  self : HardwareRenderer_FrameRenderRequest,
  should_wait : Bool,
) -> HardwareRenderer_FrameRenderRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_hardware_renderer_frame_render_request__set_wait_for_present.borrow_args(
    1,
  )
  args.set_bool(0, should_wait)
  let value = m_hardware_renderer_frame_render_request__set_wait_for_present.invoke_obj(
    self.0,
    args,
  )
  m_hardware_renderer_frame_render_request__set_wait_for_present.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      HardwareRenderer_FrameRenderRequest::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => HardwareRenderer_FrameRenderRequest::from_jobject(obj)
  }
}

///|
pub fn HardwareRenderer_FrameRenderRequest::set_wait_for_present_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_hardware_renderer_frame_render_request__sync_and_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer$FrameRenderRequest", b"syncAndDraw", b"()I",
  false,
)

///|
/// Syncs the RenderNode tree to the render thread and requests a frame to be drawn.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer.FrameRenderRequest#syncAndDraw()>
pub fn HardwareRenderer_FrameRenderRequest::sync_and_draw(
  self : HardwareRenderer_FrameRenderRequest,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_hardware_renderer_frame_render_request__sync_and_draw.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn HardwareRenderer_FrameRenderRequest::sync_and_draw_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] HardwareRenderer_FrameRenderRequest::cast(
  obj : T,
) -> HardwareRenderer_FrameRenderRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
