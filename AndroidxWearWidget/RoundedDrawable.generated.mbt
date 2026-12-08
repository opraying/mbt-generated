///|
/// Maintains and draws a drawable inside rounded rectangular bounds.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/RoundedDrawable>
/// java: androidx.wear.widget.RoundedDrawable
pub struct RoundedDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RoundedDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RoundedDrawable with fn from_jobject(obj) {
  RoundedDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for RoundedDrawable with fn static_class_name() {
  Some(b"androidx/wear/widget/RoundedDrawable")
}

///|
pub impl Eq for RoundedDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RoundedDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RoundedDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RoundedDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RoundedDrawable with Eq::{equal, not_equal}

///|
pub extend RoundedDrawable with Hash::{hash_combine, hash}

///|
pub extend RoundedDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for RoundedDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RoundedDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RoundedDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsRoundedDrawable {
  fn as_rounded_drawable(Self) -> RoundedDrawable
}

///|
pub impl IsRoundedDrawable for RoundedDrawable with fn as_rounded_drawable(self) {
  self
}

///|
pub extend RoundedDrawable with IsRoundedDrawable::{as_rounded_drawable}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable for RoundedDrawable with fn as_drawable(
  self,
) {
  @AndroidGraphicsDrawable.Drawable::from_jobject(self.0)
}

///|
pub extend RoundedDrawable with @AndroidGraphicsDrawable.IsDrawable::{
  as_drawable,
}

///|
pub impl @JavaLang.IsObject for RoundedDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RoundedDrawable with @JavaLang.IsObject::{as_object}

///|
let m_rounded_drawable__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/RoundedDrawable", b"getAlpha", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/RoundedDrawable#getAlpha()>
pub fn RoundedDrawable::alpha(self : RoundedDrawable) -> Int32 {
  let value = m_rounded_drawable__alpha.invoke_i32_0(self.0)
  value
}

///|
let m_rounded_drawable__background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/RoundedDrawable", b"getBackgroundColor", b"()I", false,
)

///|
/// Returns the background color.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/RoundedDrawable#getBackgroundColor()>
pub fn RoundedDrawable::background_color(self : RoundedDrawable) -> Int32 {
  let value = m_rounded_drawable__background_color.invoke_i32_0(self.0)
  value
}

