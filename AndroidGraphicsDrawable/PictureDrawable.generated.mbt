///|
/// Drawable subclass that wraps a Picture, allowing the picture to be used wherever a Drawable is supported.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/PictureDrawable>
/// java: android.graphics.drawable.PictureDrawable
pub struct PictureDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PictureDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PictureDrawable with fn from_jobject(obj) {
  PictureDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for PictureDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/PictureDrawable")
}

///|
pub impl Eq for PictureDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PictureDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PictureDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PictureDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PictureDrawable with Eq::{equal, not_equal}

///|
pub extend PictureDrawable with Hash::{hash_combine, hash}

///|
pub extend PictureDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for PictureDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PictureDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PictureDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsPictureDrawable {
  fn as_picture_drawable(Self) -> PictureDrawable
}

///|
pub impl IsPictureDrawable for PictureDrawable with fn as_picture_drawable(self) {
  self
}

///|
pub extend PictureDrawable with IsPictureDrawable::{as_picture_drawable}

///|
pub impl IsDrawable for PictureDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend PictureDrawable with IsDrawable::{as_drawable}

///|
pub impl @JavaLang.IsObject for PictureDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PictureDrawable with @JavaLang.IsObject::{as_object}

///|
let m_picture_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/PictureDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/PictureDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] PictureDrawable::draw(
  self : PictureDrawable,
  canvas : T,
) -> Unit {
  m_picture_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_picture_drawable__intrinsic_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/PictureDrawable", b"getIntrinsicHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/PictureDrawable#getIntrinsicHeight()>
pub fn PictureDrawable::intrinsic_height(self : PictureDrawable) -> Int32 {
  let value = m_picture_drawable__intrinsic_height.invoke_i32_0(self.0)
  value
}

///|
let m_picture_drawable__intrinsic_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/PictureDrawable", b"getIntrinsicWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/PictureDrawable#getIntrinsicWidth()>
pub fn PictureDrawable::intrinsic_width(self : PictureDrawable) -> Int32 {
  let value = m_picture_drawable__intrinsic_width.invoke_i32_0(self.0)
  value
}

///|
let m_picture_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/PictureDrawable", b"<init>", b"(Landroid/graphics/Picture;)V",
  false,
)

///|
/// Construct a new drawable referencing the specified picture.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/PictureDrawable#PictureDrawable(android.graphics.Picture)>
pub fn[T : @AndroidGraphics.IsPicture] PictureDrawable::new(
  picture : T,
) -> PictureDrawable {
  let made = m_picture_drawable__new.invoke_new_obj(
    picture.as_picture().as_jobject(),
  )
  match made {
    Some(obj) => PictureDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PictureDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_picture_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/PictureDrawable", b"getOpacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/PictureDrawable#getOpacity()>
pub fn PictureDrawable::opacity(self : PictureDrawable) -> Int32 {
  let value = m_picture_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
let m_picture_drawable__picture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/PictureDrawable", b"getPicture", b"()Landroid/graphics/Picture;",
  false,
)

///|
/// Return the picture associated with the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/PictureDrawable#getPicture()>
pub fn PictureDrawable::picture(
  self : PictureDrawable,
) -> @AndroidGraphics.Picture? {
  let value = m_picture_drawable__picture.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Picture::from_jobject(obj))
  }
}

///|
let m_picture_drawable__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/PictureDrawable", b"setAlpha", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/PictureDrawable#setAlpha(int)>
pub fn PictureDrawable::set_alpha(
  self : PictureDrawable,
  alpha : Int32,
) -> Unit {
  m_picture_drawable__set_alpha.invoke_void_i32(self.0, alpha)
}

///|
let m_picture_drawable__set_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/PictureDrawable", b"setColorFilter", b"(Landroid/graphics/ColorFilter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/PictureDrawable#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] PictureDrawable::set_color_filter(
  self : PictureDrawable,
  color_filter : T,
) -> Unit {
  m_picture_drawable__set_color_filter.invoke_void_obj(
    self.0,
    color_filter.as_color_filter().as_jobject(),
  )
}

