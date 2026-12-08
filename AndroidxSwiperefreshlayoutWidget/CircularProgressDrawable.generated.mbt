///|
/// Drawable that renders the animated indeterminate progress indicator in the Material design style without depending on API level 11.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable>
/// java: androidx.swiperefreshlayout.widget.CircularProgressDrawable
pub struct CircularProgressDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CircularProgressDrawable with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CircularProgressDrawable with fn from_jobject(
  obj,
) {
  CircularProgressDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for CircularProgressDrawable with fn static_class_name() {
  Some(b"androidx/swiperefreshlayout/widget/CircularProgressDrawable")
}

///|
pub impl Eq for CircularProgressDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CircularProgressDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CircularProgressDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CircularProgressDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CircularProgressDrawable with Eq::{equal, not_equal}

///|
pub extend CircularProgressDrawable with Hash::{hash_combine, hash}

///|
pub extend CircularProgressDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for CircularProgressDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CircularProgressDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CircularProgressDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsCircularProgressDrawable {
  fn as_circular_progress_drawable(Self) -> CircularProgressDrawable
}

///|
pub impl IsCircularProgressDrawable for CircularProgressDrawable with fn as_circular_progress_drawable(
  self,
) {
  self
}

///|
pub extend CircularProgressDrawable with IsCircularProgressDrawable::{
  as_circular_progress_drawable,
}

///|
pub impl @AndroidGraphicsDrawable.IsAnimatable for CircularProgressDrawable with fn as_animatable(
  self,
) {
  @AndroidGraphicsDrawable.Animatable::from_jobject(self.0)
}

///|
pub extend CircularProgressDrawable with @AndroidGraphicsDrawable.IsAnimatable::{
  as_animatable,
}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable for CircularProgressDrawable with fn as_drawable(
  self,
) {
  @AndroidGraphicsDrawable.Drawable::from_jobject(self.0)
}

///|
pub extend CircularProgressDrawable with @AndroidGraphicsDrawable.IsDrawable::{
  as_drawable,
}

///|
pub impl @JavaLang.IsObject for CircularProgressDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CircularProgressDrawable with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#DEFAULT>
pub const CircularProgressDrawable_DEFAULT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#LARGE>
pub const CircularProgressDrawable_LARGE : Int32 = 0

///|
let m_circular_progress_drawable__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"getAlpha", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#getAlpha()>
pub fn CircularProgressDrawable::alpha(
  self : CircularProgressDrawable,
) -> Int32 {
  let value = m_circular_progress_drawable__alpha.invoke_i32_0(self.0)
  value
}

///|
let m_circular_progress_drawable__arrow_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"getArrowEnabled",
  b"()Z", false,
)

///|
/// Returns `true` if the arrow at the end of the spinner is shown.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#getArrowEnabled()>
pub fn CircularProgressDrawable::arrow_enabled(
  self : CircularProgressDrawable,
) -> Bool {
  let value = m_circular_progress_drawable__arrow_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_circular_progress_drawable__arrow_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"getArrowHeight",
  b"()F", false,
)

///|
/// Returns the arrow height in pixels.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#getArrowHeight()>
pub fn CircularProgressDrawable::arrow_height(
  self : CircularProgressDrawable,
) -> Float {
  let value = m_circular_progress_drawable__arrow_height.invoke_f32_0(self.0)
  value
}

///|
let m_circular_progress_drawable__arrow_scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"getArrowScale",
  b"()F", false,
)

///|
/// Returns the scale of the arrow at the end of the spinner.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#getArrowScale()>
pub fn CircularProgressDrawable::arrow_scale(
  self : CircularProgressDrawable,
) -> Float {
  let value = m_circular_progress_drawable__arrow_scale.invoke_f32_0(self.0)
  value
}

///|
let m_circular_progress_drawable__arrow_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"getArrowWidth",
  b"()F", false,
)

///|
/// Returns the arrow width in pixels.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#getArrowWidth()>
pub fn CircularProgressDrawable::arrow_width(
  self : CircularProgressDrawable,
) -> Float {
  let value = m_circular_progress_drawable__arrow_width.invoke_f32_0(self.0)
  value
}

