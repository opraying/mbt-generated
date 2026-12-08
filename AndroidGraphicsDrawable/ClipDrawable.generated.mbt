///|
/// A Drawable that clips another Drawable based on this Drawable's current level value.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ClipDrawable>
/// java: android.graphics.drawable.ClipDrawable
pub struct ClipDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ClipDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ClipDrawable with fn from_jobject(obj) {
  ClipDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for ClipDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/ClipDrawable")
}

///|
pub impl Eq for ClipDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ClipDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ClipDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClipDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClipDrawable with Eq::{equal, not_equal}

///|
pub extend ClipDrawable with Hash::{hash_combine, hash}

///|
pub extend ClipDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for ClipDrawable with fn to_repr(self) {
  @debug.Repr::opaque_("ClipDrawable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ClipDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsClipDrawable {
  fn as_clip_drawable(Self) -> ClipDrawable
}

///|
pub impl IsClipDrawable for ClipDrawable with fn as_clip_drawable(self) {
  self
}

///|
pub extend ClipDrawable with IsClipDrawable::{as_clip_drawable}

///|
pub impl IsDrawable for ClipDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend ClipDrawable with IsDrawable::{as_drawable}

///|
pub impl IsDrawable_Callback for ClipDrawable with fn as_drawable_callback(self) {
  Drawable_Callback::from_jobject(self.0)
}

///|
pub extend ClipDrawable with IsDrawable_Callback::{as_drawable_callback}

///|
pub impl IsDrawableWrapper for ClipDrawable with fn as_drawable_wrapper(self) {
  DrawableWrapper::from_jobject(self.0)
}

///|
pub extend ClipDrawable with IsDrawableWrapper::{as_drawable_wrapper}

///|
pub impl @JavaLang.IsObject for ClipDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ClipDrawable with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ClipDrawable#HORIZONTAL>
pub const ClipDrawable_HORIZONTAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ClipDrawable#VERTICAL>
pub const ClipDrawable_VERTICAL : Int32 = 2

///|
let m_clip_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ClipDrawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ClipDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] ClipDrawable::apply_theme(
  self : ClipDrawable,
  t : T,
) -> Unit {
  m_clip_drawable__apply_theme.invoke_void_obj(
    self.0,
    t.as_resources_theme().as_jobject(),
  )
}

///|
let m_clip_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ClipDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ClipDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] ClipDrawable::draw(
  self : ClipDrawable,
  canvas : T,
) -> Unit {
  m_clip_drawable__draw.invoke_void_obj(self.0, canvas.as_canvas().as_jobject())
}

///|
let m_clip_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ClipDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ClipDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] ClipDrawable::inflate_theme(
  self : ClipDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_clip_drawable__inflate_theme.borrow_args(4)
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
  m_clip_drawable__inflate_theme.invoke_void(self.0, args)
  m_clip_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_clip_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ClipDrawable", b"<init>", b"(Landroid/graphics/drawable/Drawable;II)V",
  false,
)

///|
/// Creates a new clip drawable with the specified gravity and orientation.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ClipDrawable#ClipDrawable(android.graphics.drawable.Drawable,%20int,%20int)>
pub fn[T : IsDrawable] ClipDrawable::new(
  drawable : T,
  gravity : Int32,
  orientation : Int32,
) -> ClipDrawable {
  let args = m_clip_drawable__new.borrow_args(3)
  let held0 = drawable.as_drawable().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, gravity)
  args.set_i32(2, orientation)
  let made = m_clip_drawable__new.invoke_new(args)
  m_clip_drawable__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ClipDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClipDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_clip_drawable__on_level_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ClipDrawable", b"onLevelChange", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ClipDrawable#onLevelChange(int)>
pub fn ClipDrawable::on_level_change(
  self : ClipDrawable,
  level : Int32,
) -> Bool {
  let value = m_clip_drawable__on_level_change.invoke_bool_i32(self.0, level)
  value
}

