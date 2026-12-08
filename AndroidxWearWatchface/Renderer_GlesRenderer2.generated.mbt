///|
/// signature: <SharedAssetsT::Landroidx/wear/watchface/Renderer$SharedAssets;>Landroidx/wear/watchface/Renderer$GlesRenderer;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer2>
/// java: androidx.wear.watchface.Renderer$GlesRenderer2
pub struct Renderer_GlesRenderer2[TSharedAssetsT](@JniRuntime.JObject)

///|
pub impl[TSharedAssetsT] @JniRuntime.JavaObject for Renderer_GlesRenderer2[
  TSharedAssetsT,
] with fn as_jobject(self) {
  self.0
}

///|
pub impl[TSharedAssetsT] @JniRuntime.JavaObject for Renderer_GlesRenderer2[
  TSharedAssetsT,
] with fn from_jobject(obj) {
  Renderer_GlesRenderer2(obj)
}

///|
pub impl[TSharedAssetsT] @JniRuntime.JavaObject for Renderer_GlesRenderer2[
  TSharedAssetsT,
] with fn static_class_name() {
  Some(b"androidx/wear/watchface/Renderer$GlesRenderer2")
}

///|
pub impl[TSharedAssetsT] Eq for Renderer_GlesRenderer2[TSharedAssetsT] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[TSharedAssetsT] Hash for Renderer_GlesRenderer2[TSharedAssetsT] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[TSharedAssetsT] Show for Renderer_GlesRenderer2[TSharedAssetsT] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Renderer_GlesRenderer2 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Renderer_GlesRenderer2 with Eq::{equal, not_equal}

///|
pub extend Renderer_GlesRenderer2 with Hash::{hash_combine, hash}

///|
pub extend Renderer_GlesRenderer2 with Show::{output, to_string}

