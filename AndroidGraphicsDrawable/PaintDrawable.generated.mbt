///|
/// Drawable that draws its bounds in the given paint, with optional rounded corners.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/PaintDrawable>
/// java: android.graphics.drawable.PaintDrawable
pub struct PaintDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PaintDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PaintDrawable with fn from_jobject(obj) {
  PaintDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for PaintDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/PaintDrawable")
}

///|
pub impl Eq for PaintDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PaintDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PaintDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PaintDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PaintDrawable with Eq::{equal, not_equal}

///|
pub extend PaintDrawable with Hash::{hash_combine, hash}

///|
pub extend PaintDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for PaintDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PaintDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PaintDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsPaintDrawable {
  fn as_paint_drawable(Self) -> PaintDrawable
}

///|
pub impl IsPaintDrawable for PaintDrawable with fn as_paint_drawable(self) {
  self
}

///|
pub extend PaintDrawable with IsPaintDrawable::{as_paint_drawable}

///|
pub impl IsDrawable for PaintDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend PaintDrawable with IsDrawable::{as_drawable}

///|
pub impl IsShapeDrawable for PaintDrawable with fn as_shape_drawable(self) {
  ShapeDrawable::from_jobject(self.0)
}

///|
pub extend PaintDrawable with IsShapeDrawable::{as_shape_drawable}

///|
pub impl @JavaLang.IsObject for PaintDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PaintDrawable with @JavaLang.IsObject::{as_object}

