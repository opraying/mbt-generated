///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer>
/// java: androidx.wear.watchface.Renderer
pub struct Renderer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Renderer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Renderer with fn from_jobject(obj) {
  Renderer(obj)
}

///|
pub impl @JniRuntime.JavaObject for Renderer with fn static_class_name() {
  Some(b"androidx/wear/watchface/Renderer")
}

///|
pub impl Eq for Renderer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Renderer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Renderer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Renderer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Renderer with Eq::{equal, not_equal}

///|
pub extend Renderer with Hash::{hash_combine, hash}

///|
pub extend Renderer with Show::{output, to_string}

///|
pub impl @debug.Debug for Renderer with fn to_repr(self) {
  @debug.Repr::opaque_("Renderer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Renderer with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderer {
  fn as_renderer(Self) -> Renderer
}

///|
pub impl IsRenderer for Renderer with fn as_renderer(self) {
  self
}

///|
pub extend Renderer with IsRenderer::{as_renderer}

///|
pub impl @JavaLang.IsObject for Renderer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Renderer with @JavaLang.IsObject::{as_object}

///|
let f_renderer__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/Renderer", b"Companion", b"Landroidx/wear/watchface/Renderer$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#Companion>
pub fn Renderer::get_companion() -> Renderer_Companion {
  match f_renderer__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Renderer_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Renderer_Companion::from_jobject(obj)
  }
}

///|
let m_renderer__additional_content_description_labels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"getAdditionalContentDescriptionLabels",
  b"()Ljava/util/Collection;", false,
)

///|
/// signature: ()Ljava/util/Collection<Lkotlin/Pair<Ljava/lang/Integer;Landroidx/wear/watchface/ContentDescriptionLabel;>;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getAdditionalContentDescriptionLabels()>
pub fn Renderer::additional_content_description_labels(
  self : Renderer,
) -> @JavaUtil.Collection[
  @Kotlin.Pair[@JavaLang.Integer, ContentDescriptionLabel],
] {
  let value = m_renderer__additional_content_description_labels.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Collection::from_jobject(obj)
  }
}

///|
let m_renderer__center_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"getCenterX", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getCenterX()>
pub fn Renderer::center_x(self : Renderer) -> Float {
  let value = m_renderer__center_x.invoke_f32_0(self.0)
  value
}

///|
let m_renderer__center_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"getCenterY", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getCenterY()>
pub fn Renderer::center_y(self : Renderer) -> Float {
  let value = m_renderer__center_y.invoke_f32_0(self.0)
  value
}

///|
let m_renderer__interactive_draw_mode_update_delay_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"getInteractiveDrawModeUpdateDelayMillis",
  b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getInteractiveDrawModeUpdateDelayMillis()>
