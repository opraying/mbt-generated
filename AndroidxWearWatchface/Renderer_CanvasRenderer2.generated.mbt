///|
/// signature: <SharedAssetsT::Landroidx/wear/watchface/Renderer$SharedAssets;>Landroidx/wear/watchface/Renderer$CanvasRenderer;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.CanvasRenderer2>
/// java: androidx.wear.watchface.Renderer$CanvasRenderer2
pub struct Renderer_CanvasRenderer2[TSharedAssetsT](@JniRuntime.JObject)

///|
pub impl[TSharedAssetsT] @JniRuntime.JavaObject for Renderer_CanvasRenderer2[
  TSharedAssetsT,
] with fn as_jobject(self) {
  self.0
}

///|
pub impl[TSharedAssetsT] @JniRuntime.JavaObject for Renderer_CanvasRenderer2[
  TSharedAssetsT,
] with fn from_jobject(obj) {
  Renderer_CanvasRenderer2(obj)
}

///|
pub impl[TSharedAssetsT] @JniRuntime.JavaObject for Renderer_CanvasRenderer2[
  TSharedAssetsT,
] with fn static_class_name() {
  Some(b"androidx/wear/watchface/Renderer$CanvasRenderer2")
}

///|
pub impl[TSharedAssetsT] Eq for Renderer_CanvasRenderer2[TSharedAssetsT] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[TSharedAssetsT] Hash for Renderer_CanvasRenderer2[TSharedAssetsT] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[TSharedAssetsT] Show for Renderer_CanvasRenderer2[TSharedAssetsT] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Renderer_CanvasRenderer2 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Renderer_CanvasRenderer2 with Eq::{equal, not_equal}

///|
pub extend Renderer_CanvasRenderer2 with Hash::{hash_combine, hash}

///|
pub extend Renderer_CanvasRenderer2 with Show::{output, to_string}

