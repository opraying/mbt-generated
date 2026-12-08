///|
/// A Drawable that changes the size of another Drawable based on its current level value.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ScaleDrawable>
/// java: android.graphics.drawable.ScaleDrawable
pub struct ScaleDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScaleDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScaleDrawable with fn from_jobject(obj) {
  ScaleDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScaleDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/ScaleDrawable")
}

///|
pub impl Eq for ScaleDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScaleDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScaleDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScaleDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScaleDrawable with Eq::{equal, not_equal}

///|
pub extend ScaleDrawable with Hash::{hash_combine, hash}

///|
pub extend ScaleDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for ScaleDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScaleDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScaleDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsScaleDrawable {
  fn as_scale_drawable(Self) -> ScaleDrawable
}

///|
pub impl IsScaleDrawable for ScaleDrawable with fn as_scale_drawable(self) {
  self
}

///|
pub extend ScaleDrawable with IsScaleDrawable::{as_scale_drawable}

///|
pub impl IsDrawable for ScaleDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend ScaleDrawable with IsDrawable::{as_drawable}

///|
pub impl IsDrawable_Callback for ScaleDrawable with fn as_drawable_callback(
  self,
) {
  Drawable_Callback::from_jobject(self.0)
}

///|
pub extend ScaleDrawable with IsDrawable_Callback::{as_drawable_callback}

///|
pub impl IsDrawableWrapper for ScaleDrawable with fn as_drawable_wrapper(self) {
  DrawableWrapper::from_jobject(self.0)
}

///|
pub extend ScaleDrawable with IsDrawableWrapper::{as_drawable_wrapper}

///|
pub impl @JavaLang.IsObject for ScaleDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScaleDrawable with @JavaLang.IsObject::{as_object}

///|
let m_scale_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ScaleDrawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ScaleDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] ScaleDrawable::apply_theme(
  self : ScaleDrawable,
  t : T,
) -> Unit {
  m_scale_drawable__apply_theme.invoke_void_obj(
    self.0,
    t.as_resources_theme().as_jobject(),
  )
}

///|
let m_scale_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ScaleDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ScaleDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] ScaleDrawable::draw(
  self : ScaleDrawable,
  canvas : T,
) -> Unit {
  m_scale_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_scale_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ScaleDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ScaleDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] ScaleDrawable::inflate_theme(
  self : ScaleDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_scale_drawable__inflate_theme.borrow_args(4)
  let held0 = r.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = match theme {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources_theme().as_jobject()
  }
  args.set_obj(3, held3)
  m_scale_drawable__inflate_theme.invoke_void(self.0, args)
  m_scale_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_scale_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ScaleDrawable", b"<init>", b"(Landroid/graphics/drawable/Drawable;IFF)V",
  false,
)