///|
let m_circular_progress_drawable__background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"getBackgroundColor",
  b"()I", false,
)

///|
/// Returns the background color of the circle drawn inside the drawable.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#getBackgroundColor()>
pub fn CircularProgressDrawable::background_color(
  self : CircularProgressDrawable,
) -> Int32 {
  let value = m_circular_progress_drawable__background_color.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_circular_progress_drawable__center_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"getCenterRadius",
  b"()F", false,
)

///|
/// Returns the center radius for the progress spinner in pixels.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#getCenterRadius()>
pub fn CircularProgressDrawable::center_radius(
  self : CircularProgressDrawable,
) -> Float {
  let value = m_circular_progress_drawable__center_radius.invoke_f32_0(self.0)
  value
}

///|
let m_circular_progress_drawable__color_scheme_colors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"getColorSchemeColors",
  b"()[I", false,
)

///|
/// Returns the colors used in the progress animation
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#getColorSchemeColors()>
pub fn CircularProgressDrawable::color_scheme_colors(
  self : CircularProgressDrawable,
) -> @JniRuntime.JIntArray {
  let value = m_circular_progress_drawable__color_scheme_colors.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
let m_circular_progress_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] CircularProgressDrawable::draw(
  self : CircularProgressDrawable,
  canvas : T,
) -> Unit {
  m_circular_progress_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_circular_progress_drawable__end_trim : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"getEndTrim",
  b"()F", false,
)

///|
/// Returns the end trim for the progress spinner arc
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#getEndTrim()>
pub fn CircularProgressDrawable::end_trim(
  self : CircularProgressDrawable,
) -> Float {
  let value = m_circular_progress_drawable__end_trim.invoke_f32_0(self.0)
  value
}

///|
let m_circular_progress_drawable__is_running : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"isRunning", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#isRunning()>
pub fn CircularProgressDrawable::is_running(
  self : CircularProgressDrawable,
) -> Bool {
  let value = m_circular_progress_drawable__is_running.invoke_bool_0(self.0)
  value
}

///|
let m_circular_progress_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#CircularProgressDrawable(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] CircularProgressDrawable::new(
  context : T,
) -> CircularProgressDrawable {
  let made = m_circular_progress_drawable__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => CircularProgressDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CircularProgressDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_circular_progress_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"getOpacity",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#getOpacity()>
pub fn CircularProgressDrawable::opacity(
  self : CircularProgressDrawable,
) -> Int32 {
  let value = m_circular_progress_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
let m_circular_progress_drawable__progress_rotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"getProgressRotation",
  b"()F", false,
)

///|
/// Returns the amount of rotation applied to the progress spinner.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#getProgressRotation()>
pub fn CircularProgressDrawable::progress_rotation(
  self : CircularProgressDrawable,
) -> Float {
  let value = m_circular_progress_drawable__progress_rotation.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_circular_progress_drawable__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"setAlpha", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#setAlpha(int)>
pub fn CircularProgressDrawable::set_alpha(
  self : CircularProgressDrawable,
  alpha : Int32,
) -> Unit {
  m_circular_progress_drawable__set_alpha.invoke_void_i32(self.0, alpha)
}

///|
let m_circular_progress_drawable__set_arrow_dimensions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"setArrowDimensions",
  b"(FF)V", false,
)

///|
/// Sets the dimensions of the arrow at the end of the spinner in pixels.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#setArrowDimensions(float,%20float)>
pub fn CircularProgressDrawable::set_arrow_dimensions(
  self : CircularProgressDrawable,
  width : Float,
  height : Float,
) -> Unit {
  m_circular_progress_drawable__set_arrow_dimensions.invoke_void_f32_f32(
    self.0,
    width,
    height,
  )
}

///|
let m_circular_progress_drawable__set_arrow_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"setArrowEnabled",
  b"(Z)V", false,
)

///|
/// Sets if the arrow at the end of the spinner should be shown.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#setArrowEnabled(boolean)>
pub fn CircularProgressDrawable::set_arrow_enabled(
  self : CircularProgressDrawable,
  show : Bool,
) -> Unit {
  m_circular_progress_drawable__set_arrow_enabled.invoke_void_bool(self.0, show)
}

