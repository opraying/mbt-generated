///|
/// Creates an instance of a hardware-accelerated renderer.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer>
/// java: android.graphics.HardwareRenderer
pub struct HardwareRenderer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HardwareRenderer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HardwareRenderer with fn from_jobject(obj) {
  HardwareRenderer(obj)
}

///|
pub impl @JniRuntime.JavaObject for HardwareRenderer with fn static_class_name() {
  Some(b"android/graphics/HardwareRenderer")
}

///|
pub impl Eq for HardwareRenderer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HardwareRenderer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HardwareRenderer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HardwareRenderer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HardwareRenderer with Eq::{equal, not_equal}

///|
pub extend HardwareRenderer with Hash::{hash_combine, hash}

///|
pub extend HardwareRenderer with Show::{output, to_string}

///|
pub impl @debug.Debug for HardwareRenderer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HardwareRenderer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HardwareRenderer with @debug.Debug::{to_repr}

///|
pub(open) trait IsHardwareRenderer {
  fn as_hardware_renderer(Self) -> HardwareRenderer
}

///|
pub impl IsHardwareRenderer for HardwareRenderer with fn as_hardware_renderer(
  self,
) {
  self
}

///|
pub extend HardwareRenderer with IsHardwareRenderer::{as_hardware_renderer}

///|
pub impl @JavaLang.IsObject for HardwareRenderer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HardwareRenderer with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#SYNC_CONTEXT_IS_STOPPED>
pub const HardwareRenderer_SYNC_CONTEXT_IS_STOPPED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#SYNC_FRAME_DROPPED>
pub const HardwareRenderer_SYNC_FRAME_DROPPED : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#SYNC_LOST_SURFACE_REWARD_IF_FOUND>
pub const HardwareRenderer_SYNC_LOST_SURFACE_REWARD_IF_FOUND : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#SYNC_OK>
pub const HardwareRenderer_SYNC_OK : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#SYNC_REDRAW_REQUESTED>
pub const HardwareRenderer_SYNC_REDRAW_REQUESTED : Int32 = 1

///|
let m_hardware_renderer__clear_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer", b"clearContent", b"()V", false,
)

///|
/// Destroys all the display lists associated with the current rendering content.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#clearContent()>
pub fn HardwareRenderer::clear_content(
  self : HardwareRenderer,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_hardware_renderer__clear_content.invoke_void_0(self.0)
}

///|
pub fn HardwareRenderer::clear_content_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_hardware_renderer__create_render_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer", b"createRenderRequest", b"()Landroid/graphics/HardwareRenderer$FrameRenderRequest;",
  false,
)

///|
/// Returns a `FrameRenderRequest` that can be used to render a new frame.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#createRenderRequest()>
pub fn HardwareRenderer::create_render_request(
  self : HardwareRenderer,
) -> HardwareRenderer_FrameRenderRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_hardware_renderer__create_render_request.invoke_obj_0(self.0)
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
pub fn HardwareRenderer::create_render_request_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_hardware_renderer__destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer", b"destroy", b"()V", false,
)

///|
/// Destroys the rendering context of this HardwareRenderer.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#destroy()>
pub fn HardwareRenderer::destroy(
  self : HardwareRenderer,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_hardware_renderer__destroy.invoke_void_0(self.0)
}

///|
pub fn HardwareRenderer::destroy_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_hardware_renderer__is_drawing_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer", b"isDrawingEnabled", b"()Z", true,
)

///|
/// Returns true if HardwareRender will produce output.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#isDrawingEnabled()>
pub fn HardwareRenderer::is_drawing_enabled() -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_hardware_renderer__is_drawing_enabled.invoke_static_bool_0()
  value
}

///|
pub fn HardwareRenderer::is_drawing_enabled_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_hardware_renderer__is_opaque : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer", b"isOpaque", b"()Z", false,
)

///|
/// Whether or not the renderer is set to be opaque.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#isOpaque()>
pub fn HardwareRenderer::is_opaque(
  self : HardwareRenderer,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_hardware_renderer__is_opaque.invoke_bool_0(self.0)
  value
}

///|
pub fn HardwareRenderer::is_opaque_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_hardware_renderer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer", b"<init>", b"()V", false,
)

///|
/// Creates a new instance of a HardwareRenderer.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#HardwareRenderer()>
pub fn HardwareRenderer::new() -> HardwareRenderer raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_hardware_renderer__new.invoke_new_0()
  match made {
    Some(obj) => HardwareRenderer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HardwareRenderer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn HardwareRenderer::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_hardware_renderer__notify_frame_pending : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer", b"notifyFramePending", b"()V", false,
)

///|
/// Notifies the hardware renderer that a call to `FrameRenderRequest#syncAndDraw()` will be coming soon.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#notifyFramePending()>
pub fn HardwareRenderer::notify_frame_pending(
  self : HardwareRenderer,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_hardware_renderer__notify_frame_pending.invoke_void_0(self.0)
}