///|
pub impl[TSharedAssetsT] @debug.Debug for Renderer_CanvasRenderer2[
  TSharedAssetsT,
] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Renderer_CanvasRenderer2",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Renderer_CanvasRenderer2 with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderer_CanvasRenderer2 {
  fn as_renderer_canvas_renderer2(Self) -> Renderer_CanvasRenderer2[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[TSharedAssetsT] IsRenderer_CanvasRenderer2 for Renderer_CanvasRenderer2[
  TSharedAssetsT,
] with fn as_renderer_canvas_renderer2(self) {
  Renderer_CanvasRenderer2::from_jobject(self.0)
}

///|
pub extend Renderer_CanvasRenderer2 with IsRenderer_CanvasRenderer2::{
  as_renderer_canvas_renderer2,
}

///|
pub impl[TSharedAssetsT] IsRenderer for Renderer_CanvasRenderer2[TSharedAssetsT] with fn as_renderer(
  self,
) {
  Renderer::from_jobject(self.0)
}

///|
pub extend Renderer_CanvasRenderer2 with IsRenderer::{as_renderer}

///|
pub impl[TSharedAssetsT] IsRenderer_CanvasRenderer for Renderer_CanvasRenderer2[
  TSharedAssetsT,
] with fn as_renderer_canvas_renderer(self) {
  Renderer_CanvasRenderer::from_jobject(self.0)
}

///|
pub extend Renderer_CanvasRenderer2 with IsRenderer_CanvasRenderer::{
  as_renderer_canvas_renderer,
}

///|
pub impl[TSharedAssetsT] @JavaLang.IsObject for Renderer_CanvasRenderer2[
  TSharedAssetsT,
] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Renderer_CanvasRenderer2 with @JavaLang.IsObject::{as_object}

///|
let m_renderer_canvas_renderer2__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$CanvasRenderer2", b"<init>", b"(Landroid/view/SurfaceHolder;Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/WatchState;IJZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.CanvasRenderer2#CanvasRenderer2(android.view.SurfaceHolder,%20androidx.wear.watchface.style.CurrentUserStyleRepository,%20androidx.wear.watchface.WatchState,%20int,%20long,%20boolean)>
pub fn[
  TSharedAssetsT,
  T0 : @AndroidView.IsSurfaceHolder,
  T1 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
  T2 : IsWatchState,
] Renderer_CanvasRenderer2::new(
  surface_holder : T0,
  current_user_style_repository : T1,
  watch_state : T2,
  canvas_type : Int32,
  interactive_draw_mode_update_delay_millis : Int64,
  clear_with_background_tint_before_rendering_highlight_layer : Bool,
) -> Renderer_CanvasRenderer2[TSharedAssetsT] {
  let args = m_renderer_canvas_renderer2__new.borrow_args(6)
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
  let made = m_renderer_canvas_renderer2__new.invoke_new(args)
  m_renderer_canvas_renderer2__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Renderer_CanvasRenderer2::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Renderer_CanvasRenderer2::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_renderer_canvas_renderer2__render : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$CanvasRenderer2", b"render", b"(Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/time/ZonedDateTime;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.CanvasRenderer2#render(android.graphics.Canvas,%20android.graphics.Rect,%20java.time.ZonedDateTime)>
pub fn[
  TSharedAssetsT,
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsRect,
  T2 : @JavaTime.IsZonedDateTime,
] Renderer_CanvasRenderer2::render(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
  canvas : T0,
  bounds : T1,
  zoned_date_time : T2,
) -> Unit {
  let args = m_renderer_canvas_renderer2__render.borrow_args(3)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = bounds.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = zoned_date_time.as_zoned_date_time().as_jobject()
  args.set_obj(2, held2)
  m_renderer_canvas_renderer2__render.invoke_void(self.0, args)
  m_renderer_canvas_renderer2__render.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_renderer_canvas_renderer2__render_highlight_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$CanvasRenderer2", b"renderHighlightLayer", b"(Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/time/ZonedDateTime;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.CanvasRenderer2#renderHighlightLayer(android.graphics.Canvas,%20android.graphics.Rect,%20java.time.ZonedDateTime)>
pub fn[
  TSharedAssetsT,
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsRect,
  T2 : @JavaTime.IsZonedDateTime,
] Renderer_CanvasRenderer2::render_highlight_layer(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
  canvas : T0,
  bounds : T1,
  zoned_date_time : T2,
) -> Unit {
  let args = m_renderer_canvas_renderer2__render_highlight_layer.borrow_args(3)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = bounds.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = zoned_date_time.as_zoned_date_time().as_jobject()
  args.set_obj(2, held2)
  m_renderer_canvas_renderer2__render_highlight_layer.invoke_void(self.0, args)
  m_renderer_canvas_renderer2__render_highlight_layer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_renderer_canvas_renderer2__render_highlight_layer_shared_assets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$CanvasRenderer2", b"renderHighlightLayer", b"(Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/time/ZonedDateTime;Landroidx/wear/watchface/Renderer$SharedAssets;)V",
  false,
)

///|
/// signature: (Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/time/ZonedDateTime;TSharedAssetsT;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.CanvasRenderer2#renderHighlightLayer(android.graphics.Canvas,%20android.graphics.Rect,%20java.time.ZonedDateTime,%20androidx.wear.watchface.Renderer.SharedAssets)>
pub fn[
  TSharedAssetsT : @JniRuntime.JavaObject,
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsRect,
  T2 : @JavaTime.IsZonedDateTime,
] Renderer_CanvasRenderer2::render_highlight_layer_shared_assets(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
  arg3 : TSharedAssetsT,
) -> Unit {
  let args = m_renderer_canvas_renderer2__render_highlight_layer_shared_assets.borrow_args(
    4,
  )
  let held0 = arg0.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_zoned_date_time().as_jobject()
  args.set_obj(2, held2)
  let held3 = arg3.as_jobject()
  args.set_obj(3, held3)
  m_renderer_canvas_renderer2__render_highlight_layer_shared_assets.invoke_void(
    self.0,
    args,
  )
  m_renderer_canvas_renderer2__render_highlight_layer_shared_assets.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_renderer_canvas_renderer2__render_shared_assets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$CanvasRenderer2", b"render", b"(Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/time/ZonedDateTime;Landroidx/wear/watchface/Renderer$SharedAssets;)V",
  false,
)

///|
/// signature: (Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/time/ZonedDateTime;TSharedAssetsT;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.CanvasRenderer2#render(android.graphics.Canvas,%20android.graphics.Rect,%20java.time.ZonedDateTime,%20androidx.wear.watchface.Renderer.SharedAssets)>
pub fn[
  TSharedAssetsT : @JniRuntime.JavaObject,
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsRect,
  T2 : @JavaTime.IsZonedDateTime,
] Renderer_CanvasRenderer2::render_shared_assets(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
  arg3 : TSharedAssetsT,
) -> Unit {
  let args = m_renderer_canvas_renderer2__render_shared_assets.borrow_args(4)
  let held0 = arg0.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_zoned_date_time().as_jobject()
  args.set_obj(2, held2)
  let held3 = arg3.as_jobject()
  args.set_obj(3, held3)
  m_renderer_canvas_renderer2__render_shared_assets.invoke_void(self.0, args)
  m_renderer_canvas_renderer2__render_shared_assets.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn[T : @JniRuntime.JavaObject, TSharedAssetsT] Renderer_CanvasRenderer2::cast(
  obj : T,
) -> Renderer_CanvasRenderer2[TSharedAssetsT]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.CanvasRenderer#getClearWithBackgroundTintBeforeRenderingHighlightLayer()>
pub fn[TSharedAssetsT] Renderer_CanvasRenderer2::clear_with_background_tint_before_rendering_highlight_layer(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
) -> Bool {
  self
  .as_renderer_canvas_renderer()
  .clear_with_background_tint_before_rendering_highlight_layer()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.CanvasRenderer#onDump(java.io.PrintWriter)>
pub fn[TSharedAssetsT, T : @JavaIo.IsPrintWriter] Renderer_CanvasRenderer2::on_dump(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
  writer : T,
) -> Unit {
  self.as_renderer_canvas_renderer().on_dump(writer)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getInteractiveDrawModeUpdateDelayMillis()>
pub fn[TSharedAssetsT] Renderer_CanvasRenderer2::interactive_draw_mode_update_delay_millis(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
) -> Int64 {
  self.as_renderer().interactive_draw_mode_update_delay_millis()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setInteractiveDrawModeUpdateDelayMillis(long)>
pub fn[TSharedAssetsT] Renderer_CanvasRenderer2::set_interactive_draw_mode_update_delay_millis(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
  arg0 : Int64,
) -> Unit {
  self.as_renderer().set_interactive_draw_mode_update_delay_millis(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getSurfaceHolder()>
pub fn[TSharedAssetsT] Renderer_CanvasRenderer2::surface_holder(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
) -> @AndroidView.SurfaceHolder {
  self.as_renderer().surface_holder()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setSurfaceHolder(android.view.SurfaceHolder)>
pub fn[TSharedAssetsT, T : @AndroidView.IsSurfaceHolder] Renderer_CanvasRenderer2::set_surface_holder(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
  arg0 : T,
) -> Unit {
  self.as_renderer().set_surface_holder(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getScreenBounds()>
pub fn[TSharedAssetsT] Renderer_CanvasRenderer2::screen_bounds(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
) -> @AndroidGraphics.Rect {
  self.as_renderer().screen_bounds()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getCenterX()>
pub fn[TSharedAssetsT] Renderer_CanvasRenderer2::center_x(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
) -> Float {
  self.as_renderer().center_x()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getCenterY()>
pub fn[TSharedAssetsT] Renderer_CanvasRenderer2::center_y(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
) -> Float {
  self.as_renderer().center_y()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getRenderParameters()>
pub fn[TSharedAssetsT] Renderer_CanvasRenderer2::render_parameters(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
) -> RenderParameters {
  self.as_renderer().render_parameters()
}

///|
/// signature: ()Ljava/util/Collection<Lkotlin/Pair<Ljava/lang/Integer;Landroidx/wear/watchface/ContentDescriptionLabel;>;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getAdditionalContentDescriptionLabels()>
pub fn[TSharedAssetsT] Renderer_CanvasRenderer2::additional_content_description_labels(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
) -> @JavaUtil.Collection[
  @Kotlin.Pair[@JavaLang.Integer, ContentDescriptionLabel],
] {
  self.as_renderer().additional_content_description_labels()
}

///|
/// signature: (Ljava/util/Collection<Lkotlin/Pair<Ljava/lang/Integer;Landroidx/wear/watchface/ContentDescriptionLabel;>;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setAdditionalContentDescriptionLabels(java.util.Collection)>
pub fn[TSharedAssetsT, T : @JavaUtil.IsCollection] Renderer_CanvasRenderer2::set_additional_content_description_labels(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
  value : T,
) -> Unit {
  self.as_renderer().set_additional_content_description_labels(value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#onDestroy()>
pub fn[TSharedAssetsT] Renderer_CanvasRenderer2::on_destroy(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
) -> Unit {
  self.as_renderer().on_destroy()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#onRenderParametersChanged(androidx.wear.watchface.RenderParameters)>
pub fn[TSharedAssetsT, T : IsRenderParameters] Renderer_CanvasRenderer2::on_render_parameters_changed(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
  render_parameters : T,
) -> Unit {
  self.as_renderer().on_render_parameters_changed(render_parameters)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getMainClockElementBounds()>
pub fn[TSharedAssetsT] Renderer_CanvasRenderer2::main_clock_element_bounds(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
) -> @AndroidGraphics.Rect {
  self.as_renderer().main_clock_element_bounds()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#shouldAnimate()>
pub fn[TSharedAssetsT] Renderer_CanvasRenderer2::should_animate(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
) -> Bool {
  self.as_renderer().should_animate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#invalidate()>
pub fn[TSharedAssetsT] Renderer_CanvasRenderer2::invalidate(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
) -> Unit {
  self.as_renderer().invalidate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#postInvalidate()>
pub fn[TSharedAssetsT] Renderer_CanvasRenderer2::post_invalidate(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
) -> Unit {
  self.as_renderer().post_invalidate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getWatchfaceColors()>
pub fn[TSharedAssetsT] Renderer_CanvasRenderer2::watchface_colors(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
) -> WatchFaceColors? {
  self.as_renderer().watchface_colors()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setWatchfaceColors(androidx.wear.watchface.WatchFaceColors)>
pub fn[TSharedAssetsT, T : IsWatchFaceColors] Renderer_CanvasRenderer2::set_watchface_colors(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
  value : T?,
) -> Unit {
  self.as_renderer().set_watchface_colors(value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#sendPreviewImageNeedsUpdateRequest()>
pub fn[TSharedAssetsT] Renderer_CanvasRenderer2::send_preview_image_needs_update_request(
  self : Renderer_CanvasRenderer2[TSharedAssetsT],
) -> Unit {
  self.as_renderer().send_preview_image_needs_update_request()
}
