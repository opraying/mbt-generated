///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.CanvasRenderer>
/// java: androidx.wear.watchface.Renderer$CanvasRenderer
pub struct Renderer_CanvasRenderer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Renderer_CanvasRenderer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Renderer_CanvasRenderer with fn from_jobject(
  obj,
) {
  Renderer_CanvasRenderer(obj)
}

///|
pub impl @JniRuntime.JavaObject for Renderer_CanvasRenderer with fn static_class_name() {
  Some(b"androidx/wear/watchface/Renderer$CanvasRenderer")
}

///|
pub impl Eq for Renderer_CanvasRenderer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Renderer_CanvasRenderer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Renderer_CanvasRenderer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Renderer_CanvasRenderer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Renderer_CanvasRenderer with Eq::{equal, not_equal}

///|
pub extend Renderer_CanvasRenderer with Hash::{hash_combine, hash}

///|
pub extend Renderer_CanvasRenderer with Show::{output, to_string}

///|
pub impl @debug.Debug for Renderer_CanvasRenderer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Renderer_CanvasRenderer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Renderer_CanvasRenderer with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderer_CanvasRenderer {
  fn as_renderer_canvas_renderer(Self) -> Renderer_CanvasRenderer
}

///|
pub impl IsRenderer_CanvasRenderer for Renderer_CanvasRenderer with fn as_renderer_canvas_renderer(
  self,
) {
  self
}

///|
pub extend Renderer_CanvasRenderer with IsRenderer_CanvasRenderer::{
  as_renderer_canvas_renderer,
}

///|
pub impl IsRenderer for Renderer_CanvasRenderer with fn as_renderer(self) {
  Renderer::from_jobject(self.0)
}

///|
pub extend Renderer_CanvasRenderer with IsRenderer::{as_renderer}

///|
pub impl @JavaLang.IsObject for Renderer_CanvasRenderer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Renderer_CanvasRenderer with @JavaLang.IsObject::{as_object}

