///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer>
/// java: androidx.wear.watchface.Renderer$GlesRenderer
pub struct Renderer_GlesRenderer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Renderer_GlesRenderer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Renderer_GlesRenderer with fn from_jobject(
  obj,
) {
  Renderer_GlesRenderer(obj)
}

///|
pub impl @JniRuntime.JavaObject for Renderer_GlesRenderer with fn static_class_name() {
  Some(b"androidx/wear/watchface/Renderer$GlesRenderer")
}

///|
pub impl Eq for Renderer_GlesRenderer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Renderer_GlesRenderer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Renderer_GlesRenderer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Renderer_GlesRenderer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Renderer_GlesRenderer with Eq::{equal, not_equal}

///|
pub extend Renderer_GlesRenderer with Hash::{hash_combine, hash}

///|
pub extend Renderer_GlesRenderer with Show::{output, to_string}

///|
pub impl @debug.Debug for Renderer_GlesRenderer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Renderer_GlesRenderer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Renderer_GlesRenderer with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderer_GlesRenderer {
  fn as_renderer_gles_renderer(Self) -> Renderer_GlesRenderer
}

///|
pub impl IsRenderer_GlesRenderer for Renderer_GlesRenderer with fn as_renderer_gles_renderer(
  self,
) {
  self
}

///|
pub extend Renderer_GlesRenderer with IsRenderer_GlesRenderer::{
  as_renderer_gles_renderer,
}

///|
pub impl IsRenderer for Renderer_GlesRenderer with fn as_renderer(self) {
  Renderer::from_jobject(self.0)
}

///|
pub extend Renderer_GlesRenderer with IsRenderer::{as_renderer}

///|
pub impl @JavaLang.IsObject for Renderer_GlesRenderer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Renderer_GlesRenderer with @JavaLang.IsObject::{as_object}

///|
let f_renderer_gles_renderer__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer", b"Companion", b"Landroidx/wear/watchface/Renderer$GlesRenderer$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#Companion>
pub fn Renderer_GlesRenderer::get_companion() -> Renderer_GlesRenderer_Companion {
  match f_renderer_gles_renderer__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Renderer_GlesRenderer_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Renderer_GlesRenderer_Companion::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#TAG>
pub const Renderer_GlesRenderer_TAG : String = "Gles2WatchFace"

///|
let m_renderer_gles_renderer__egl_background_thread_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer", b"getEglBackgroundThreadContext",
  b"()Landroid/opengl/EGLContext;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#getEglBackgroundThreadContext()>
pub fn Renderer_GlesRenderer::egl_background_thread_context(
  self : Renderer_GlesRenderer,
) -> @AndroidOpengl.EGLContext {
  let value = m_renderer_gles_renderer__egl_background_thread_context.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOpengl.EGLContext::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOpengl.EGLContext::from_jobject(obj)
  }
}

///|
let m_renderer_gles_renderer__egl_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer", b"getEglConfig", b"()Landroid/opengl/EGLConfig;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#getEglConfig()>
pub fn Renderer_GlesRenderer::egl_config(
  self : Renderer_GlesRenderer,
) -> @AndroidOpengl.EGLConfig {
  let value = m_renderer_gles_renderer__egl_config.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOpengl.EGLConfig::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOpengl.EGLConfig::from_jobject(obj)
  }
}

///|
let m_renderer_gles_renderer__egl_display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer", b"getEglDisplay", b"()Landroid/opengl/EGLDisplay;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#getEglDisplay()>
pub fn Renderer_GlesRenderer::egl_display(
  self : Renderer_GlesRenderer,
) -> @AndroidOpengl.EGLDisplay {
  let value = m_renderer_gles_renderer__egl_display.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOpengl.EGLDisplay::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOpengl.EGLDisplay::from_jobject(obj)
  }
}

///|
let m_renderer_gles_renderer__egl_ui_thread_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer", b"getEglUiThreadContext", b"()Landroid/opengl/EGLContext;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#getEglUiThreadContext()>
pub fn Renderer_GlesRenderer::egl_ui_thread_context(
  self : Renderer_GlesRenderer,
) -> @AndroidOpengl.EGLContext {
  let value = m_renderer_gles_renderer__egl_ui_thread_context.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOpengl.EGLContext::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOpengl.EGLContext::from_jobject(obj)
  }
}