///|
let m_circular_progress_drawable__set_arrow_scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"setArrowScale",
  b"(F)V", false,
)

///|
/// Sets the scale of the arrow at the end of the spinner.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#setArrowScale(float)>
pub fn CircularProgressDrawable::set_arrow_scale(
  self : CircularProgressDrawable,
  scale : Float,
) -> Unit {
  m_circular_progress_drawable__set_arrow_scale.invoke_void_f32(self.0, scale)
}

///|
let m_circular_progress_drawable__set_background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"setBackgroundColor",
  b"(I)V", false,
)

///|
/// Sets the background color of the circle inside the drawable.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#setBackgroundColor(int)>
pub fn CircularProgressDrawable::set_background_color(
  self : CircularProgressDrawable,
  color : Int32,
) -> Unit {
  m_circular_progress_drawable__set_background_color.invoke_void_i32(
    self.0,
    color,
  )
}

///|
let m_circular_progress_drawable__set_center_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"setCenterRadius",
  b"(F)V", false,
)

///|
/// Sets the center radius for the progress spinner in pixels.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#setCenterRadius(float)>
pub fn CircularProgressDrawable::set_center_radius(
  self : CircularProgressDrawable,
  center_radius : Float,
) -> Unit {
  m_circular_progress_drawable__set_center_radius.invoke_void_f32(
    self.0,
    center_radius,
  )
}

///|
let m_circular_progress_drawable__set_color_filter_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"setColorFilter",
  b"(Landroid/graphics/ColorFilter;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] CircularProgressDrawable::set_color_filter_color_filter(
  self : CircularProgressDrawable,
  color_filter : T,
) -> Unit {
  m_circular_progress_drawable__set_color_filter_color_filter.invoke_void_obj(
    self.0,
    color_filter.as_color_filter().as_jobject(),
  )
}

///|
let m_circular_progress_drawable__set_color_scheme_colors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"setColorSchemeColors",
  b"([I)V", false,
)

///|
/// Sets the colors used in the progress animation from a color list.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#setColorSchemeColors(int[])>
pub fn CircularProgressDrawable::set_color_scheme_colors(
  self : CircularProgressDrawable,
  colors : @JniRuntime.JIntArray,
) -> Unit {
  m_circular_progress_drawable__set_color_scheme_colors.invoke_void_obj(
    self.0,
    colors.as_jobject(),
  )
}

///|
let m_circular_progress_drawable__set_progress_rotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"setProgressRotation",
  b"(F)V", false,
)

///|
/// Sets the amount of rotation to apply to the progress spinner.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#setProgressRotation(float)>
pub fn CircularProgressDrawable::set_progress_rotation(
  self : CircularProgressDrawable,
  rotation : Float,
) -> Unit {
  m_circular_progress_drawable__set_progress_rotation.invoke_void_f32(
    self.0,
    rotation,
  )
}

///|
let m_circular_progress_drawable__set_start_end_trim : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"setStartEndTrim",
  b"(FF)V", false,
)

///|
/// Sets the start and end trim for the progress spinner arc.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#setStartEndTrim(float,%20float)>
pub fn CircularProgressDrawable::set_start_end_trim(
  self : CircularProgressDrawable,
  start : Float,
  end : Float,
) -> Unit {
  m_circular_progress_drawable__set_start_end_trim.invoke_void_f32_f32(
    self.0,
    start,
    end,
  )
}

///|
let m_circular_progress_drawable__set_stroke_cap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"setStrokeCap",
  b"(Landroid/graphics/Paint$Cap;)V", false,
)

///|
/// Sets the stroke cap of the progress spinner.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#setStrokeCap(android.graphics.Paint.Cap)>
pub fn[T : @AndroidGraphics.IsPaint_Cap] CircularProgressDrawable::set_stroke_cap(
  self : CircularProgressDrawable,
  stroke_cap : T,
) -> Unit {
  m_circular_progress_drawable__set_stroke_cap.invoke_void_obj(
    self.0,
    stroke_cap.as_paint_cap().as_jobject(),
  )
}