///|
let m_picture_drawable__set_picture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/PictureDrawable", b"setPicture", b"(Landroid/graphics/Picture;)V",
  false,
)

///|
/// Associate a picture with this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/PictureDrawable#setPicture(android.graphics.Picture)>
pub fn[T : @AndroidGraphics.IsPicture] PictureDrawable::set_picture(
  self : PictureDrawable,
  picture : T,
) -> Unit {
  m_picture_drawable__set_picture.invoke_void_obj(
    self.0,
    picture.as_picture().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PictureDrawable::cast(
  obj : T,
) -> PictureDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn PictureDrawable::set_bounds_int_int_int_int(
  self : PictureDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] PictureDrawable::set_bounds(
  self : PictureDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] PictureDrawable::copy_bounds_rect(
  self : PictureDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn PictureDrawable::copy_bounds(
  self : PictureDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn PictureDrawable::bounds(self : PictureDrawable) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn PictureDrawable::dirty_bounds(
  self : PictureDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn PictureDrawable::set_changing_configurations(
  self : PictureDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Return a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getChangingConfigurations()>
pub fn PictureDrawable::changing_configurations(
  self : PictureDrawable,
) -> Int32 {
  self.as_drawable().changing_configurations()
}

///|
/// Set to true to have the drawable dither its colors when drawn to a device with fewer than 8-bits per color component.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setDither(boolean)>
pub fn PictureDrawable::set_dither(
  self : PictureDrawable,
  dither : Bool,
) -> Unit {
  self.as_drawable().set_dither(dither)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn PictureDrawable::set_filter_bitmap(
  self : PictureDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn PictureDrawable::is_filter_bitmap(self : PictureDrawable) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] PictureDrawable::set_callback(
  self : PictureDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn PictureDrawable::callback(self : PictureDrawable) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn PictureDrawable::invalidate_self(self : PictureDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] PictureDrawable::schedule_self(
  self : PictureDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] PictureDrawable::unschedule_self(
  self : PictureDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn PictureDrawable::layout_direction(self : PictureDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn PictureDrawable::set_layout_direction(
  self : PictureDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Called when the drawable's resolved layout direction changes.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLayoutDirectionChanged(int)>
pub fn PictureDrawable::on_layout_direction_changed(
  self : PictureDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().on_layout_direction_changed(layout_direction)
}

///|
/// Gets the current alpha value for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getAlpha()>
pub fn PictureDrawable::alpha(self : PictureDrawable) -> Int32 {
  self.as_drawable().alpha()
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] PictureDrawable::set_color_filter_int_mode(
  self : PictureDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn PictureDrawable::set_tint(
  self : PictureDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies tint color for this drawable as a color state list.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] PictureDrawable::set_tint_list(
  self : PictureDrawable,
  tint : T?,
) -> Unit {
  self.as_drawable().set_tint_list(tint)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] PictureDrawable::set_tint_mode(
  self : PictureDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] PictureDrawable::set_tint_blend_mode(
  self : PictureDrawable,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().set_tint_blend_mode(blend_mode)
}

///|
/// Returns the current color filter, or `null` if none set.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getColorFilter()>
pub fn PictureDrawable::color_filter(
  self : PictureDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable().color_filter()
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn PictureDrawable::clear_color_filter(self : PictureDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Specifies the hotspot's location within the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspot(float,%20float)>
pub fn PictureDrawable::set_hotspot(
  self : PictureDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable().set_hotspot(x, y)
}

///|
/// Sets the bounds to which the hotspot is constrained, if they should be different from the drawable bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn PictureDrawable::set_hotspot_bounds(
  self : PictureDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] PictureDrawable::get_hotspot_bounds(
  self : PictureDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable().get_hotspot_bounds(out_rect)
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn PictureDrawable::is_projected(
  self : PictureDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Indicates whether this drawable will change its appearance based on state.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isStateful()>
pub fn PictureDrawable::is_stateful(self : PictureDrawable) -> Bool {
  self.as_drawable().is_stateful()
}

///|
/// Indicates whether this drawable has at least one state spec explicitly specifying `android.R.attr#state_focused`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#hasFocusStateSpecified()>
pub fn PictureDrawable::has_focus_state_specified(
  self : PictureDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().has_focus_state_specified()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn PictureDrawable::set_state(
  self : PictureDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn PictureDrawable::state(self : PictureDrawable) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// If this Drawable does transition animations between states, ask that it immediately jump to the current state and skip any active animations.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#jumpToCurrentState()>
pub fn PictureDrawable::jump_to_current_state(self : PictureDrawable) -> Unit {
  self.as_drawable().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn PictureDrawable::current(self : PictureDrawable) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn PictureDrawable::set_level(
  self : PictureDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn PictureDrawable::level(self : PictureDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Set whether this Drawable is visible.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setVisible(boolean,%20boolean)>
pub fn PictureDrawable::set_visible(
  self : PictureDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn PictureDrawable::is_visible(self : PictureDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Set whether this Drawable is automatically mirrored when its layout direction is RTL (right-to left).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setAutoMirrored(boolean)>
pub fn PictureDrawable::set_auto_mirrored(
  self : PictureDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_drawable().set_auto_mirrored(mirrored)
}

///|
/// Tells if this Drawable will be automatically mirrored when its layout direction is RTL right-to-left.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isAutoMirrored()>
pub fn PictureDrawable::is_auto_mirrored(self : PictureDrawable) -> Bool {
  self.as_drawable().is_auto_mirrored()
}

///|
/// Applies the specified theme to this Drawable and its children.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] PictureDrawable::apply_theme(
  self : PictureDrawable,
  t : T,
) -> Unit {
  self.as_drawable().apply_theme(t)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#canApplyTheme()>
pub fn PictureDrawable::can_apply_theme(self : PictureDrawable) -> Bool {
  self.as_drawable().can_apply_theme()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn PictureDrawable::transparent_region(
  self : PictureDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Override this in your subclass to change appearance if you recognize the specified state.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onStateChange(int[])>
pub fn PictureDrawable::on_state_change(
  self : PictureDrawable,
  state : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().on_state_change(state)
}

///|
/// Override this in your subclass to change appearance if you vary based on level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onLevelChange(int)>
pub fn PictureDrawable::on_level_change(
  self : PictureDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().on_level_change(level)
}

///|
/// Override this in your subclass to change appearance if you vary based on the bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] PictureDrawable::on_bounds_change(
  self : PictureDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().on_bounds_change(bounds)
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn PictureDrawable::minimum_width(self : PictureDrawable) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn PictureDrawable::minimum_height(self : PictureDrawable) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Return in padding the insets suggested by this Drawable for placing content inside the drawable's bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] PictureDrawable::get_padding(
  self : PictureDrawable,
  padding : T,
) -> Bool {
  self.as_drawable().get_padding(padding)
}

///|
/// Return in insets the layout insets suggested by this Drawable for use with alignment operations during layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOpticalInsets()>
pub fn PictureDrawable::optical_insets(
  self : PictureDrawable,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  self.as_drawable().optical_insets()
}

///|
/// Called to get the drawable to populate the Outline that defines its drawing area.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] PictureDrawable::get_outline(
  self : PictureDrawable,
  outline : T,
) -> Unit {
  self.as_drawable().get_outline(outline)
}

///|
/// Make this drawable mutable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#mutate()>
pub fn PictureDrawable::mutate(self : PictureDrawable) -> Drawable {
  self.as_drawable().mutate()
}

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] PictureDrawable::inflate(
  self : PictureDrawable,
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
] PictureDrawable::inflate_theme(
  self : PictureDrawable,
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
pub fn PictureDrawable::constant_state(
  self : PictureDrawable,
) -> Drawable_ConstantState? {
  self.as_drawable().constant_state()
}