pub fn Renderer::interactive_draw_mode_update_delay_millis(
  self : Renderer,
) -> Int64 {
  let value = m_renderer__interactive_draw_mode_update_delay_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_renderer__invalidate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"invalidate", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#invalidate()>
pub fn Renderer::invalidate(self : Renderer) -> Unit {
  m_renderer__invalidate.invoke_void_0(self.0)
}

///|
let m_renderer__main_clock_element_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"getMainClockElementBounds", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getMainClockElementBounds()>
pub fn Renderer::main_clock_element_bounds(
  self : Renderer,
) -> @AndroidGraphics.Rect {
  let value = m_renderer__main_clock_element_bounds.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_renderer__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"onDestroy", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#onDestroy()>
pub fn Renderer::on_destroy(self : Renderer) -> Unit {
  m_renderer__on_destroy.invoke_void_0(self.0)
}

///|
let m_renderer__on_dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"onDump", b"(Ljava/io/PrintWriter;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#onDump(java.io.PrintWriter)>
pub fn[T : @JavaIo.IsPrintWriter] Renderer::on_dump(
  self : Renderer,
  writer : T,
) -> Unit {
  m_renderer__on_dump.invoke_void_obj(
    self.0,
    writer.as_print_writer().as_jobject(),
  )
}

///|
let m_renderer__on_render_parameters_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"onRenderParametersChanged", b"(Landroidx/wear/watchface/RenderParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#onRenderParametersChanged(androidx.wear.watchface.RenderParameters)>
pub fn[T : IsRenderParameters] Renderer::on_render_parameters_changed(
  self : Renderer,
  render_parameters : T,
) -> Unit {
  m_renderer__on_render_parameters_changed.invoke_void_obj(
    self.0,
    render_parameters.as_render_parameters().as_jobject(),
  )
}

///|
let m_renderer__post_invalidate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"postInvalidate", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#postInvalidate()>
pub fn Renderer::post_invalidate(self : Renderer) -> Unit {
  m_renderer__post_invalidate.invoke_void_0(self.0)
}

///|
let m_renderer__render_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"getRenderParameters", b"()Landroidx/wear/watchface/RenderParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getRenderParameters()>
pub fn Renderer::render_parameters(self : Renderer) -> RenderParameters {
  let value = m_renderer__render_parameters.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RenderParameters::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RenderParameters::from_jobject(obj)
  }
}

///|
let m_renderer__screen_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"getScreenBounds", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getScreenBounds()>
pub fn Renderer::screen_bounds(self : Renderer) -> @AndroidGraphics.Rect {
  let value = m_renderer__screen_bounds.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
let m_renderer__send_preview_image_needs_update_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"sendPreviewImageNeedsUpdateRequest", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#sendPreviewImageNeedsUpdateRequest()>
pub fn Renderer::send_preview_image_needs_update_request(
  self : Renderer,
) -> Unit {
  m_renderer__send_preview_image_needs_update_request.invoke_void_0(self.0)
}

///|
let m_renderer__set_additional_content_description_labels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"setAdditionalContentDescriptionLabels",
  b"(Ljava/util/Collection;)V", false,
)

///|
/// signature: (Ljava/util/Collection<Lkotlin/Pair<Ljava/lang/Integer;Landroidx/wear/watchface/ContentDescriptionLabel;>;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setAdditionalContentDescriptionLabels(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] Renderer::set_additional_content_description_labels(
  self : Renderer,
  value : T,
) -> Unit {
  m_renderer__set_additional_content_description_labels.invoke_void_obj(
    self.0,
    value.as_collection().as_jobject(),
  )
}

///|
let m_renderer__set_interactive_draw_mode_update_delay_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"setInteractiveDrawModeUpdateDelayMillis",
  b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setInteractiveDrawModeUpdateDelayMillis(long)>
pub fn Renderer::set_interactive_draw_mode_update_delay_millis(
  self : Renderer,
  arg0 : Int64,
) -> Unit {
  m_renderer__set_interactive_draw_mode_update_delay_millis.invoke_void_i64(
    self.0,
    arg0,
  )
}

///|
let m_renderer__set_surface_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"setSurfaceHolder", b"(Landroid/view/SurfaceHolder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setSurfaceHolder(android.view.SurfaceHolder)>
pub fn[T : @AndroidView.IsSurfaceHolder] Renderer::set_surface_holder(
  self : Renderer,
  arg0 : T,
) -> Unit {
  m_renderer__set_surface_holder.invoke_void_obj(
    self.0,
    arg0.as_surface_holder().as_jobject(),
  )
}

///|
let m_renderer__set_watchface_colors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"setWatchfaceColors", b"(Landroidx/wear/watchface/WatchFaceColors;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#setWatchfaceColors(androidx.wear.watchface.WatchFaceColors)>
pub fn[T : IsWatchFaceColors] Renderer::set_watchface_colors(
  self : Renderer,
  value : T?,
) -> Unit {
  let held0 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_watch_face_colors().as_jobject()
  }
  m_renderer__set_watchface_colors.invoke_void_obj(self.0, held0)
}

///|
let m_renderer__should_animate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"shouldAnimate", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#shouldAnimate()>
pub fn Renderer::should_animate(self : Renderer) -> Bool {
  let value = m_renderer__should_animate.invoke_bool_0(self.0)
  value
}

///|
let m_renderer__surface_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"getSurfaceHolder", b"()Landroid/view/SurfaceHolder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getSurfaceHolder()>
pub fn Renderer::surface_holder(self : Renderer) -> @AndroidView.SurfaceHolder {
  let value = m_renderer__surface_holder.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.SurfaceHolder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.SurfaceHolder::from_jobject(obj)
  }
}

///|
let m_renderer__watchface_colors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer", b"getWatchfaceColors", b"()Landroidx/wear/watchface/WatchFaceColors;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer#getWatchfaceColors()>
pub fn Renderer::watchface_colors(self : Renderer) -> WatchFaceColors? {
  let value = m_renderer__watchface_colors.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WatchFaceColors::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Renderer::cast(obj : T) -> Renderer? {
  @JniRuntime.cast(obj.as_jobject())
}