///|
let m_rounded_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/RoundedDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/RoundedDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] RoundedDrawable::draw(
  self : RoundedDrawable,
  canvas : T,
) -> Unit {
  m_rounded_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_rounded_drawable__drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/RoundedDrawable", b"getDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the drawable that will be rendered.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/RoundedDrawable#getDrawable()>
pub fn RoundedDrawable::drawable(
  self : RoundedDrawable,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_rounded_drawable__drawable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_rounded_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/RoundedDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/RoundedDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] RoundedDrawable::inflate_theme(
  self : RoundedDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_rounded_drawable__inflate_theme.borrow_args(4)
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
  m_rounded_drawable__inflate_theme.invoke_void(self.0, args)
  m_rounded_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_rounded_drawable__is_clip_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/RoundedDrawable", b"isClipEnabled", b"()Z", false,
)

///|
/// Returns whether the drawable inside is clipped or resized to fit the rounded bounds.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/RoundedDrawable#isClipEnabled()>
pub fn RoundedDrawable::is_clip_enabled(self : RoundedDrawable) -> Bool {
  let value = m_rounded_drawable__is_clip_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_rounded_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/RoundedDrawable", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/RoundedDrawable#RoundedDrawable()>
pub fn RoundedDrawable::new() -> RoundedDrawable {
  let made = m_rounded_drawable__new.invoke_new_0()
  match made {
    Some(obj) => RoundedDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RoundedDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rounded_drawable__on_bounds_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/RoundedDrawable", b"onBoundsChange", b"(Landroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/RoundedDrawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RoundedDrawable::on_bounds_change(
  self : RoundedDrawable,
  bounds : T,
) -> Unit {
  m_rounded_drawable__on_bounds_change.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
let m_rounded_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/RoundedDrawable", b"getOpacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/RoundedDrawable#getOpacity()>
pub fn RoundedDrawable::opacity(self : RoundedDrawable) -> Int32 {
  let value = m_rounded_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
let m_rounded_drawable__radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/RoundedDrawable", b"getRadius", b"()I", false,
)

///|
/// Returns the border radius applied when rendering the drawable in pixels.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/RoundedDrawable#getRadius()>
pub fn RoundedDrawable::radius(self : RoundedDrawable) -> Int32 {
  let value = m_rounded_drawable__radius.invoke_i32_0(self.0)
  value
}

///|
let m_rounded_drawable__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/RoundedDrawable", b"setAlpha", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/RoundedDrawable#setAlpha(int)>
pub fn RoundedDrawable::set_alpha(
  self : RoundedDrawable,
  alpha : Int32,
) -> Unit {
  m_rounded_drawable__set_alpha.invoke_void_i32(self.0, alpha)
}

///|
let m_rounded_drawable__set_background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/RoundedDrawable", b"setBackgroundColor", b"(I)V", false,
)

///|
/// Sets the background color of the rounded drawable.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/RoundedDrawable#setBackgroundColor(int)>
pub fn RoundedDrawable::set_background_color(
  self : RoundedDrawable,
  color : Int32,
) -> Unit {
  m_rounded_drawable__set_background_color.invoke_void_i32(self.0, color)
}

///|
let m_rounded_drawable__set_clip_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/RoundedDrawable", b"setClipEnabled", b"(Z)V", false,
)

///|
/// Sets whether the drawable inside should be clipped or resized to fit the rounded bounds.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/RoundedDrawable#setClipEnabled(boolean)>
pub fn RoundedDrawable::set_clip_enabled(
  self : RoundedDrawable,
  clip_enabled : Bool,
) -> Unit {
  m_rounded_drawable__set_clip_enabled.invoke_void_bool(self.0, clip_enabled)
}

///|
let m_rounded_drawable__set_color_filter_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/RoundedDrawable", b"setColorFilter", b"(Landroid/graphics/ColorFilter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/RoundedDrawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] RoundedDrawable::set_color_filter_color_filter(
  self : RoundedDrawable,
  cf : T?,
) -> Unit {
  let held0 = match cf {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_filter().as_jobject()
  }
  m_rounded_drawable__set_color_filter_color_filter.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_rounded_drawable__set_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/RoundedDrawable", b"setDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the drawable to be rendered.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/RoundedDrawable#setDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] RoundedDrawable::set_drawable(
  self : RoundedDrawable,
  drawable : T?,
) -> Unit {
  let held0 = match drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_rounded_drawable__set_drawable.invoke_void_obj(self.0, held0)
}

///|
let m_rounded_drawable__set_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/RoundedDrawable", b"setRadius", b"(I)V", false,
)

///|
/// Sets the border radius to be applied when rendering the drawable in pixels.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/RoundedDrawable#setRadius(int)>
pub fn RoundedDrawable::set_radius(
  self : RoundedDrawable,
  radius : Int32,
) -> Unit {
  m_rounded_drawable__set_radius.invoke_void_i32(self.0, radius)
}

///|
pub fn[T : @JniRuntime.JavaObject] RoundedDrawable::cast(
  obj : T,
) -> RoundedDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn RoundedDrawable::set_bounds_int_int_int_int(
  self : RoundedDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] RoundedDrawable::set_bounds(
  self : RoundedDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RoundedDrawable::copy_bounds_rect(
  self : RoundedDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn RoundedDrawable::copy_bounds(
  self : RoundedDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn RoundedDrawable::bounds(self : RoundedDrawable) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn RoundedDrawable::dirty_bounds(
  self : RoundedDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn RoundedDrawable::set_changing_configurations(
  self : RoundedDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Return a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getChangingConfigurations()>
pub fn RoundedDrawable::changing_configurations(
  self : RoundedDrawable,
) -> Int32 {
  self.as_drawable().changing_configurations()
}

///|
/// Set to true to have the drawable dither its colors when drawn to a device with fewer than 8-bits per color component.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setDither(boolean)>
pub fn RoundedDrawable::set_dither(
  self : RoundedDrawable,
  dither : Bool,
) -> Unit {
  self.as_drawable().set_dither(dither)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn RoundedDrawable::set_filter_bitmap(
  self : RoundedDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn RoundedDrawable::is_filter_bitmap(self : RoundedDrawable) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable_Callback] RoundedDrawable::set_callback(
  self : RoundedDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn RoundedDrawable::callback(
  self : RoundedDrawable,
) -> @AndroidGraphicsDrawable.Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn RoundedDrawable::invalidate_self(self : RoundedDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] RoundedDrawable::schedule_self(
  self : RoundedDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] RoundedDrawable::unschedule_self(
  self : RoundedDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn RoundedDrawable::layout_direction(self : RoundedDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn RoundedDrawable::set_layout_direction(
  self : RoundedDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Called when the drawable's resolved layout direction changes.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLayoutDirectionChanged(int)>
pub fn RoundedDrawable::on_layout_direction_changed(
  self : RoundedDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().on_layout_direction_changed(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] RoundedDrawable::set_color_filter_int_mode(
  self : RoundedDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn RoundedDrawable::set_tint(
  self : RoundedDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies tint color for this drawable as a color state list.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] RoundedDrawable::set_tint_list(
  self : RoundedDrawable,
  tint : T?,
) -> Unit {
  self.as_drawable().set_tint_list(tint)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] RoundedDrawable::set_tint_mode(
  self : RoundedDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] RoundedDrawable::set_tint_blend_mode(
  self : RoundedDrawable,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().set_tint_blend_mode(blend_mode)
}

///|
/// Returns the current color filter, or `null` if none set.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getColorFilter()>
pub fn RoundedDrawable::color_filter(
  self : RoundedDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable().color_filter()
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn RoundedDrawable::clear_color_filter(self : RoundedDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Specifies the hotspot's location within the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspot(float,%20float)>
pub fn RoundedDrawable::set_hotspot(
  self : RoundedDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable().set_hotspot(x, y)
}

///|
/// Sets the bounds to which the hotspot is constrained, if they should be different from the drawable bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn RoundedDrawable::set_hotspot_bounds(
  self : RoundedDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] RoundedDrawable::get_hotspot_bounds(
  self : RoundedDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable().get_hotspot_bounds(out_rect)
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn RoundedDrawable::is_projected(
  self : RoundedDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Indicates whether this drawable will change its appearance based on state.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isStateful()>
pub fn RoundedDrawable::is_stateful(self : RoundedDrawable) -> Bool {
  self.as_drawable().is_stateful()
}

///|
/// Indicates whether this drawable has at least one state spec explicitly specifying `android.R.attr#state_focused`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#hasFocusStateSpecified()>
pub fn RoundedDrawable::has_focus_state_specified(
  self : RoundedDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().has_focus_state_specified()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn RoundedDrawable::set_state(
  self : RoundedDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn RoundedDrawable::state(self : RoundedDrawable) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// If this Drawable does transition animations between states, ask that it immediately jump to the current state and skip any active animations.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#jumpToCurrentState()>
pub fn RoundedDrawable::jump_to_current_state(self : RoundedDrawable) -> Unit {
  self.as_drawable().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn RoundedDrawable::current(
  self : RoundedDrawable,
) -> @AndroidGraphicsDrawable.Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn RoundedDrawable::set_level(
  self : RoundedDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn RoundedDrawable::level(self : RoundedDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Set whether this Drawable is visible.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setVisible(boolean,%20boolean)>
pub fn RoundedDrawable::set_visible(
  self : RoundedDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn RoundedDrawable::is_visible(self : RoundedDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Set whether this Drawable is automatically mirrored when its layout direction is RTL (right-to left).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setAutoMirrored(boolean)>
pub fn RoundedDrawable::set_auto_mirrored(
  self : RoundedDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_drawable().set_auto_mirrored(mirrored)
}

///|
/// Tells if this Drawable will be automatically mirrored when its layout direction is RTL right-to-left.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isAutoMirrored()>
pub fn RoundedDrawable::is_auto_mirrored(self : RoundedDrawable) -> Bool {
  self.as_drawable().is_auto_mirrored()
}

///|
/// Applies the specified theme to this Drawable and its children.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] RoundedDrawable::apply_theme(
  self : RoundedDrawable,
  t : T,
) -> Unit {
  self.as_drawable().apply_theme(t)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#canApplyTheme()>
pub fn RoundedDrawable::can_apply_theme(self : RoundedDrawable) -> Bool {
  self.as_drawable().can_apply_theme()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn RoundedDrawable::transparent_region(
  self : RoundedDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Override this in your subclass to change appearance if you recognize the specified state.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onStateChange(int[])>
pub fn RoundedDrawable::on_state_change(
  self : RoundedDrawable,
  state : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().on_state_change(state)
}

///|
/// Override this in your subclass to change appearance if you vary based on level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLevelChange(int)>
pub fn RoundedDrawable::on_level_change(
  self : RoundedDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().on_level_change(level)
}

///|
/// Returns the drawable's intrinsic width.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getIntrinsicWidth()>
pub fn RoundedDrawable::intrinsic_width(self : RoundedDrawable) -> Int32 {
  self.as_drawable().intrinsic_width()
}

///|
/// Returns the drawable's intrinsic height.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getIntrinsicHeight()>
pub fn RoundedDrawable::intrinsic_height(self : RoundedDrawable) -> Int32 {
  self.as_drawable().intrinsic_height()
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn RoundedDrawable::minimum_width(self : RoundedDrawable) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn RoundedDrawable::minimum_height(self : RoundedDrawable) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Return in padding the insets suggested by this Drawable for placing content inside the drawable's bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RoundedDrawable::get_padding(
  self : RoundedDrawable,
  padding : T,
) -> Bool {
  self.as_drawable().get_padding(padding)
}

///|
/// Return in insets the layout insets suggested by this Drawable for use with alignment operations during layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOpticalInsets()>
pub fn RoundedDrawable::optical_insets(
  self : RoundedDrawable,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  self.as_drawable().optical_insets()
}

///|
/// Called to get the drawable to populate the Outline that defines its drawing area.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] RoundedDrawable::get_outline(
  self : RoundedDrawable,
  outline : T,
) -> Unit {
  self.as_drawable().get_outline(outline)
}

///|
/// Make this drawable mutable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#mutate()>
pub fn RoundedDrawable::mutate(
  self : RoundedDrawable,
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
] RoundedDrawable::inflate(
  self : RoundedDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}

///|
/// Return a `ConstantState` instance that holds the shared state of this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getConstantState()>
pub fn RoundedDrawable::constant_state(
  self : RoundedDrawable,
) -> @AndroidGraphicsDrawable.Drawable_ConstantState? {
  self.as_drawable().constant_state()
}
