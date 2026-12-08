///|
/// A specialized Drawable that fills the Canvas with a specified color.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable>
/// java: android.graphics.drawable.ColorDrawable
pub struct ColorDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorDrawable with fn from_jobject(obj) {
  ColorDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/ColorDrawable")
}

///|
pub impl Eq for ColorDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorDrawable with Eq::{equal, not_equal}

///|
pub extend ColorDrawable with Hash::{hash_combine, hash}

///|
pub extend ColorDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorDrawable {
  fn as_color_drawable(Self) -> ColorDrawable
}

///|
pub impl IsColorDrawable for ColorDrawable with fn as_color_drawable(self) {
  self
}

///|
pub extend ColorDrawable with IsColorDrawable::{as_color_drawable}

///|
pub impl IsDrawable for ColorDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend ColorDrawable with IsDrawable::{as_drawable}

///|
pub impl @JavaLang.IsObject for ColorDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorDrawable with @JavaLang.IsObject::{as_object}

///|
let m_color_drawable__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"getAlpha", b"()I", false,
)

///|
/// Returns the alpha value of this drawable's color.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#getAlpha()>
pub fn ColorDrawable::alpha(self : ColorDrawable) -> Int32 {
  let value = m_color_drawable__alpha.invoke_i32_0(self.0)
  value
}

///|
let m_color_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] ColorDrawable::apply_theme(
  self : ColorDrawable,
  t : T,
) -> Unit {
  m_color_drawable__apply_theme.invoke_void_obj(
    self.0,
    t.as_resources_theme().as_jobject(),
  )
}

///|
let m_color_drawable__can_apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"canApplyTheme", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#canApplyTheme()>
pub fn ColorDrawable::can_apply_theme(self : ColorDrawable) -> Bool {
  let value = m_color_drawable__can_apply_theme.invoke_bool_0(self.0)
  value
}

///|
let m_color_drawable__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"getChangingConfigurations", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#getChangingConfigurations()>
pub fn ColorDrawable::changing_configurations(self : ColorDrawable) -> Int32 {
  let value = m_color_drawable__changing_configurations.invoke_i32_0(self.0)
  value
}

///|
let m_color_drawable__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"getColor", b"()I", false,
)

///|
/// Gets the drawable's color value.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#getColor()>
pub fn ColorDrawable::color(self : ColorDrawable) -> Int32 {
  let value = m_color_drawable__color.invoke_i32_0(self.0)
  value
}

///|
let m_color_drawable__color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"getColorFilter", b"()Landroid/graphics/ColorFilter;",
  false,
)

///|
/// Returns the color filter applied to this color configured by `#setColorFilter(ColorFilter)`
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#getColorFilter()>
pub fn ColorDrawable::color_filter(
  self : ColorDrawable,
) -> @AndroidGraphics.ColorFilter? {
  let value = m_color_drawable__color_filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.ColorFilter::from_jobject(obj))
  }
}

///|
let m_color_drawable__constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"getConstantState", b"()Landroid/graphics/drawable/Drawable$ConstantState;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#getConstantState()>
pub fn ColorDrawable::constant_state(
  self : ColorDrawable,
) -> Drawable_ConstantState? {
  let value = m_color_drawable__constant_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable_ConstantState::from_jobject(obj))
  }
}

///|
let m_color_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] ColorDrawable::draw(
  self : ColorDrawable,
  canvas : T,
) -> Unit {
  m_color_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_color_drawable__get_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"getOutline", b"(Landroid/graphics/Outline;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] ColorDrawable::get_outline(
  self : ColorDrawable,
  outline : T,
) -> Unit {
  m_color_drawable__get_outline.invoke_void_obj(
    self.0,
    outline.as_outline().as_jobject(),
  )
}

///|
let m_color_drawable__has_focus_state_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"hasFocusStateSpecified", b"()Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#hasFocusStateSpecified()>
pub fn ColorDrawable::has_focus_state_specified(
  self : ColorDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_color_drawable__has_focus_state_specified.invoke_bool_0(self.0)
  value
}