///|
let m_circular_progress_drawable__set_stroke_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"setStrokeWidth",
  b"(F)V", false,
)

///|
/// Sets the stroke width for the progress spinner in pixels.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#setStrokeWidth(float)>
pub fn CircularProgressDrawable::set_stroke_width(
  self : CircularProgressDrawable,
  stroke_width : Float,
) -> Unit {
  m_circular_progress_drawable__set_stroke_width.invoke_void_f32(
    self.0,
    stroke_width,
  )
}

///|
let m_circular_progress_drawable__set_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"setStyle", b"(I)V",
  false,
)

///|
/// Sets the overall size for the progress spinner.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#setStyle(int)>
pub fn CircularProgressDrawable::set_style(
  self : CircularProgressDrawable,
  size : Int32,
) -> Unit {
  m_circular_progress_drawable__set_style.invoke_void_i32(self.0, size)
}

///|
let m_circular_progress_drawable__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"start", b"()V",
  false,
)

///|
/// Starts the animation for the spinner.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#start()>
pub fn CircularProgressDrawable::start(self : CircularProgressDrawable) -> Unit {
  m_circular_progress_drawable__start.invoke_void_0(self.0)
}

///|
let m_circular_progress_drawable__start_trim : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"getStartTrim",
  b"()F", false,
)

///|
/// Returns the start trim for the progress spinner arc
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#getStartTrim()>
pub fn CircularProgressDrawable::start_trim(
  self : CircularProgressDrawable,
) -> Float {
  let value = m_circular_progress_drawable__start_trim.invoke_f32_0(self.0)
  value
}

///|
let m_circular_progress_drawable__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"stop", b"()V",
  false,
)

///|
/// Stops the animation for the spinner.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#stop()>
pub fn CircularProgressDrawable::stop(self : CircularProgressDrawable) -> Unit {
  m_circular_progress_drawable__stop.invoke_void_0(self.0)
}

///|
let m_circular_progress_drawable__stroke_cap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"getStrokeCap",
  b"()Landroid/graphics/Paint$Cap;", false,
)

///|
/// Returns the stroke cap of the progress spinner.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#getStrokeCap()>
pub fn CircularProgressDrawable::stroke_cap(
  self : CircularProgressDrawable,
) -> @AndroidGraphics.Paint_Cap {
  let value = m_circular_progress_drawable__stroke_cap.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Paint_Cap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Paint_Cap::from_jobject(obj)
  }
}

///|
let m_circular_progress_drawable__stroke_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/CircularProgressDrawable", b"getStrokeWidth",
  b"()F", false,
)