///|
let m_paint_drawable__inflate_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/PaintDrawable", b"inflateTag", b"(Ljava/lang/String;Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/PaintDrawable#inflateTag(java.lang.String,%20android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T1 : @AndroidContentRes.IsResources,
  T2 : @OrgXmlpullV1.IsXmlPullParser,
  T3 : @AndroidUtil.IsAttributeSet,
] PaintDrawable::inflate_tag(
  self : PaintDrawable,
  name : String,
  r : T1,
  parser : T2,
  attrs : T3,
) -> Bool {
  let args = m_paint_drawable__inflate_tag.borrow_args(4)
  args.set_string(0, name)
  let held1 = r.as_resources().as_jobject()
  args.set_obj(1, held1)
  let held2 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(2, held2)
  let held3 = attrs.as_attribute_set().as_jobject()
  args.set_obj(3, held3)
  let value = m_paint_drawable__inflate_tag.invoke_bool(self.0, args)
  args.drop_locals()
  m_paint_drawable__inflate_tag.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_paint_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/PaintDrawable", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/PaintDrawable#PaintDrawable()>
pub fn PaintDrawable::new() -> PaintDrawable {
  let made = m_paint_drawable__new.invoke_new_0()
  match made {
    Some(obj) => PaintDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PaintDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_paint_drawable__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/PaintDrawable", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/PaintDrawable#PaintDrawable(int)>
pub fn PaintDrawable::new_int(color : Int32) -> PaintDrawable {
  let made = m_paint_drawable__new_int.invoke_new_i32(color)
  match made {
    Some(obj) => PaintDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PaintDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_paint_drawable__set_corner_radii : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/PaintDrawable", b"setCornerRadii", b"([F)V", false,
)

///|
/// Specify radii for each of the 4 corners.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/PaintDrawable#setCornerRadii(float[])>
pub fn PaintDrawable::set_corner_radii(
  self : PaintDrawable,
  radii : @JniRuntime.JFloatArray,
) -> Unit {
  m_paint_drawable__set_corner_radii.invoke_void_obj(self.0, radii.as_jobject())
}

///|
let m_paint_drawable__set_corner_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/PaintDrawable", b"setCornerRadius", b"(F)V", false,
)

///|
/// Specify radius for the corners of the rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/PaintDrawable#setCornerRadius(float)>
pub fn PaintDrawable::set_corner_radius(
  self : PaintDrawable,
  radius : Float,
) -> Unit {
  m_paint_drawable__set_corner_radius.invoke_void_f32(self.0, radius)
}

///|
pub fn[T : @JniRuntime.JavaObject] PaintDrawable::cast(
  obj : T,
) -> PaintDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the Shape of this ShapeDrawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getShape()>
pub fn PaintDrawable::shape(
  self : PaintDrawable,
) -> @AndroidGraphicsDrawableShapes.Shape? {
  self.as_shape_drawable().shape()
}

///|
/// Sets the Shape of this ShapeDrawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setShape(android.graphics.drawable.shapes.Shape)>
pub fn[T : @AndroidGraphicsDrawableShapes.IsShape] PaintDrawable::set_shape(
  self : PaintDrawable,
  s : T,
) -> Unit {
  self.as_shape_drawable().set_shape(s)
}

///|
/// Sets a ShaderFactory to which requests for a `android.graphics.Shader` object will be made.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setShaderFactory(android.graphics.drawable.ShapeDrawable.ShaderFactory)>
pub fn[T : IsShapeDrawable_ShaderFactory] PaintDrawable::set_shader_factory(
  self : PaintDrawable,
  fact : T,
) -> Unit {
  self.as_shape_drawable().set_shader_factory(fact)
}

///|
/// Returns the ShaderFactory used by this ShapeDrawable for requesting a `android.graphics.Shader`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getShaderFactory()>
pub fn PaintDrawable::shader_factory(
  self : PaintDrawable,
) -> ShapeDrawable_ShaderFactory? {
  self.as_shape_drawable().shader_factory()
}

///|
/// Returns the Paint used to draw the shape.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getPaint()>
pub fn PaintDrawable::paint(self : PaintDrawable) -> @AndroidGraphics.Paint? {
  self.as_shape_drawable().paint()
}

///|
/// Sets padding for the shape.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setPadding(int,%20int,%20int,%20int)>
pub fn PaintDrawable::set_padding_int_int_int_int(
  self : PaintDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_shape_drawable().set_padding_int_int_int_int(left, top, right, bottom)
}

///|
/// Sets padding for this shape, defined by a Rect object.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] PaintDrawable::set_padding(
  self : PaintDrawable,
  padding : T,
) -> Unit {
  self.as_shape_drawable().set_padding(padding)
}

///|
/// Sets the intrinsic (default) width for this shape.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setIntrinsicWidth(int)>
pub fn PaintDrawable::set_intrinsic_width(
  self : PaintDrawable,
  width : Int32,
) -> Unit {
  self.as_shape_drawable().set_intrinsic_width(width)
}

///|
/// Sets the intrinsic (default) height for this shape.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setIntrinsicHeight(int)>
pub fn PaintDrawable::set_intrinsic_height(
  self : PaintDrawable,
  height : Int32,
) -> Unit {
  self.as_shape_drawable().set_intrinsic_height(height)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getIntrinsicWidth()>
pub fn PaintDrawable::intrinsic_width(self : PaintDrawable) -> Int32 {
  self.as_shape_drawable().intrinsic_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getIntrinsicHeight()>
pub fn PaintDrawable::intrinsic_height(self : PaintDrawable) -> Int32 {
  self.as_shape_drawable().intrinsic_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] PaintDrawable::get_padding(
  self : PaintDrawable,
  padding : T,
) -> Bool {
  self.as_shape_drawable().get_padding(padding)
}

///|
/// Called from the drawable's draw() method after the canvas has been set to draw the shape at (0,0).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#onDraw(android.graphics.drawable.shapes.Shape,%20android.graphics.Canvas,%20android.graphics.Paint)>
pub fn[
  T0 : @AndroidGraphicsDrawableShapes.IsShape,
  T1 : @AndroidGraphics.IsCanvas,
  T2 : @AndroidGraphics.IsPaint,
] PaintDrawable::on_draw(
  self : PaintDrawable,
  shape : T0,
  canvas : T1,
  paint : T2,
) -> Unit {
  self.as_shape_drawable().on_draw(shape, canvas, paint)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] PaintDrawable::draw(
  self : PaintDrawable,
  canvas : T,
) -> Unit {
  self.as_shape_drawable().draw(canvas)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getChangingConfigurations()>
pub fn PaintDrawable::changing_configurations(self : PaintDrawable) -> Int32 {
  self.as_shape_drawable().changing_configurations()
}

///|
/// Set the alpha level for this drawable [0..255].
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setAlpha(int)>
pub fn PaintDrawable::set_alpha(self : PaintDrawable, alpha : Int32) -> Unit {
  self.as_shape_drawable().set_alpha(alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getAlpha()>
pub fn PaintDrawable::alpha(self : PaintDrawable) -> Int32 {
  self.as_shape_drawable().alpha()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] PaintDrawable::set_tint_list(
  self : PaintDrawable,
  tint : T,
) -> Unit {
  self.as_shape_drawable().set_tint_list(tint)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] PaintDrawable::set_tint_blend_mode(
  self : PaintDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_shape_drawable().set_tint_blend_mode(blend_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] PaintDrawable::set_color_filter(
  self : PaintDrawable,
  color_filter : T,
) -> Unit {
  self.as_shape_drawable().set_color_filter(color_filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getOpacity()>
pub fn PaintDrawable::opacity(self : PaintDrawable) -> Int32 {
  self.as_shape_drawable().opacity()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#setDither(boolean)>
pub fn PaintDrawable::set_dither(self : PaintDrawable, dither : Bool) -> Unit {
  self.as_shape_drawable().set_dither(dither)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] PaintDrawable::on_bounds_change(
  self : PaintDrawable,
  bounds : T,
) -> Unit {
  self.as_shape_drawable().on_bounds_change(bounds)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#onStateChange(int[])>
pub fn PaintDrawable::on_state_change(
  self : PaintDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_shape_drawable().on_state_change(state_set)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#isStateful()>
pub fn PaintDrawable::is_stateful(self : PaintDrawable) -> Bool {
  self.as_shape_drawable().is_stateful()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#hasFocusStateSpecified()>
pub fn PaintDrawable::has_focus_state_specified(
  self : PaintDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_shape_drawable().has_focus_state_specified()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] PaintDrawable::inflate_theme(
  self : PaintDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3,
) -> Unit raise @JniRuntime.JniError {
  self.as_shape_drawable().inflate_theme(r, parser, attrs, theme)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] PaintDrawable::apply_theme(
  self : PaintDrawable,
  t : T,
) -> Unit {
  self.as_shape_drawable().apply_theme(t)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] PaintDrawable::get_outline(
  self : PaintDrawable,
  outline : T,
) -> Unit {
  self.as_shape_drawable().get_outline(outline)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#getConstantState()>
pub fn PaintDrawable::constant_state(
  self : PaintDrawable,
) -> Drawable_ConstantState? {
  self.as_shape_drawable().constant_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ShapeDrawable#mutate()>
pub fn PaintDrawable::mutate(self : PaintDrawable) -> Drawable? {
  self.as_shape_drawable().mutate()
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn PaintDrawable::set_bounds_int_int_int_int(
  self : PaintDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] PaintDrawable::set_bounds(
  self : PaintDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] PaintDrawable::copy_bounds_rect(
  self : PaintDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn PaintDrawable::copy_bounds(
  self : PaintDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn PaintDrawable::bounds(self : PaintDrawable) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn PaintDrawable::dirty_bounds(
  self : PaintDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn PaintDrawable::set_changing_configurations(
  self : PaintDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn PaintDrawable::set_filter_bitmap(
  self : PaintDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn PaintDrawable::is_filter_bitmap(self : PaintDrawable) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] PaintDrawable::set_callback(
  self : PaintDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn PaintDrawable::callback(self : PaintDrawable) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn PaintDrawable::invalidate_self(self : PaintDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] PaintDrawable::schedule_self(
  self : PaintDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] PaintDrawable::unschedule_self(
  self : PaintDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn PaintDrawable::layout_direction(self : PaintDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn PaintDrawable::set_layout_direction(
  self : PaintDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Called when the drawable's resolved layout direction changes.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLayoutDirectionChanged(int)>
pub fn PaintDrawable::on_layout_direction_changed(
  self : PaintDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().on_layout_direction_changed(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] PaintDrawable::set_color_filter_int_mode(
  self : PaintDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn PaintDrawable::set_tint(
  self : PaintDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] PaintDrawable::set_tint_mode(
  self : PaintDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Returns the current color filter, or `null` if none set.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getColorFilter()>
pub fn PaintDrawable::color_filter(
  self : PaintDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable().color_filter()
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn PaintDrawable::clear_color_filter(self : PaintDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Specifies the hotspot's location within the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspot(float,%20float)>
pub fn PaintDrawable::set_hotspot(
  self : PaintDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable().set_hotspot(x, y)
}

///|
/// Sets the bounds to which the hotspot is constrained, if they should be different from the drawable bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn PaintDrawable::set_hotspot_bounds(
  self : PaintDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] PaintDrawable::get_hotspot_bounds(
  self : PaintDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable().get_hotspot_bounds(out_rect)
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn PaintDrawable::is_projected(
  self : PaintDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn PaintDrawable::set_state(
  self : PaintDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn PaintDrawable::state(self : PaintDrawable) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// If this Drawable does transition animations between states, ask that it immediately jump to the current state and skip any active animations.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#jumpToCurrentState()>
pub fn PaintDrawable::jump_to_current_state(self : PaintDrawable) -> Unit {
  self.as_drawable().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn PaintDrawable::current(self : PaintDrawable) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn PaintDrawable::set_level(self : PaintDrawable, level : Int32) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn PaintDrawable::level(self : PaintDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Set whether this Drawable is visible.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setVisible(boolean,%20boolean)>
pub fn PaintDrawable::set_visible(
  self : PaintDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn PaintDrawable::is_visible(self : PaintDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Set whether this Drawable is automatically mirrored when its layout direction is RTL (right-to left).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setAutoMirrored(boolean)>
pub fn PaintDrawable::set_auto_mirrored(
  self : PaintDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_drawable().set_auto_mirrored(mirrored)
}

///|
/// Tells if this Drawable will be automatically mirrored when its layout direction is RTL right-to-left.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isAutoMirrored()>
pub fn PaintDrawable::is_auto_mirrored(self : PaintDrawable) -> Bool {
  self.as_drawable().is_auto_mirrored()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#canApplyTheme()>
pub fn PaintDrawable::can_apply_theme(self : PaintDrawable) -> Bool {
  self.as_drawable().can_apply_theme()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn PaintDrawable::transparent_region(
  self : PaintDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Override this in your subclass to change appearance if you vary based on level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLevelChange(int)>
pub fn PaintDrawable::on_level_change(
  self : PaintDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().on_level_change(level)
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn PaintDrawable::minimum_width(self : PaintDrawable) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn PaintDrawable::minimum_height(self : PaintDrawable) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Return in insets the layout insets suggested by this Drawable for use with alignment operations during layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOpticalInsets()>
pub fn PaintDrawable::optical_insets(
  self : PaintDrawable,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  self.as_drawable().optical_insets()
}

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] PaintDrawable::inflate(
  self : PaintDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