///|
pub fn ColorDrawable::has_focus_state_specified_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_color_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] ColorDrawable::inflate_theme(
  self : ColorDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3,
) -> Unit raise @JniRuntime.JniError {
  let args = m_color_drawable__inflate_theme.borrow_args(4)
  let held0 = r.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = theme.as_resources_theme().as_jobject()
  args.set_obj(3, held3)
  m_color_drawable__inflate_theme.invoke_void(self.0, args)
  m_color_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_color_drawable__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"isStateful", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#isStateful()>
pub fn ColorDrawable::is_stateful(self : ColorDrawable) -> Bool {
  let value = m_color_drawable__is_stateful.invoke_bool_0(self.0)
  value
}

///|
let m_color_drawable__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// A mutable BitmapDrawable still shares its Bitmap with any other Drawable that comes from the same resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#mutate()>
pub fn ColorDrawable::mutate(self : ColorDrawable) -> Drawable? {
  let value = m_color_drawable__mutate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_color_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"<init>", b"()V", false,
)

///|
/// Creates a new black ColorDrawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#ColorDrawable()>
pub fn ColorDrawable::new() -> ColorDrawable {
  let made = m_color_drawable__new.invoke_new_0()
  match made {
    Some(obj) => ColorDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_drawable__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"<init>", b"(I)V", false,
)

///|
/// Creates a new ColorDrawable with the specified color.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#ColorDrawable(int)>
pub fn ColorDrawable::new_int(color : Int32) -> ColorDrawable {
  let made = m_color_drawable__new_int.invoke_new_i32(color)
  match made {
    Some(obj) => ColorDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_drawable__on_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"onStateChange", b"([I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#onStateChange(int[])>
pub fn ColorDrawable::on_state_change(
  self : ColorDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  let value = m_color_drawable__on_state_change.invoke_bool_obj(
    self.0,
    state_set.as_jobject(),
  )
  value
}

///|
let m_color_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"getOpacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#getOpacity()>
pub fn ColorDrawable::opacity(self : ColorDrawable) -> Int32 {
  let value = m_color_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
let m_color_drawable__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"setAlpha", b"(I)V", false,
)

///|
/// Applies the given alpha to the underlying color.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#setAlpha(int)>
pub fn ColorDrawable::set_alpha(self : ColorDrawable, alpha : Int32) -> Unit {
  m_color_drawable__set_alpha.invoke_void_i32(self.0, alpha)
}

///|
let m_color_drawable__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"setColor", b"(I)V", false,
)

///|
/// Sets the drawable's color value.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#setColor(int)>
pub fn ColorDrawable::set_color(self : ColorDrawable, color : Int32) -> Unit {
  m_color_drawable__set_color.invoke_void_i32(self.0, color)
}

///|
let m_color_drawable__set_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"setColorFilter", b"(Landroid/graphics/ColorFilter;)V",
  false,
)

///|
/// Sets the color filter applied to this color.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] ColorDrawable::set_color_filter(
  self : ColorDrawable,
  color_filter : T,
) -> Unit {
  m_color_drawable__set_color_filter.invoke_void_obj(
    self.0,
    color_filter.as_color_filter().as_jobject(),
  )
}

///|
let m_color_drawable__set_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"setTintBlendMode", b"(Landroid/graphics/BlendMode;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] ColorDrawable::set_tint_blend_mode(
  self : ColorDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_color_drawable__set_tint_blend_mode.invoke_void_obj(
    self.0,
    blend_mode.as_blend_mode().as_jobject(),
  )
}