///|
pub fn HardwareRenderer::notify_frame_pending_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_hardware_renderer__set_content_root : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer", b"setContentRoot", b"(Landroid/graphics/RenderNode;)V",
  false,
)

///|
/// Sets the content root to render.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#setContentRoot(android.graphics.RenderNode)>
pub fn[T : IsRenderNode] HardwareRenderer::set_content_root(
  self : HardwareRenderer,
  content : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match content {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_render_node().as_jobject()
  }
  m_hardware_renderer__set_content_root.invoke_void_obj(self.0, held0)
}

///|
pub fn HardwareRenderer::set_content_root_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_hardware_renderer__set_drawing_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer", b"setDrawingEnabled", b"(Z)V", true,
)

///|
/// Toggles whether or not HardwareRenderer will produce drawing output globally in the current process.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#setDrawingEnabled(boolean)>
pub fn HardwareRenderer::set_drawing_enabled(
  drawing_enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_hardware_renderer__set_drawing_enabled.borrow_args(1)
  args.set_bool(0, drawing_enabled)
  m_hardware_renderer__set_drawing_enabled.invoke_static_void(args)
  m_hardware_renderer__set_drawing_enabled.release_args()
}

///|
pub fn HardwareRenderer::set_drawing_enabled_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_hardware_renderer__set_light_source_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer", b"setLightSourceAlpha", b"(FF)V", false,
)

///|
/// Configures the ambient & spot shadow alphas.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#setLightSourceAlpha(float,%20float)>
pub fn HardwareRenderer::set_light_source_alpha(
  self : HardwareRenderer,
  ambient_shadow_alpha : Float,
  spot_shadow_alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_hardware_renderer__set_light_source_alpha.invoke_void_f32_f32(
    self.0,
    ambient_shadow_alpha,
    spot_shadow_alpha,
  )
}

///|
pub fn HardwareRenderer::set_light_source_alpha_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_hardware_renderer__set_light_source_geometry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer", b"setLightSourceGeometry", b"(FFFF)V", false,
)

///|
/// Sets the center of the light source.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#setLightSourceGeometry(float,%20float,%20float,%20float)>
pub fn HardwareRenderer::set_light_source_geometry(
  self : HardwareRenderer,
  light_x : Float,
  light_y : Float,
  light_z : Float,
  light_radius : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_hardware_renderer__set_light_source_geometry.invoke_void_f32_f32_f32_f32(
    self.0,
    light_x,
    light_y,
    light_z,
    light_radius,
  )
}

///|
pub fn HardwareRenderer::set_light_source_geometry_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_hardware_renderer__set_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer", b"setName", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets a name for this renderer.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#setName(java.lang.String)>
pub fn HardwareRenderer::set_name(
  self : HardwareRenderer,
  name : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_hardware_renderer__set_name.borrow_args(1)
  args.set_string(0, name)
  m_hardware_renderer__set_name.invoke_void(self.0, args)
  args.drop_locals()
  m_hardware_renderer__set_name.release_args()
}

///|
pub fn HardwareRenderer::set_name_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_hardware_renderer__set_opaque : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer", b"setOpaque", b"(Z)V", false,
)

///|
/// Change the HardwareRenderer's opacity.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#setOpaque(boolean)>
pub fn HardwareRenderer::set_opaque(
  self : HardwareRenderer,
  opaque_ : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_hardware_renderer__set_opaque.invoke_void_bool(self.0, opaque_)
}

///|
pub fn HardwareRenderer::set_opaque_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_hardware_renderer__set_surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer", b"setSurface", b"(Landroid/view/Surface;)V",
  false,
)

///|
/// The surface to render into.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#setSurface(android.view.Surface)>
pub fn HardwareRenderer::set_surface(
  self : HardwareRenderer,
  surface : @JniRuntime.JObject?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match surface {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  m_hardware_renderer__set_surface.invoke_void_obj(self.0, held0)
}

///|
pub fn HardwareRenderer::set_surface_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_hardware_renderer__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer", b"start", b"()V", false,
)

///|
/// Resumes rendering into the surface.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#start()>
pub fn HardwareRenderer::start(
  self : HardwareRenderer,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_hardware_renderer__start.invoke_void_0(self.0)
}

///|
pub fn HardwareRenderer::start_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_hardware_renderer__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/HardwareRenderer", b"stop", b"()V", false,
)

///|
/// Hard stops rendering into the surface.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/HardwareRenderer#stop()>
pub fn HardwareRenderer::stop(
  self : HardwareRenderer,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_hardware_renderer__stop.invoke_void_0(self.0)
}

///|
pub fn HardwareRenderer::stop_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] HardwareRenderer::cast(
  obj : T,
) -> HardwareRenderer? {
  @JniRuntime.cast(obj.as_jobject())
}