///|
/// Creates a new scale drawable with the specified gravity and scale properties.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ScaleDrawable#ScaleDrawable(android.graphics.drawable.Drawable,%20int,%20float,%20float)>
pub fn[T : IsDrawable] ScaleDrawable::new(
  drawable : T,
  gravity : Int32,
  scale_width : Float,
  scale_height : Float,
) -> ScaleDrawable {
  let args = m_scale_drawable__new.borrow_args(4)
  let held0 = drawable.as_drawable().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, gravity)
  args.set_f32(2, scale_width)
  args.set_f32(3, scale_height)
  let made = m_scale_drawable__new.invoke_new(args)
  m_scale_drawable__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ScaleDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScaleDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scale_drawable__on_bounds_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ScaleDrawable", b"onBoundsChange", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ScaleDrawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ScaleDrawable::on_bounds_change(
  self : ScaleDrawable,
  bounds : T,
) -> Unit {
  m_scale_drawable__on_bounds_change.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
let m_scale_drawable__on_level_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ScaleDrawable", b"onLevelChange", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ScaleDrawable#onLevelChange(int)>
pub fn ScaleDrawable::on_level_change(
  self : ScaleDrawable,
  level : Int32,
) -> Bool {
  let value = m_scale_drawable__on_level_change.invoke_bool_i32(self.0, level)
  value
}

///|
let m_scale_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ScaleDrawable", b"getOpacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ScaleDrawable#getOpacity()>
pub fn ScaleDrawable::opacity(self : ScaleDrawable) -> Int32 {
  let value = m_scale_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ScaleDrawable::cast(
  obj : T,
) -> ScaleDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets the wrapped drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] ScaleDrawable::set_drawable(
  self : ScaleDrawable,
  dr : T?,
) -> Unit {
  self.as_drawable_wrapper().set_drawable(dr)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getDrawable()>
pub fn ScaleDrawable::drawable(self : ScaleDrawable) -> Drawable? {
  self.as_drawable_wrapper().drawable()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#canApplyTheme()>
pub fn ScaleDrawable::can_apply_theme(self : ScaleDrawable) -> Bool {
  self.as_drawable_wrapper().can_apply_theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] ScaleDrawable::invalidate_drawable(
  self : ScaleDrawable,
  who : T,
) -> Unit {
  self.as_drawable_wrapper().invalidate_drawable(who)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] ScaleDrawable::schedule_drawable(
  self : ScaleDrawable,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_drawable_wrapper().schedule_drawable(who, what, when)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] ScaleDrawable::unschedule_drawable(
  self : ScaleDrawable,
  who : T0,
  what : T1,
) -> Unit {
  self.as_drawable_wrapper().unschedule_drawable(who, what)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getChangingConfigurations()>
pub fn ScaleDrawable::changing_configurations(self : ScaleDrawable) -> Int32 {
  self.as_drawable_wrapper().changing_configurations()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ScaleDrawable::get_padding(
  self : ScaleDrawable,
  padding : T,
) -> Bool {
  self.as_drawable_wrapper().get_padding(padding)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getOpticalInsets()>
pub fn ScaleDrawable::optical_insets(
  self : ScaleDrawable,
) -> @AndroidGraphics.Insets? raise @JniRuntime.JniError {
  self.as_drawable_wrapper().optical_insets()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setHotspot(float,%20float)>
pub fn ScaleDrawable::set_hotspot(
  self : ScaleDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable_wrapper().set_hotspot(x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn ScaleDrawable::set_hotspot_bounds(
  self : ScaleDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_drawable_wrapper().set_hotspot_bounds(left, top, right, bottom)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ScaleDrawable::get_hotspot_bounds(
  self : ScaleDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable_wrapper().get_hotspot_bounds(out_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setVisible(boolean,%20boolean)>
pub fn ScaleDrawable::set_visible(
  self : ScaleDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable_wrapper().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setAlpha(int)>
pub fn ScaleDrawable::set_alpha(self : ScaleDrawable, alpha : Int32) -> Unit {
  self.as_drawable_wrapper().set_alpha(alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getAlpha()>
pub fn ScaleDrawable::alpha(self : ScaleDrawable) -> Int32 {
  self.as_drawable_wrapper().alpha()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] ScaleDrawable::set_color_filter_color_filter(
  self : ScaleDrawable,
  color_filter : T?,
) -> Unit {
  self.as_drawable_wrapper().set_color_filter_color_filter(color_filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getColorFilter()>
pub fn ScaleDrawable::color_filter(
  self : ScaleDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable_wrapper().color_filter()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] ScaleDrawable::set_tint_list(
  self : ScaleDrawable,
  tint : T?,
) -> Unit {
  self.as_drawable_wrapper().set_tint_list(tint)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] ScaleDrawable::set_tint_blend_mode(
  self : ScaleDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable_wrapper().set_tint_blend_mode(blend_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#onLayoutDirectionChanged(int)>
pub fn ScaleDrawable::on_layout_direction_changed(
  self : ScaleDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable_wrapper().on_layout_direction_changed(layout_direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#isStateful()>
pub fn ScaleDrawable::is_stateful(self : ScaleDrawable) -> Bool {
  self.as_drawable_wrapper().is_stateful()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#hasFocusStateSpecified()>
pub fn ScaleDrawable::has_focus_state_specified(
  self : ScaleDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable_wrapper().has_focus_state_specified()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#onStateChange(int[])>
pub fn ScaleDrawable::on_state_change(
  self : ScaleDrawable,
  state : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable_wrapper().on_state_change(state)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#jumpToCurrentState()>
pub fn ScaleDrawable::jump_to_current_state(self : ScaleDrawable) -> Unit {
  self.as_drawable_wrapper().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getIntrinsicWidth()>
pub fn ScaleDrawable::intrinsic_width(self : ScaleDrawable) -> Int32 {
  self.as_drawable_wrapper().intrinsic_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getIntrinsicHeight()>
pub fn ScaleDrawable::intrinsic_height(self : ScaleDrawable) -> Int32 {
  self.as_drawable_wrapper().intrinsic_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] ScaleDrawable::get_outline(
  self : ScaleDrawable,
  outline : T,
) -> Unit {
  self.as_drawable_wrapper().get_outline(outline)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getConstantState()>
pub fn ScaleDrawable::constant_state(
  self : ScaleDrawable,
) -> Drawable_ConstantState? {
  self.as_drawable_wrapper().constant_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#mutate()>
pub fn ScaleDrawable::mutate(self : ScaleDrawable) -> Drawable {
  self.as_drawable_wrapper().mutate()
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn ScaleDrawable::set_bounds_int_int_int_int(
  self : ScaleDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] ScaleDrawable::set_bounds(
  self : ScaleDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ScaleDrawable::copy_bounds_rect(
  self : ScaleDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn ScaleDrawable::copy_bounds(
  self : ScaleDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn ScaleDrawable::bounds(self : ScaleDrawable) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn ScaleDrawable::dirty_bounds(
  self : ScaleDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn ScaleDrawable::set_changing_configurations(
  self : ScaleDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable dither its colors when drawn to a device with fewer than 8-bits per color component.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setDither(boolean)>
pub fn ScaleDrawable::set_dither(self : ScaleDrawable, dither : Bool) -> Unit {
  self.as_drawable().set_dither(dither)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn ScaleDrawable::set_filter_bitmap(
  self : ScaleDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn ScaleDrawable::is_filter_bitmap(self : ScaleDrawable) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] ScaleDrawable::set_callback(
  self : ScaleDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn ScaleDrawable::callback(self : ScaleDrawable) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn ScaleDrawable::invalidate_self(self : ScaleDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] ScaleDrawable::schedule_self(
  self : ScaleDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ScaleDrawable::unschedule_self(
  self : ScaleDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn ScaleDrawable::layout_direction(self : ScaleDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn ScaleDrawable::set_layout_direction(
  self : ScaleDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] ScaleDrawable::set_color_filter_int_mode(
  self : ScaleDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn ScaleDrawable::set_tint(
  self : ScaleDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] ScaleDrawable::set_tint_mode(
  self : ScaleDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn ScaleDrawable::clear_color_filter(self : ScaleDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn ScaleDrawable::is_projected(
  self : ScaleDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn ScaleDrawable::set_state(
  self : ScaleDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn ScaleDrawable::state(self : ScaleDrawable) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn ScaleDrawable::current(self : ScaleDrawable) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn ScaleDrawable::set_level(self : ScaleDrawable, level : Int32) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn ScaleDrawable::level(self : ScaleDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn ScaleDrawable::is_visible(self : ScaleDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Set whether this Drawable is automatically mirrored when its layout direction is RTL (right-to left).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setAutoMirrored(boolean)>
pub fn ScaleDrawable::set_auto_mirrored(
  self : ScaleDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_drawable().set_auto_mirrored(mirrored)
}

///|
/// Tells if this Drawable will be automatically mirrored when its layout direction is RTL right-to-left.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isAutoMirrored()>
pub fn ScaleDrawable::is_auto_mirrored(self : ScaleDrawable) -> Bool {
  self.as_drawable().is_auto_mirrored()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn ScaleDrawable::transparent_region(
  self : ScaleDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn ScaleDrawable::minimum_width(self : ScaleDrawable) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn ScaleDrawable::minimum_height(self : ScaleDrawable) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] ScaleDrawable::inflate(
  self : ScaleDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