///|
let m_renderer_canvas_renderer__clear_with_background_tint_before_rendering_highlight_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$CanvasRenderer", b"getClearWithBackgroundTintBeforeRenderingHighlightLayer",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.CanvasRenderer#getClearWithBackgroundTintBeforeRenderingHighlightLayer()>
pub fn Renderer_CanvasRenderer::clear_with_background_tint_before_rendering_highlight_layer(
  self : Renderer_CanvasRenderer,
) -> Bool {
  let value = m_renderer_canvas_renderer__clear_with_background_tint_before_rendering_highlight_layer.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_renderer_canvas_renderer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$CanvasRenderer", b"<init>", b"(Landroid/view/SurfaceHolder;Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/WatchState;IJ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.CanvasRenderer#CanvasRenderer(android.view.SurfaceHolder,%20androidx.wear.watchface.style.CurrentUserStyleRepository,%20androidx.wear.watchface.WatchState,%20int,%20long)>
pub fn[
  T0 : @AndroidView.IsSurfaceHolder,
  T1 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
  T2 : IsWatchState,
] Renderer_CanvasRenderer::new(
  surface_holder : T0,
  current_user_style_repository : T1,
  watch_state : T2,
  canvas_type : Int32,
  interactive_draw_mode_update_delay_millis : Int64,
) -> Renderer_CanvasRenderer {
  let args = m_renderer_canvas_renderer__new.borrow_args(5)
  let held0 = surface_holder.as_surface_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = current_user_style_repository
    .as_current_user_style_repository()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = watch_state.as_watch_state().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, canvas_type)
  args.set_i64(4, interactive_draw_mode_update_delay_millis)
  let made = m_renderer_canvas_renderer__new.invoke_new(args)
  m_renderer_canvas_renderer__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Renderer_CanvasRenderer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Renderer_CanvasRenderer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_renderer_canvas_renderer__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$CanvasRenderer", b"<init>", b"(Landroid/view/SurfaceHolder;Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/WatchState;IJZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.CanvasRenderer#CanvasRenderer(android.view.SurfaceHolder,%20androidx.wear.watchface.style.CurrentUserStyleRepository,%20androidx.wear.watchface.WatchState,%20int,%20long,%20boolean)>
pub fn[
  T0 : @AndroidView.IsSurfaceHolder,
  T1 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
  T2 : IsWatchState,
] Renderer_CanvasRenderer::new_bool(
  surface_holder : T0,
  current_user_style_repository : T1,
  watch_state : T2,
  canvas_type : Int32,
  interactive_draw_mode_update_delay_millis : Int64,
  clear_with_background_tint_before_rendering_highlight_layer : Bool,
) -> Renderer_CanvasRenderer {
  let args = m_renderer_canvas_renderer__new_bool.borrow_args(6)
  let held0 = surface_holder.as_surface_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = current_user_style_repository
    .as_current_user_style_repository()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = watch_state.as_watch_state().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, canvas_type)
  args.set_i64(4, interactive_draw_mode_update_delay_millis)
  args.set_bool(5, clear_with_background_tint_before_rendering_highlight_layer)
  let made = m_renderer_canvas_renderer__new_bool.invoke_new(args)
  m_renderer_canvas_renderer__new_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Renderer_CanvasRenderer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Renderer_CanvasRenderer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_renderer_canvas_renderer__on_dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$CanvasRenderer", b"onDump", b"(Ljava/io/PrintWriter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.CanvasRenderer#onDump(java.io.PrintWriter)>
pub fn[T : @JavaIo.IsPrintWriter] Renderer_CanvasRenderer::on_dump(
  self : Renderer_CanvasRenderer,
  writer : T,
) -> Unit {
  m_renderer_canvas_renderer__on_dump.invoke_void_obj(
    self.0,
    writer.as_print_writer().as_jobject(),
  )
}

///|
let m_renderer_canvas_renderer__render : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$CanvasRenderer", b"render", b"(Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/time/ZonedDateTime;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.CanvasRenderer#render(android.graphics.Canvas,%20android.graphics.Rect,%20java.time.ZonedDateTime)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsRect,
  T2 : @JavaTime.IsZonedDateTime,
] Renderer_CanvasRenderer::render(
  self : Renderer_CanvasRenderer,
  canvas : T0,
  bounds : T1,
  zonedDateTime : T2,
) -> Unit {
  let args = m_renderer_canvas_renderer__render.borrow_args(3)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = bounds.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = zonedDateTime.as_zoned_date_time().as_jobject()
  args.set_obj(2, held2)
  m_renderer_canvas_renderer__render.invoke_void(self.0, args)
  m_renderer_canvas_renderer__render.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_renderer_canvas_renderer__render_highlight_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$CanvasRenderer", b"renderHighlightLayer", b"(Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/time/ZonedDateTime;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.CanvasRenderer#renderHighlightLayer(android.graphics.Canvas,%20android.graphics.Rect,%20java.time.ZonedDateTime)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsRect,
  T2 : @JavaTime.IsZonedDateTime,
] Renderer_CanvasRenderer::render_highlight_layer(
  self : Renderer_CanvasRenderer,
  canvas : T0,
  bounds : T1,
  zonedDateTime : T2,
) -> Unit {
  let args = m_renderer_canvas_renderer__render_highlight_layer.borrow_args(3)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = bounds.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = zonedDateTime.as_zoned_date_time().as_jobject()
  args.set_obj(2, held2)
  m_renderer_canvas_renderer__render_highlight_layer.invoke_void(self.0, args)
  m_renderer_canvas_renderer__render_highlight_layer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] Renderer_CanvasRenderer::cast(
  obj : T,
) -> Renderer_CanvasRenderer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getInteractiveDrawModeUpdateDelayMillis()>
pub fn Renderer_CanvasRenderer::interactive_draw_mode_update_delay_millis(
  self : Renderer_CanvasRenderer,
) -> Int64 {
  self.as_renderer().interactive_draw_mode_update_delay_millis()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setInteractiveDrawModeUpdateDelayMillis(long)>
pub fn Renderer_CanvasRenderer::set_interactive_draw_mode_update_delay_millis(
  self : Renderer_CanvasRenderer,
  arg0 : Int64,
) -> Unit {
  self.as_renderer().set_interactive_draw_mode_update_delay_millis(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getSurfaceHolder()>
pub fn Renderer_CanvasRenderer::surface_holder(
  self : Renderer_CanvasRenderer,
) -> @AndroidView.SurfaceHolder {
  self.as_renderer().surface_holder()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setSurfaceHolder(android.view.SurfaceHolder)>
pub fn[T : @AndroidView.IsSurfaceHolder] Renderer_CanvasRenderer::set_surface_holder(
  self : Renderer_CanvasRenderer,
  arg0 : T,
) -> Unit {
  self.as_renderer().set_surface_holder(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getScreenBounds()>
pub fn Renderer_CanvasRenderer::screen_bounds(
  self : Renderer_CanvasRenderer,
) -> @AndroidGraphics.Rect {
  self.as_renderer().screen_bounds()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getCenterX()>
pub fn Renderer_CanvasRenderer::center_x(
  self : Renderer_CanvasRenderer,
) -> Float {
  self.as_renderer().center_x()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getCenterY()>
pub fn Renderer_CanvasRenderer::center_y(
  self : Renderer_CanvasRenderer,
) -> Float {
  self.as_renderer().center_y()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getRenderParameters()>
pub fn Renderer_CanvasRenderer::render_parameters(
  self : Renderer_CanvasRenderer,
) -> RenderParameters {
  self.as_renderer().render_parameters()
}

///|
/// signature: ()Ljava/util/Collection<Lkotlin/Pair<Ljava/lang/Integer;Landroidx/wear/watchface/ContentDescriptionLabel;>;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getAdditionalContentDescriptionLabels()>
pub fn Renderer_CanvasRenderer::additional_content_description_labels(
  self : Renderer_CanvasRenderer,
) -> @JavaUtil.Collection[
  @Kotlin.Pair[@JavaLang.Integer, ContentDescriptionLabel],
] {
  self.as_renderer().additional_content_description_labels()
}

///|
/// signature: (Ljava/util/Collection<Lkotlin/Pair<Ljava/lang/Integer;Landroidx/wear/watchface/ContentDescriptionLabel;>;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setAdditionalContentDescriptionLabels(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] Renderer_CanvasRenderer::set_additional_content_description_labels(
  self : Renderer_CanvasRenderer,
  value : T,
) -> Unit {
  self.as_renderer().set_additional_content_description_labels(value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#onDestroy()>
pub fn Renderer_CanvasRenderer::on_destroy(
  self : Renderer_CanvasRenderer,
) -> Unit {
  self.as_renderer().on_destroy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#onRenderParametersChanged(androidx.wear.watchface.RenderParameters)>
pub fn[T : IsRenderParameters] Renderer_CanvasRenderer::on_render_parameters_changed(
  self : Renderer_CanvasRenderer,
  render_parameters : T,
) -> Unit {
  self.as_renderer().on_render_parameters_changed(render_parameters)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getMainClockElementBounds()>
pub fn Renderer_CanvasRenderer::main_clock_element_bounds(
  self : Renderer_CanvasRenderer,
) -> @AndroidGraphics.Rect {
  self.as_renderer().main_clock_element_bounds()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#shouldAnimate()>
pub fn Renderer_CanvasRenderer::should_animate(
  self : Renderer_CanvasRenderer,
) -> Bool {
  self.as_renderer().should_animate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#invalidate()>
pub fn Renderer_CanvasRenderer::invalidate(
  self : Renderer_CanvasRenderer,
) -> Unit {
  self.as_renderer().invalidate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#postInvalidate()>
pub fn Renderer_CanvasRenderer::post_invalidate(
  self : Renderer_CanvasRenderer,
) -> Unit {
  self.as_renderer().post_invalidate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getWatchfaceColors()>
pub fn Renderer_CanvasRenderer::watchface_colors(
  self : Renderer_CanvasRenderer,
) -> WatchFaceColors? {
  self.as_renderer().watchface_colors()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setWatchfaceColors(androidx.wear.watchface.WatchFaceColors)>
pub fn[T : IsWatchFaceColors] Renderer_CanvasRenderer::set_watchface_colors(
  self : Renderer_CanvasRenderer,
  value : T?,
) -> Unit {
  self.as_renderer().set_watchface_colors(value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#sendPreviewImageNeedsUpdateRequest()>
pub fn Renderer_CanvasRenderer::send_preview_image_needs_update_request(
  self : Renderer_CanvasRenderer,
) -> Unit {
  self.as_renderer().send_preview_image_needs_update_request()
}