///|
/// Returns the stroke width for the progress spinner in pixels.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/CircularProgressDrawable#getStrokeWidth()>
pub fn CircularProgressDrawable::stroke_width(
  self : CircularProgressDrawable,
) -> Float {
  let value = m_circular_progress_drawable__stroke_width.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CircularProgressDrawable::cast(
  obj : T,
) -> CircularProgressDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn CircularProgressDrawable::set_bounds_int_int_int_int(
  self : CircularProgressDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_drawable().set_bounds_int_int_int_int(left, top, right, bottom)
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CircularProgressDrawable::set_bounds(
  self : CircularProgressDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CircularProgressDrawable::copy_bounds_rect(
  self : CircularProgressDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn CircularProgressDrawable::copy_bounds(
  self : CircularProgressDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn CircularProgressDrawable::bounds(
  self : CircularProgressDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn CircularProgressDrawable::dirty_bounds(
  self : CircularProgressDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn CircularProgressDrawable::set_changing_configurations(
  self : CircularProgressDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Return a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getChangingConfigurations()>
pub fn CircularProgressDrawable::changing_configurations(
  self : CircularProgressDrawable,
) -> Int32 {
  self.as_drawable().changing_configurations()
}

///|
/// Set to true to have the drawable dither its colors when drawn to a device with fewer than 8-bits per color component.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setDither(boolean)>
pub fn CircularProgressDrawable::set_dither(
  self : CircularProgressDrawable,
  dither : Bool,
) -> Unit {
  self.as_drawable().set_dither(dither)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn CircularProgressDrawable::set_filter_bitmap(
  self : CircularProgressDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn CircularProgressDrawable::is_filter_bitmap(
  self : CircularProgressDrawable,
) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable_Callback] CircularProgressDrawable::set_callback(
  self : CircularProgressDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn CircularProgressDrawable::callback(
  self : CircularProgressDrawable,
) -> @AndroidGraphicsDrawable.Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn CircularProgressDrawable::invalidate_self(
  self : CircularProgressDrawable,
) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] CircularProgressDrawable::schedule_self(
  self : CircularProgressDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] CircularProgressDrawable::unschedule_self(
  self : CircularProgressDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn CircularProgressDrawable::layout_direction(
  self : CircularProgressDrawable,
) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn CircularProgressDrawable::set_layout_direction(
  self : CircularProgressDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Called when the drawable's resolved layout direction changes.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLayoutDirectionChanged(int)>
pub fn CircularProgressDrawable::on_layout_direction_changed(
  self : CircularProgressDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().on_layout_direction_changed(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] CircularProgressDrawable::set_color_filter_int_mode(
  self : CircularProgressDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn CircularProgressDrawable::set_tint(
  self : CircularProgressDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies tint color for this drawable as a color state list.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] CircularProgressDrawable::set_tint_list(
  self : CircularProgressDrawable,
  tint : T?,
) -> Unit {
  self.as_drawable().set_tint_list(tint)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] CircularProgressDrawable::set_tint_mode(
  self : CircularProgressDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] CircularProgressDrawable::set_tint_blend_mode(
  self : CircularProgressDrawable,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().set_tint_blend_mode(blend_mode)
}

///|
/// Returns the current color filter, or `null` if none set.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getColorFilter()>
pub fn CircularProgressDrawable::color_filter(
  self : CircularProgressDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable().color_filter()
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn CircularProgressDrawable::clear_color_filter(
  self : CircularProgressDrawable,
) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Specifies the hotspot's location within the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspot(float,%20float)>
pub fn CircularProgressDrawable::set_hotspot(
  self : CircularProgressDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable().set_hotspot(x, y)
}

///|
/// Sets the bounds to which the hotspot is constrained, if they should be different from the drawable bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn CircularProgressDrawable::set_hotspot_bounds(
  self : CircularProgressDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_drawable().set_hotspot_bounds(left, top, right, bottom)
}

///|
/// Populates `outRect` with the hotspot bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CircularProgressDrawable::get_hotspot_bounds(
  self : CircularProgressDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable().get_hotspot_bounds(out_rect)
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn CircularProgressDrawable::is_projected(
  self : CircularProgressDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Indicates whether this drawable will change its appearance based on state.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isStateful()>
pub fn CircularProgressDrawable::is_stateful(
  self : CircularProgressDrawable,
) -> Bool {
  self.as_drawable().is_stateful()
}

///|
/// Indicates whether this drawable has at least one state spec explicitly specifying `android.R.attr#state_focused`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#hasFocusStateSpecified()>
pub fn CircularProgressDrawable::has_focus_state_specified(
  self : CircularProgressDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().has_focus_state_specified()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn CircularProgressDrawable::set_state(
  self : CircularProgressDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn CircularProgressDrawable::state(
  self : CircularProgressDrawable,
) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// If this Drawable does transition animations between states, ask that it immediately jump to the current state and skip any active animations.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#jumpToCurrentState()>
pub fn CircularProgressDrawable::jump_to_current_state(
  self : CircularProgressDrawable,
) -> Unit {
  self.as_drawable().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn CircularProgressDrawable::current(
  self : CircularProgressDrawable,
) -> @AndroidGraphicsDrawable.Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn CircularProgressDrawable::set_level(
  self : CircularProgressDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn CircularProgressDrawable::level(
  self : CircularProgressDrawable,
) -> Int32 {
  self.as_drawable().level()
}

///|
/// Set whether this Drawable is visible.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setVisible(boolean,%20boolean)>
pub fn CircularProgressDrawable::set_visible(
  self : CircularProgressDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn CircularProgressDrawable::is_visible(
  self : CircularProgressDrawable,
) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Set whether this Drawable is automatically mirrored when its layout direction is RTL (right-to left).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setAutoMirrored(boolean)>
pub fn CircularProgressDrawable::set_auto_mirrored(
  self : CircularProgressDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_drawable().set_auto_mirrored(mirrored)
}

///|
/// Tells if this Drawable will be automatically mirrored when its layout direction is RTL right-to-left.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isAutoMirrored()>
pub fn CircularProgressDrawable::is_auto_mirrored(
  self : CircularProgressDrawable,
) -> Bool {
  self.as_drawable().is_auto_mirrored()
}

///|
/// Applies the specified theme to this Drawable and its children.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] CircularProgressDrawable::apply_theme(
  self : CircularProgressDrawable,
  t : T,
) -> Unit {
  self.as_drawable().apply_theme(t)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#canApplyTheme()>
pub fn CircularProgressDrawable::can_apply_theme(
  self : CircularProgressDrawable,
) -> Bool {
  self.as_drawable().can_apply_theme()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn CircularProgressDrawable::transparent_region(
  self : CircularProgressDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Override this in your subclass to change appearance if you recognize the specified state.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onStateChange(int[])>
pub fn CircularProgressDrawable::on_state_change(
  self : CircularProgressDrawable,
  state : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().on_state_change(state)
}

///|
/// Override this in your subclass to change appearance if you vary based on level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLevelChange(int)>
pub fn CircularProgressDrawable::on_level_change(
  self : CircularProgressDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().on_level_change(level)
}

///|
/// Override this in your subclass to change appearance if you vary based on the bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CircularProgressDrawable::on_bounds_change(
  self : CircularProgressDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().on_bounds_change(bounds)
}

///|
/// Returns the drawable's intrinsic width.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getIntrinsicWidth()>
pub fn CircularProgressDrawable::intrinsic_width(
  self : CircularProgressDrawable,
) -> Int32 {
  self.as_drawable().intrinsic_width()
}

///|
/// Returns the drawable's intrinsic height.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getIntrinsicHeight()>
pub fn CircularProgressDrawable::intrinsic_height(
  self : CircularProgressDrawable,
) -> Int32 {
  self.as_drawable().intrinsic_height()
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn CircularProgressDrawable::minimum_width(
  self : CircularProgressDrawable,
) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn CircularProgressDrawable::minimum_height(
  self : CircularProgressDrawable,
) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Return in padding the insets suggested by this Drawable for placing content inside the drawable's bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] CircularProgressDrawable::get_padding(
  self : CircularProgressDrawable,
  padding : T,
) -> Bool {
  self.as_drawable().get_padding(padding)
}

///|
/// Return in insets the layout insets suggested by this Drawable for use with alignment operations during layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOpticalInsets()>
pub fn CircularProgressDrawable::optical_insets(
  self : CircularProgressDrawable,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  self.as_drawable().optical_insets()
}

///|
/// Called to get the drawable to populate the Outline that defines its drawing area.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] CircularProgressDrawable::get_outline(
  self : CircularProgressDrawable,
  outline : T,
) -> Unit {
  self.as_drawable().get_outline(outline)
}

///|
/// Make this drawable mutable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#mutate()>
pub fn CircularProgressDrawable::mutate(
  self : CircularProgressDrawable,
) -> @AndroidGraphicsDrawable.Drawable {
  self.as_drawable().mutate()
}

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] CircularProgressDrawable::inflate(
  self : CircularProgressDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}

///|
/// Inflate this Drawable from an XML resource optionally styled by a theme.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] CircularProgressDrawable::inflate_theme(
  self : CircularProgressDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate_theme(r, parser, attrs, theme)
}

///|
/// Return a `ConstantState` instance that holds the shared state of this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getConstantState()>
pub fn CircularProgressDrawable::constant_state(
  self : CircularProgressDrawable,
) -> @AndroidGraphicsDrawable.Drawable_ConstantState? {
  self.as_drawable().constant_state()
}