///|
let m_clip_drawable__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/ClipDrawable", b"getOpacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/ClipDrawable#getOpacity()>
pub fn ClipDrawable::opacity(self : ClipDrawable) -> Int32 {
  let value = m_clip_drawable__opacity.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ClipDrawable::cast(obj : T) -> ClipDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets the wrapped drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] ClipDrawable::set_drawable(
  self : ClipDrawable,
  dr : T?,
) -> Unit {
  self.as_drawable_wrapper().set_drawable(dr)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getDrawable()>
pub fn ClipDrawable::drawable(self : ClipDrawable) -> Drawable? {
  self.as_drawable_wrapper().drawable()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#canApplyTheme()>
pub fn ClipDrawable::can_apply_theme(self : ClipDrawable) -> Bool {
  self.as_drawable_wrapper().can_apply_theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] ClipDrawable::invalidate_drawable(
  self : ClipDrawable,
  who : T,
) -> Unit {
  self.as_drawable_wrapper().invalidate_drawable(who)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] ClipDrawable::schedule_drawable(
  self : ClipDrawable,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_drawable_wrapper().schedule_drawable(who, what, when)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] ClipDrawable::unschedule_drawable(
  self : ClipDrawable,
  who : T0,
  what : T1,
) -> Unit {
  self.as_drawable_wrapper().unschedule_drawable(who, what)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getChangingConfigurations()>
pub fn ClipDrawable::changing_configurations(self : ClipDrawable) -> Int32 {
  self.as_drawable_wrapper().changing_configurations()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ClipDrawable::get_padding(
  self : ClipDrawable,
  padding : T,
) -> Bool {
  self.as_drawable_wrapper().get_padding(padding)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getOpticalInsets()>
pub fn ClipDrawable::optical_insets(
  self : ClipDrawable,
) -> @AndroidGraphics.Insets? raise @JniRuntime.JniError {
  self.as_drawable_wrapper().optical_insets()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setHotspot(float,%20float)>
pub fn ClipDrawable::set_hotspot(
  self : ClipDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable_wrapper().set_hotspot(x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn ClipDrawable::set_hotspot_bounds(
  self : ClipDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_drawable_wrapper().set_hotspot_bounds(left, top, right, bottom)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ClipDrawable::get_hotspot_bounds(
  self : ClipDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable_wrapper().get_hotspot_bounds(out_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setVisible(boolean,%20boolean)>
pub fn ClipDrawable::set_visible(
  self : ClipDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable_wrapper().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setAlpha(int)>
pub fn ClipDrawable::set_alpha(self : ClipDrawable, alpha : Int32) -> Unit {
  self.as_drawable_wrapper().set_alpha(alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getAlpha()>
pub fn ClipDrawable::alpha(self : ClipDrawable) -> Int32 {
  self.as_drawable_wrapper().alpha()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] ClipDrawable::set_color_filter_color_filter(
  self : ClipDrawable,
  color_filter : T?,
) -> Unit {
  self.as_drawable_wrapper().set_color_filter_color_filter(color_filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getColorFilter()>
pub fn ClipDrawable::color_filter(
  self : ClipDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable_wrapper().color_filter()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] ClipDrawable::set_tint_list(
  self : ClipDrawable,
  tint : T?,
) -> Unit {
  self.as_drawable_wrapper().set_tint_list(tint)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] ClipDrawable::set_tint_blend_mode(
  self : ClipDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable_wrapper().set_tint_blend_mode(blend_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#onLayoutDirectionChanged(int)>
pub fn ClipDrawable::on_layout_direction_changed(
  self : ClipDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable_wrapper().on_layout_direction_changed(layout_direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#isStateful()>
pub fn ClipDrawable::is_stateful(self : ClipDrawable) -> Bool {
  self.as_drawable_wrapper().is_stateful()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#hasFocusStateSpecified()>
pub fn ClipDrawable::has_focus_state_specified(
  self : ClipDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable_wrapper().has_focus_state_specified()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#onStateChange(int[])>
pub fn ClipDrawable::on_state_change(
  self : ClipDrawable,
  state : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable_wrapper().on_state_change(state)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#jumpToCurrentState()>
pub fn ClipDrawable::jump_to_current_state(self : ClipDrawable) -> Unit {
  self.as_drawable_wrapper().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ClipDrawable::on_bounds_change(
  self : ClipDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable_wrapper().on_bounds_change(bounds)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getIntrinsicWidth()>
pub fn ClipDrawable::intrinsic_width(self : ClipDrawable) -> Int32 {
  self.as_drawable_wrapper().intrinsic_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getIntrinsicHeight()>
pub fn ClipDrawable::intrinsic_height(self : ClipDrawable) -> Int32 {
  self.as_drawable_wrapper().intrinsic_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] ClipDrawable::get_outline(
  self : ClipDrawable,
  outline : T,
) -> Unit {
  self.as_drawable_wrapper().get_outline(outline)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getConstantState()>
pub fn ClipDrawable::constant_state(
  self : ClipDrawable,
) -> Drawable_ConstantState? {
  self.as_drawable_wrapper().constant_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#mutate()>
pub fn ClipDrawable::mutate(self : ClipDrawable) -> Drawable {
  self.as_drawable_wrapper().mutate()
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn ClipDrawable::set_bounds_int_int_int_int(
  self : ClipDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] ClipDrawable::set_bounds(
  self : ClipDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ClipDrawable::copy_bounds_rect(
  self : ClipDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn ClipDrawable::copy_bounds(self : ClipDrawable) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn ClipDrawable::bounds(self : ClipDrawable) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn ClipDrawable::dirty_bounds(self : ClipDrawable) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn ClipDrawable::set_changing_configurations(
  self : ClipDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable dither its colors when drawn to a device with fewer than 8-bits per color component.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setDither(boolean)>
pub fn ClipDrawable::set_dither(self : ClipDrawable, dither : Bool) -> Unit {
  self.as_drawable().set_dither(dither)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn ClipDrawable::set_filter_bitmap(
  self : ClipDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn ClipDrawable::is_filter_bitmap(self : ClipDrawable) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] ClipDrawable::set_callback(
  self : ClipDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn ClipDrawable::callback(self : ClipDrawable) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn ClipDrawable::invalidate_self(self : ClipDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] ClipDrawable::schedule_self(
  self : ClipDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ClipDrawable::unschedule_self(
  self : ClipDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn ClipDrawable::layout_direction(self : ClipDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn ClipDrawable::set_layout_direction(
  self : ClipDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] ClipDrawable::set_color_filter_int_mode(
  self : ClipDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn ClipDrawable::set_tint(self : ClipDrawable, tint_color : Int32) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] ClipDrawable::set_tint_mode(
  self : ClipDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn ClipDrawable::clear_color_filter(self : ClipDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn ClipDrawable::is_projected(
  self : ClipDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn ClipDrawable::set_state(
  self : ClipDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn ClipDrawable::state(self : ClipDrawable) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn ClipDrawable::current(self : ClipDrawable) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn ClipDrawable::set_level(self : ClipDrawable, level : Int32) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn ClipDrawable::level(self : ClipDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn ClipDrawable::is_visible(self : ClipDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Set whether this Drawable is automatically mirrored when its layout direction is RTL (right-to left).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setAutoMirrored(boolean)>
pub fn ClipDrawable::set_auto_mirrored(
  self : ClipDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_drawable().set_auto_mirrored(mirrored)
}

///|
/// Tells if this Drawable will be automatically mirrored when its layout direction is RTL right-to-left.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isAutoMirrored()>
pub fn ClipDrawable::is_auto_mirrored(self : ClipDrawable) -> Bool {
  self.as_drawable().is_auto_mirrored()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn ClipDrawable::transparent_region(
  self : ClipDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn ClipDrawable::minimum_width(self : ClipDrawable) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn ClipDrawable::minimum_height(self : ClipDrawable) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] ClipDrawable::inflate(
  self : ClipDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