///|
let m_renderer_gles_renderer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer", b"<init>", b"(Landroid/view/SurfaceHolder;Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/WatchState;J)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#GlesRenderer(android.view.SurfaceHolder,%20androidx.wear.watchface.style.CurrentUserStyleRepository,%20androidx.wear.watchface.WatchState,%20long)>
pub fn[
  T0 : @AndroidView.IsSurfaceHolder,
  T1 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
  T2 : IsWatchState,
] Renderer_GlesRenderer::new(
  surface_holder : T0,
  current_user_style_repository : T1,
  watch_state : T2,
  interactive_draw_mode_update_delay_millis : Int64,
) -> Renderer_GlesRenderer raise @JniRuntime.JniError {
  let args = m_renderer_gles_renderer__new.borrow_args(4)
  let held0 = surface_holder.as_surface_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = current_user_style_repository
    .as_current_user_style_repository()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = watch_state.as_watch_state().as_jobject()
  args.set_obj(2, held2)
  args.set_i64(3, interactive_draw_mode_update_delay_millis)
  let made = m_renderer_gles_renderer__new.invoke_new(args)
  m_renderer_gles_renderer__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Renderer_GlesRenderer::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_renderer_gles_renderer__new_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer", b"<init>", b"(Landroid/view/SurfaceHolder;Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/WatchState;J[I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#GlesRenderer(android.view.SurfaceHolder,%20androidx.wear.watchface.style.CurrentUserStyleRepository,%20androidx.wear.watchface.WatchState,%20long,%20int[])>
pub fn[
  T0 : @AndroidView.IsSurfaceHolder,
  T1 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
  T2 : IsWatchState,
] Renderer_GlesRenderer::new_array_int(
  surface_holder : T0,
  current_user_style_repository : T1,
  watch_state : T2,
  interactive_draw_mode_update_delay_millis : Int64,
  egl_config_attrib_list : @JniRuntime.JIntArray,
) -> Renderer_GlesRenderer raise @JniRuntime.JniError {
  let args = m_renderer_gles_renderer__new_array_int.borrow_args(5)
  let held0 = surface_holder.as_surface_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = current_user_style_repository
    .as_current_user_style_repository()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = watch_state.as_watch_state().as_jobject()
  args.set_obj(2, held2)
  args.set_i64(3, interactive_draw_mode_update_delay_millis)
  let held4 = egl_config_attrib_list.as_jobject()
  args.set_obj(4, held4)
  let made = m_renderer_gles_renderer__new_array_int.invoke_new(args)
  m_renderer_gles_renderer__new_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => Renderer_GlesRenderer::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_renderer_gles_renderer__new_array_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer", b"<init>", b"(Landroid/view/SurfaceHolder;Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/WatchState;J[I[I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#GlesRenderer(android.view.SurfaceHolder,%20androidx.wear.watchface.style.CurrentUserStyleRepository,%20androidx.wear.watchface.WatchState,%20long,%20int[],%20int[])>
pub fn[
  T0 : @AndroidView.IsSurfaceHolder,
  T1 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
  T2 : IsWatchState,
] Renderer_GlesRenderer::new_array_int_array_int(
  surface_holder : T0,
  current_user_style_repository : T1,
  watch_state : T2,
  interactive_draw_mode_update_delay_millis : Int64,
  egl_config_attrib_list : @JniRuntime.JIntArray,
  egl_surface_attrib_list : @JniRuntime.JIntArray,
) -> Renderer_GlesRenderer raise @JniRuntime.JniError {
  let args = m_renderer_gles_renderer__new_array_int_array_int.borrow_args(6)
  let held0 = surface_holder.as_surface_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = current_user_style_repository
    .as_current_user_style_repository()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = watch_state.as_watch_state().as_jobject()
  args.set_obj(2, held2)
  args.set_i64(3, interactive_draw_mode_update_delay_millis)
  let held4 = egl_config_attrib_list.as_jobject()
  args.set_obj(4, held4)
  let held5 = egl_surface_attrib_list.as_jobject()
  args.set_obj(5, held5)
  let made = m_renderer_gles_renderer__new_array_int_array_int.invoke_new(args)
  m_renderer_gles_renderer__new_array_int_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => Renderer_GlesRenderer::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_renderer_gles_renderer__new_array_int_array_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer", b"<init>", b"(Landroid/view/SurfaceHolder;Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/WatchState;J[I[I[I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#GlesRenderer(android.view.SurfaceHolder,%20androidx.wear.watchface.style.CurrentUserStyleRepository,%20androidx.wear.watchface.WatchState,%20long,%20int[],%20int[],%20int[])>
pub fn[
  T0 : @AndroidView.IsSurfaceHolder,
  T1 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
  T2 : IsWatchState,
] Renderer_GlesRenderer::new_array_int_array_int_array_int(
  surface_holder : T0,
  current_user_style_repository : T1,
  watch_state : T2,
  interactive_draw_mode_update_delay_millis : Int64,
  egl_config_attrib_list : @JniRuntime.JIntArray,
  egl_surface_attrib_list : @JniRuntime.JIntArray,
  egl_context_attrib_list : @JniRuntime.JIntArray,
) -> Renderer_GlesRenderer raise @JniRuntime.JniError {
  let args = m_renderer_gles_renderer__new_array_int_array_int_array_int.borrow_args(
    7,
  )
  let held0 = surface_holder.as_surface_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = current_user_style_repository
    .as_current_user_style_repository()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = watch_state.as_watch_state().as_jobject()
  args.set_obj(2, held2)
  args.set_i64(3, interactive_draw_mode_update_delay_millis)
  let held4 = egl_config_attrib_list.as_jobject()
  args.set_obj(4, held4)
  let held5 = egl_surface_attrib_list.as_jobject()
  args.set_obj(5, held5)
  let held6 = egl_context_attrib_list.as_jobject()
  args.set_obj(6, held6)
  let made = m_renderer_gles_renderer__new_array_int_array_int_array_int.invoke_new(
    args,
  )
  m_renderer_gles_renderer__new_array_int_array_int_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  match made {
    Some(obj) => Renderer_GlesRenderer::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_renderer_gles_renderer__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer", b"onDestroy", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#onDestroy()>
pub fn Renderer_GlesRenderer::on_destroy(self : Renderer_GlesRenderer) -> Unit {
  m_renderer_gles_renderer__on_destroy.invoke_void_0(self.0)
}

///|
let m_renderer_gles_renderer__on_dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer", b"onDump", b"(Ljava/io/PrintWriter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#onDump(java.io.PrintWriter)>
pub fn[T : @JavaIo.IsPrintWriter] Renderer_GlesRenderer::on_dump(
  self : Renderer_GlesRenderer,
  writer : T,
) -> Unit {
  m_renderer_gles_renderer__on_dump.invoke_void_obj(
    self.0,
    writer.as_print_writer().as_jobject(),
  )
}

///|
let m_renderer_gles_renderer__render : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer", b"render", b"(Ljava/time/ZonedDateTime;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#render(java.time.ZonedDateTime)>
pub fn[T : @JavaTime.IsZonedDateTime] Renderer_GlesRenderer::render(
  self : Renderer_GlesRenderer,
  zonedDateTime : T,
) -> Unit {
  m_renderer_gles_renderer__render.invoke_void_obj(
    self.0,
    zonedDateTime.as_zoned_date_time().as_jobject(),
  )
}

///|
let m_renderer_gles_renderer__render_highlight_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer", b"renderHighlightLayer", b"(Ljava/time/ZonedDateTime;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#renderHighlightLayer(java.time.ZonedDateTime)>
pub fn[T : @JavaTime.IsZonedDateTime] Renderer_GlesRenderer::render_highlight_layer(
  self : Renderer_GlesRenderer,
  zonedDateTime : T,
) -> Unit {
  m_renderer_gles_renderer__render_highlight_layer.invoke_void_obj(
    self.0,
    zonedDateTime.as_zoned_date_time().as_jobject(),
  )
}

///|
let m_renderer_gles_renderer__set_egl_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer", b"setEglConfig", b"(Landroid/opengl/EGLConfig;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#setEglConfig(android.opengl.EGLConfig)>
pub fn[T : @AndroidOpengl.IsEGLConfig] Renderer_GlesRenderer::set_egl_config(
  self : Renderer_GlesRenderer,
  egl_config : T,
) -> Unit {
  m_renderer_gles_renderer__set_egl_config.invoke_void_obj(
    self.0,
    egl_config.as_egl_config().as_jobject(),
  )
}

///|
let m_renderer_gles_renderer__set_egl_display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer", b"setEglDisplay", b"(Landroid/opengl/EGLDisplay;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#setEglDisplay(android.opengl.EGLDisplay)>
pub fn[T : @AndroidOpengl.IsEGLDisplay] Renderer_GlesRenderer::set_egl_display(
  self : Renderer_GlesRenderer,
  egl_display : T,
) -> Unit {
  m_renderer_gles_renderer__set_egl_display.invoke_void_obj(
    self.0,
    egl_display.as_egl_display().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Renderer_GlesRenderer::cast(
  obj : T,
) -> Renderer_GlesRenderer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getInteractiveDrawModeUpdateDelayMillis()>
pub fn Renderer_GlesRenderer::interactive_draw_mode_update_delay_millis(
  self : Renderer_GlesRenderer,
) -> Int64 {
  self.as_renderer().interactive_draw_mode_update_delay_millis()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setInteractiveDrawModeUpdateDelayMillis(long)>
pub fn Renderer_GlesRenderer::set_interactive_draw_mode_update_delay_millis(
  self : Renderer_GlesRenderer,
  arg0 : Int64,
) -> Unit {
  self.as_renderer().set_interactive_draw_mode_update_delay_millis(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getSurfaceHolder()>
pub fn Renderer_GlesRenderer::surface_holder(
  self : Renderer_GlesRenderer,
) -> @AndroidView.SurfaceHolder {
  self.as_renderer().surface_holder()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setSurfaceHolder(android.view.SurfaceHolder)>
pub fn[T : @AndroidView.IsSurfaceHolder] Renderer_GlesRenderer::set_surface_holder(
  self : Renderer_GlesRenderer,
  arg0 : T,
) -> Unit {
  self.as_renderer().set_surface_holder(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getScreenBounds()>
pub fn Renderer_GlesRenderer::screen_bounds(
  self : Renderer_GlesRenderer,
) -> @AndroidGraphics.Rect {
  self.as_renderer().screen_bounds()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getCenterX()>
pub fn Renderer_GlesRenderer::center_x(self : Renderer_GlesRenderer) -> Float {
  self.as_renderer().center_x()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getCenterY()>
pub fn Renderer_GlesRenderer::center_y(self : Renderer_GlesRenderer) -> Float {
  self.as_renderer().center_y()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getRenderParameters()>
pub fn Renderer_GlesRenderer::render_parameters(
  self : Renderer_GlesRenderer,
) -> RenderParameters {
  self.as_renderer().render_parameters()
}

///|
/// signature: ()Ljava/util/Collection<Lkotlin/Pair<Ljava/lang/Integer;Landroidx/wear/watchface/ContentDescriptionLabel;>;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getAdditionalContentDescriptionLabels()>
pub fn Renderer_GlesRenderer::additional_content_description_labels(
  self : Renderer_GlesRenderer,
) -> @JavaUtil.Collection[
  @Kotlin.Pair[@JavaLang.Integer, ContentDescriptionLabel],
] {
  self.as_renderer().additional_content_description_labels()
}

///|
/// signature: (Ljava/util/Collection<Lkotlin/Pair<Ljava/lang/Integer;Landroidx/wear/watchface/ContentDescriptionLabel;>;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setAdditionalContentDescriptionLabels(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] Renderer_GlesRenderer::set_additional_content_description_labels(
  self : Renderer_GlesRenderer,
  value : T,
) -> Unit {
  self.as_renderer().set_additional_content_description_labels(value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#onRenderParametersChanged(androidx.wear.watchface.RenderParameters)>
pub fn[T : IsRenderParameters] Renderer_GlesRenderer::on_render_parameters_changed(
  self : Renderer_GlesRenderer,
  render_parameters : T,
) -> Unit {
  self.as_renderer().on_render_parameters_changed(render_parameters)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getMainClockElementBounds()>
pub fn Renderer_GlesRenderer::main_clock_element_bounds(
  self : Renderer_GlesRenderer,
) -> @AndroidGraphics.Rect {
  self.as_renderer().main_clock_element_bounds()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#shouldAnimate()>
pub fn Renderer_GlesRenderer::should_animate(
  self : Renderer_GlesRenderer,
) -> Bool {
  self.as_renderer().should_animate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#invalidate()>
pub fn Renderer_GlesRenderer::invalidate(self : Renderer_GlesRenderer) -> Unit {
  self.as_renderer().invalidate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#postInvalidate()>
pub fn Renderer_GlesRenderer::post_invalidate(
  self : Renderer_GlesRenderer,
) -> Unit {
  self.as_renderer().post_invalidate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getWatchfaceColors()>
pub fn Renderer_GlesRenderer::watchface_colors(
  self : Renderer_GlesRenderer,
) -> WatchFaceColors? {
  self.as_renderer().watchface_colors()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setWatchfaceColors(androidx.wear.watchface.WatchFaceColors)>
pub fn[T : IsWatchFaceColors] Renderer_GlesRenderer::set_watchface_colors(
  self : Renderer_GlesRenderer,
  value : T?,
) -> Unit {
  self.as_renderer().set_watchface_colors(value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#sendPreviewImageNeedsUpdateRequest()>
pub fn Renderer_GlesRenderer::send_preview_image_needs_update_request(
  self : Renderer_GlesRenderer,
) -> Unit {
  self.as_renderer().send_preview_image_needs_update_request()
}