///|
pub fn ColorDrawable::set_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_color_drawable__set_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ColorDrawable", b"setTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ColorDrawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] ColorDrawable::set_tint_list(
  self : ColorDrawable,
  tint : T,
) -> Unit {
  m_color_drawable__set_tint_list.invoke_void_obj(
    self.0,
    tint.as_color_state_list().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorDrawable::cast(
  obj : T,
) -> ColorDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn ColorDrawable::set_bounds_int_int_int_int(
  self : ColorDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] ColorDrawable::set_bounds(
  self : ColorDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ColorDrawable::copy_bounds_rect(
  self : ColorDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn ColorDrawable::copy_bounds(
  self : ColorDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn ColorDrawable::bounds(self : ColorDrawable) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn ColorDrawable::dirty_bounds(
  self : ColorDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn ColorDrawable::set_changing_configurations(
  self : ColorDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable dither its colors when drawn to a device with fewer than 8-bits per color component.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setDither(boolean)>
pub fn ColorDrawable::set_dither(self : ColorDrawable, dither : Bool) -> Unit {
  self.as_drawable().set_dither(dither)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn ColorDrawable::set_filter_bitmap(
  self : ColorDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn ColorDrawable::is_filter_bitmap(self : ColorDrawable) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] ColorDrawable::set_callback(
  self : ColorDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn ColorDrawable::callback(self : ColorDrawable) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn ColorDrawable::invalidate_self(self : ColorDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] ColorDrawable::schedule_self(
  self : ColorDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ColorDrawable::unschedule_self(
  self : ColorDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn ColorDrawable::layout_direction(self : ColorDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn ColorDrawable::set_layout_direction(
  self : ColorDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Called when the drawable's resolved layout direction changes.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLayoutDirectionChanged(int)>
pub fn ColorDrawable::on_layout_direction_changed(
  self : ColorDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().on_layout_direction_changed(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] ColorDrawable::set_color_filter_int_mode(
  self : ColorDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn ColorDrawable::set_tint(
  self : ColorDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] ColorDrawable::set_tint_mode(
  self : ColorDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn ColorDrawable::clear_color_filter(self : ColorDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Specifies the hotspot's location within the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspot(float,%20float)>
pub fn ColorDrawable::set_hotspot(
  self : ColorDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable().set_hotspot(x, y)
}

///|
/// Sets the bounds to which the hotspot is constrained, if they should be different from the drawable bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn ColorDrawable::set_hotspot_bounds(
  self : ColorDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] ColorDrawable::get_hotspot_bounds(
  self : ColorDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable().get_hotspot_bounds(out_rect)
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn ColorDrawable::is_projected(
  self : ColorDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn ColorDrawable::set_state(
  self : ColorDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn ColorDrawable::state(self : ColorDrawable) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// If this Drawable does transition animations between states, ask that it immediately jump to the current state and skip any active animations.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#jumpToCurrentState()>
pub fn ColorDrawable::jump_to_current_state(self : ColorDrawable) -> Unit {
  self.as_drawable().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn ColorDrawable::current(self : ColorDrawable) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn ColorDrawable::set_level(self : ColorDrawable, level : Int32) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn ColorDrawable::level(self : ColorDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Set whether this Drawable is visible.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setVisible(boolean,%20boolean)>
pub fn ColorDrawable::set_visible(
  self : ColorDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn ColorDrawable::is_visible(self : ColorDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Set whether this Drawable is automatically mirrored when its layout direction is RTL (right-to left).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setAutoMirrored(boolean)>
pub fn ColorDrawable::set_auto_mirrored(
  self : ColorDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_drawable().set_auto_mirrored(mirrored)
}

///|
/// Tells if this Drawable will be automatically mirrored when its layout direction is RTL right-to-left.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isAutoMirrored()>
pub fn ColorDrawable::is_auto_mirrored(self : ColorDrawable) -> Bool {
  self.as_drawable().is_auto_mirrored()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn ColorDrawable::transparent_region(
  self : ColorDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Override this in your subclass to change appearance if you vary based on level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLevelChange(int)>
pub fn ColorDrawable::on_level_change(
  self : ColorDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().on_level_change(level)
}

///|
/// Override this in your subclass to change appearance if you vary based on the bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ColorDrawable::on_bounds_change(
  self : ColorDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().on_bounds_change(bounds)
}

///|
/// Returns the drawable's intrinsic width.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getIntrinsicWidth()>
pub fn ColorDrawable::intrinsic_width(self : ColorDrawable) -> Int32 {
  self.as_drawable().intrinsic_width()
}

///|
/// Returns the drawable's intrinsic height.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getIntrinsicHeight()>
pub fn ColorDrawable::intrinsic_height(self : ColorDrawable) -> Int32 {
  self.as_drawable().intrinsic_height()
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn ColorDrawable::minimum_width(self : ColorDrawable) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn ColorDrawable::minimum_height(self : ColorDrawable) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Return in padding the insets suggested by this Drawable for placing content inside the drawable's bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ColorDrawable::get_padding(
  self : ColorDrawable,
  padding : T,
) -> Bool {
  self.as_drawable().get_padding(padding)
}

///|
/// Return in insets the layout insets suggested by this Drawable for use with alignment operations during layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOpticalInsets()>
pub fn ColorDrawable::optical_insets(
  self : ColorDrawable,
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
] ColorDrawable::inflate(
  self : ColorDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