///|
pub impl[TSharedAssetsT] @debug.Debug for Renderer_GlesRenderer2[TSharedAssetsT] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Renderer_GlesRenderer2",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Renderer_GlesRenderer2 with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderer_GlesRenderer2 {
  fn as_renderer_gles_renderer2(Self) -> Renderer_GlesRenderer2[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[TSharedAssetsT] IsRenderer_GlesRenderer2 for Renderer_GlesRenderer2[
  TSharedAssetsT,
] with fn as_renderer_gles_renderer2(self) {
  Renderer_GlesRenderer2::from_jobject(self.0)
}

///|
pub extend Renderer_GlesRenderer2 with IsRenderer_GlesRenderer2::{
  as_renderer_gles_renderer2,
}

///|
pub impl[TSharedAssetsT] IsRenderer for Renderer_GlesRenderer2[TSharedAssetsT] with fn as_renderer(
  self,
) {
  Renderer::from_jobject(self.0)
}

///|
pub extend Renderer_GlesRenderer2 with IsRenderer::{as_renderer}

///|
pub impl[TSharedAssetsT] IsRenderer_GlesRenderer for Renderer_GlesRenderer2[
  TSharedAssetsT,
] with fn as_renderer_gles_renderer(self) {
  Renderer_GlesRenderer::from_jobject(self.0)
}

///|
pub extend Renderer_GlesRenderer2 with IsRenderer_GlesRenderer::{
  as_renderer_gles_renderer,
}

///|
pub impl[TSharedAssetsT] @JavaLang.IsObject for Renderer_GlesRenderer2[
  TSharedAssetsT,
] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Renderer_GlesRenderer2 with @JavaLang.IsObject::{as_object}

///|
let m_renderer_gles_renderer2__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer2", b"<init>", b"(Landroid/view/SurfaceHolder;Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/WatchState;J)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer2#GlesRenderer2(android.view.SurfaceHolder,%20androidx.wear.watchface.style.CurrentUserStyleRepository,%20androidx.wear.watchface.WatchState,%20long)>
pub fn[
  TSharedAssetsT,
  T0 : @AndroidView.IsSurfaceHolder,
  T1 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
  T2 : IsWatchState,
] Renderer_GlesRenderer2::new(
  surface_holder : T0,
  current_user_style_repository : T1,
  watch_state : T2,
  interactive_draw_mode_update_delay_millis : Int64,
) -> Renderer_GlesRenderer2[TSharedAssetsT] raise @JniRuntime.JniError {
  let args = m_renderer_gles_renderer2__new.borrow_args(4)
  let held0 = surface_holder.as_surface_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = current_user_style_repository
    .as_current_user_style_repository()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = watch_state.as_watch_state().as_jobject()
  args.set_obj(2, held2)
  args.set_i64(3, interactive_draw_mode_update_delay_millis)
  let made = m_renderer_gles_renderer2__new.invoke_new(args)
  m_renderer_gles_renderer2__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Renderer_GlesRenderer2::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_renderer_gles_renderer2__new_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer2", b"<init>", b"(Landroid/view/SurfaceHolder;Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/WatchState;J[I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer2#GlesRenderer2(android.view.SurfaceHolder,%20androidx.wear.watchface.style.CurrentUserStyleRepository,%20androidx.wear.watchface.WatchState,%20long,%20int[])>
pub fn[
  TSharedAssetsT,
  T0 : @AndroidView.IsSurfaceHolder,
  T1 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
  T2 : IsWatchState,
] Renderer_GlesRenderer2::new_array_int(
  surface_holder : T0,
  current_user_style_repository : T1,
  watch_state : T2,
  interactive_draw_mode_update_delay_millis : Int64,
  egl_config_attrib_list : @JniRuntime.JIntArray,
) -> Renderer_GlesRenderer2[TSharedAssetsT] raise @JniRuntime.JniError {
  let args = m_renderer_gles_renderer2__new_array_int.borrow_args(5)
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
  let made = m_renderer_gles_renderer2__new_array_int.invoke_new(args)
  m_renderer_gles_renderer2__new_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => Renderer_GlesRenderer2::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_renderer_gles_renderer2__new_array_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer2", b"<init>", b"(Landroid/view/SurfaceHolder;Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/WatchState;J[I[I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer2#GlesRenderer2(android.view.SurfaceHolder,%20androidx.wear.watchface.style.CurrentUserStyleRepository,%20androidx.wear.watchface.WatchState,%20long,%20int[],%20int[])>
pub fn[
  TSharedAssetsT,
  T0 : @AndroidView.IsSurfaceHolder,
  T1 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
  T2 : IsWatchState,
] Renderer_GlesRenderer2::new_array_int_array_int(
  surface_holder : T0,
  current_user_style_repository : T1,
  watch_state : T2,
  interactive_draw_mode_update_delay_millis : Int64,
  egl_config_attrib_list : @JniRuntime.JIntArray,
  egl_surface_attrib_list : @JniRuntime.JIntArray,
) -> Renderer_GlesRenderer2[TSharedAssetsT] raise @JniRuntime.JniError {
  let args = m_renderer_gles_renderer2__new_array_int_array_int.borrow_args(6)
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
  let made = m_renderer_gles_renderer2__new_array_int_array_int.invoke_new(args)
  m_renderer_gles_renderer2__new_array_int_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => Renderer_GlesRenderer2::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_renderer_gles_renderer2__new_array_int_array_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer2", b"<init>", b"(Landroid/view/SurfaceHolder;Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/WatchState;J[I[I[I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer2#GlesRenderer2(android.view.SurfaceHolder,%20androidx.wear.watchface.style.CurrentUserStyleRepository,%20androidx.wear.watchface.WatchState,%20long,%20int[],%20int[],%20int[])>
pub fn[
  TSharedAssetsT,
  T0 : @AndroidView.IsSurfaceHolder,
  T1 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
  T2 : IsWatchState,
] Renderer_GlesRenderer2::new_array_int_array_int_array_int(
  surface_holder : T0,
  current_user_style_repository : T1,
  watch_state : T2,
  interactive_draw_mode_update_delay_millis : Int64,
  egl_config_attrib_list : @JniRuntime.JIntArray,
  egl_surface_attrib_list : @JniRuntime.JIntArray,
  egl_context_attrib_list : @JniRuntime.JIntArray,
) -> Renderer_GlesRenderer2[TSharedAssetsT] raise @JniRuntime.JniError {
  let args = m_renderer_gles_renderer2__new_array_int_array_int_array_int.borrow_args(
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
  let made = m_renderer_gles_renderer2__new_array_int_array_int_array_int.invoke_new(
    args,
  )
  m_renderer_gles_renderer2__new_array_int_array_int_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  match made {
    Some(obj) => Renderer_GlesRenderer2::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_renderer_gles_renderer2__render : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer2", b"render", b"(Ljava/time/ZonedDateTime;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer2#render(java.time.ZonedDateTime)>
pub fn[TSharedAssetsT, T : @JavaTime.IsZonedDateTime] Renderer_GlesRenderer2::render(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
  zoned_date_time : T,
) -> Unit {
  m_renderer_gles_renderer2__render.invoke_void_obj(
    self.0,
    zoned_date_time.as_zoned_date_time().as_jobject(),
  )
}

///|
let m_renderer_gles_renderer2__render_highlight_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer2", b"renderHighlightLayer", b"(Ljava/time/ZonedDateTime;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer2#renderHighlightLayer(java.time.ZonedDateTime)>
pub fn[TSharedAssetsT, T : @JavaTime.IsZonedDateTime] Renderer_GlesRenderer2::render_highlight_layer(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
  zoned_date_time : T,
) -> Unit {
  m_renderer_gles_renderer2__render_highlight_layer.invoke_void_obj(
    self.0,
    zoned_date_time.as_zoned_date_time().as_jobject(),
  )
}

///|
let m_renderer_gles_renderer2__render_highlight_layer_shared_assets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer2", b"renderHighlightLayer", b"(Ljava/time/ZonedDateTime;Landroidx/wear/watchface/Renderer$SharedAssets;)V",
  false,
)

///|
/// signature: (Ljava/time/ZonedDateTime;TSharedAssetsT;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer2#renderHighlightLayer(java.time.ZonedDateTime,%20androidx.wear.watchface.Renderer.SharedAssets)>
pub fn[TSharedAssetsT : @JniRuntime.JavaObject, T : @JavaTime.IsZonedDateTime] Renderer_GlesRenderer2::render_highlight_layer_shared_assets(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
  arg0 : T,
  arg1 : TSharedAssetsT,
) -> Unit {
  m_renderer_gles_renderer2__render_highlight_layer_shared_assets.invoke_void_obj_obj(
    self.0,
    arg0.as_zoned_date_time().as_jobject(),
    arg1.as_jobject(),
  )
}

///|
let m_renderer_gles_renderer2__render_shared_assets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer2", b"render", b"(Ljava/time/ZonedDateTime;Landroidx/wear/watchface/Renderer$SharedAssets;)V",
  false,
)

///|
/// signature: (Ljava/time/ZonedDateTime;TSharedAssetsT;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer2#render(java.time.ZonedDateTime,%20androidx.wear.watchface.Renderer.SharedAssets)>
pub fn[TSharedAssetsT : @JniRuntime.JavaObject, T : @JavaTime.IsZonedDateTime] Renderer_GlesRenderer2::render_shared_assets(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
  arg0 : T,
  arg1 : TSharedAssetsT,
) -> Unit {
  m_renderer_gles_renderer2__render_shared_assets.invoke_void_obj_obj(
    self.0,
    arg0.as_zoned_date_time().as_jobject(),
    arg1.as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject, TSharedAssetsT] Renderer_GlesRenderer2::cast(
  obj : T,
) -> Renderer_GlesRenderer2[TSharedAssetsT]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#getEglDisplay()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::egl_display(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> @AndroidOpengl.EGLDisplay {
  self.as_renderer_gles_renderer().egl_display()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#setEglDisplay(android.opengl.EGLDisplay)>
pub fn[TSharedAssetsT, T : @AndroidOpengl.IsEGLDisplay] Renderer_GlesRenderer2::set_egl_display(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
  egl_display : T,
) -> Unit {
  self.as_renderer_gles_renderer().set_egl_display(egl_display)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#getEglConfig()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::egl_config(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> @AndroidOpengl.EGLConfig {
  self.as_renderer_gles_renderer().egl_config()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#setEglConfig(android.opengl.EGLConfig)>
pub fn[TSharedAssetsT, T : @AndroidOpengl.IsEGLConfig] Renderer_GlesRenderer2::set_egl_config(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
  egl_config : T,
) -> Unit {
  self.as_renderer_gles_renderer().set_egl_config(egl_config)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#getEglBackgroundThreadContext()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::egl_background_thread_context(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> @AndroidOpengl.EGLContext {
  self.as_renderer_gles_renderer().egl_background_thread_context()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#getEglUiThreadContext()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::egl_ui_thread_context(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> @AndroidOpengl.EGLContext {
  self.as_renderer_gles_renderer().egl_ui_thread_context()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#onDestroy()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::on_destroy(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> Unit {
  self.as_renderer_gles_renderer().on_destroy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer#onDump(java.io.PrintWriter)>
pub fn[TSharedAssetsT, T : @JavaIo.IsPrintWriter] Renderer_GlesRenderer2::on_dump(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
  writer : T,
) -> Unit {
  self.as_renderer_gles_renderer().on_dump(writer)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getInteractiveDrawModeUpdateDelayMillis()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::interactive_draw_mode_update_delay_millis(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> Int64 {
  self.as_renderer().interactive_draw_mode_update_delay_millis()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setInteractiveDrawModeUpdateDelayMillis(long)>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::set_interactive_draw_mode_update_delay_millis(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
  arg0 : Int64,
) -> Unit {
  self.as_renderer().set_interactive_draw_mode_update_delay_millis(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getSurfaceHolder()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::surface_holder(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> @AndroidView.SurfaceHolder {
  self.as_renderer().surface_holder()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setSurfaceHolder(android.view.SurfaceHolder)>
pub fn[TSharedAssetsT, T : @AndroidView.IsSurfaceHolder] Renderer_GlesRenderer2::set_surface_holder(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
  arg0 : T,
) -> Unit {
  self.as_renderer().set_surface_holder(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getScreenBounds()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::screen_bounds(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> @AndroidGraphics.Rect {
  self.as_renderer().screen_bounds()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getCenterX()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::center_x(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> Float {
  self.as_renderer().center_x()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getCenterY()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::center_y(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> Float {
  self.as_renderer().center_y()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getRenderParameters()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::render_parameters(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> RenderParameters {
  self.as_renderer().render_parameters()
}

///|
/// signature: ()Ljava/util/Collection<Lkotlin/Pair<Ljava/lang/Integer;Landroidx/wear/watchface/ContentDescriptionLabel;>;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getAdditionalContentDescriptionLabels()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::additional_content_description_labels(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> @JavaUtil.Collection[
  @Kotlin.Pair[@JavaLang.Integer, ContentDescriptionLabel],
] {
  self.as_renderer().additional_content_description_labels()
}

///|
/// signature: (Ljava/util/Collection<Lkotlin/Pair<Ljava/lang/Integer;Landroidx/wear/watchface/ContentDescriptionLabel;>;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setAdditionalContentDescriptionLabels(java.util.Collection)>
pub fn[TSharedAssetsT, T : @JavaUtil.IsCollection] Renderer_GlesRenderer2::set_additional_content_description_labels(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
  value : T,
) -> Unit {
  self.as_renderer().set_additional_content_description_labels(value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#onRenderParametersChanged(androidx.wear.watchface.RenderParameters)>
pub fn[TSharedAssetsT, T : IsRenderParameters] Renderer_GlesRenderer2::on_render_parameters_changed(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
  render_parameters : T,
) -> Unit {
  self.as_renderer().on_render_parameters_changed(render_parameters)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getMainClockElementBounds()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::main_clock_element_bounds(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> @AndroidGraphics.Rect {
  self.as_renderer().main_clock_element_bounds()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#shouldAnimate()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::should_animate(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> Bool {
  self.as_renderer().should_animate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#invalidate()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::invalidate(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> Unit {
  self.as_renderer().invalidate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#postInvalidate()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::post_invalidate(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> Unit {
  self.as_renderer().post_invalidate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getWatchfaceColors()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::watchface_colors(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> WatchFaceColors? {
  self.as_renderer().watchface_colors()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setWatchfaceColors(androidx.wear.watchface.WatchFaceColors)>
pub fn[TSharedAssetsT, T : IsWatchFaceColors] Renderer_GlesRenderer2::set_watchface_colors(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
  value : T?,
) -> Unit {
  self.as_renderer().set_watchface_colors(value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#sendPreviewImageNeedsUpdateRequest()>
pub fn[TSharedAssetsT] Renderer_GlesRenderer2::send_preview_image_needs_update_request(
  self : Renderer_GlesRenderer2[TSharedAssetsT],
) -> Unit {
  self.as_renderer().send_preview_image_needs_update_request()
}
