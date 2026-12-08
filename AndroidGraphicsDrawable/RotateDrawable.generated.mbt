///|
/// A Drawable that can rotate another Drawable based on the current level value.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable>
/// java: android.graphics.drawable.RotateDrawable
pub struct RotateDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RotateDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RotateDrawable with fn from_jobject(obj) {
  RotateDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for RotateDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/RotateDrawable")
}

///|
pub impl Eq for RotateDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RotateDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RotateDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RotateDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RotateDrawable with Eq::{equal, not_equal}

///|
pub extend RotateDrawable with Hash::{hash_combine, hash}

///|
pub extend RotateDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for RotateDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RotateDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RotateDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsRotateDrawable {
  fn as_rotate_drawable(Self) -> RotateDrawable
}

///|
pub impl IsRotateDrawable for RotateDrawable with fn as_rotate_drawable(self) {
  self
}

///|
pub extend RotateDrawable with IsRotateDrawable::{as_rotate_drawable}

///|
pub impl IsDrawable for RotateDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend RotateDrawable with IsDrawable::{as_drawable}

///|
pub impl IsDrawable_Callback for RotateDrawable with fn as_drawable_callback(
  self,
) {
  Drawable_Callback::from_jobject(self.0)
}

///|
pub extend RotateDrawable with IsDrawable_Callback::{as_drawable_callback}

///|
pub impl IsDrawableWrapper for RotateDrawable with fn as_drawable_wrapper(self) {
  DrawableWrapper::from_jobject(self.0)
}

///|
pub extend RotateDrawable with IsDrawableWrapper::{as_drawable_wrapper}

///|
pub impl @JavaLang.IsObject for RotateDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RotateDrawable with @JavaLang.IsObject::{as_object}

///|
let m_rotate_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RotateDrawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] RotateDrawable::apply_theme(
  self : RotateDrawable,
  t : T,
) -> Unit {
  m_rotate_drawable__apply_theme.invoke_void_obj(
    self.0,
    t.as_resources_theme().as_jobject(),
  )
}

///|
let m_rotate_drawable__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RotateDrawable", b"draw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] RotateDrawable::draw(
  self : RotateDrawable,
  canvas : T,
) -> Unit {
  m_rotate_drawable__draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_rotate_drawable__from_degrees : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RotateDrawable", b"getFromDegrees", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable#getFromDegrees()>
pub fn RotateDrawable::from_degrees(self : RotateDrawable) -> Float {
  let value = m_rotate_drawable__from_degrees.invoke_f32_0(self.0)
  value
}

///|
let m_rotate_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RotateDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] RotateDrawable::inflate_theme(
  self : RotateDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_rotate_drawable__inflate_theme.borrow_args(4)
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
  m_rotate_drawable__inflate_theme.invoke_void(self.0, args)
  m_rotate_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_rotate_drawable__is_pivot_x_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RotateDrawable", b"isPivotXRelative", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable#isPivotXRelative()>
pub fn RotateDrawable::is_pivot_x_relative(self : RotateDrawable) -> Bool {
  let value = m_rotate_drawable__is_pivot_x_relative.invoke_bool_0(self.0)
  value
}

///|
let m_rotate_drawable__is_pivot_y_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RotateDrawable", b"isPivotYRelative", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable#isPivotYRelative()>
pub fn RotateDrawable::is_pivot_y_relative(self : RotateDrawable) -> Bool {
  let value = m_rotate_drawable__is_pivot_y_relative.invoke_bool_0(self.0)
  value
}

///|
let m_rotate_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RotateDrawable", b"<init>", b"()V", false,
)

///|
/// Creates a new rotating drawable with no wrapped drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable#RotateDrawable()>
pub fn RotateDrawable::new() -> RotateDrawable {
  let made = m_rotate_drawable__new.invoke_new_0()
  match made {
    Some(obj) => RotateDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RotateDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rotate_drawable__on_level_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RotateDrawable", b"onLevelChange", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable#onLevelChange(int)>
pub fn RotateDrawable::on_level_change(
  self : RotateDrawable,
  level : Int32,
) -> Bool {
  let value = m_rotate_drawable__on_level_change.invoke_bool_i32(self.0, level)
  value
}

///|
let m_rotate_drawable__pivot_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RotateDrawable", b"getPivotX", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable#getPivotX()>
pub fn RotateDrawable::pivot_x(self : RotateDrawable) -> Float {
  let value = m_rotate_drawable__pivot_x.invoke_f32_0(self.0)
  value
}

///|
let m_rotate_drawable__pivot_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RotateDrawable", b"getPivotY", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable#getPivotY()>
pub fn RotateDrawable::pivot_y(self : RotateDrawable) -> Float {
  let value = m_rotate_drawable__pivot_y.invoke_f32_0(self.0)
  value
}

///|
let m_rotate_drawable__set_from_degrees : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RotateDrawable", b"setFromDegrees", b"(F)V", false,
)

///|
/// Sets the start angle for rotation.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable#setFromDegrees(float)>
pub fn RotateDrawable::set_from_degrees(
  self : RotateDrawable,
  from_degrees : Float,
) -> Unit {
  m_rotate_drawable__set_from_degrees.invoke_void_f32(self.0, from_degrees)
}

///|
let m_rotate_drawable__set_pivot_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RotateDrawable", b"setPivotX", b"(F)V", false,
)

///|
/// Sets the X position around which the drawable is rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable#setPivotX(float)>
pub fn RotateDrawable::set_pivot_x(
  self : RotateDrawable,
  pivot_x : Float,
) -> Unit {
  m_rotate_drawable__set_pivot_x.invoke_void_f32(self.0, pivot_x)
}

///|
let m_rotate_drawable__set_pivot_x_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RotateDrawable", b"setPivotXRelative", b"(Z)V", false,
)

///|
/// Sets whether the X pivot value represents a fraction of the drawable width or an absolute value in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable#setPivotXRelative(boolean)>
pub fn RotateDrawable::set_pivot_x_relative(
  self : RotateDrawable,
  relative : Bool,
) -> Unit {
  m_rotate_drawable__set_pivot_x_relative.invoke_void_bool(self.0, relative)
}

///|
let m_rotate_drawable__set_pivot_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RotateDrawable", b"setPivotY", b"(F)V", false,
)

///|
/// Sets the Y position around which the drawable is rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable#setPivotY(float)>
pub fn RotateDrawable::set_pivot_y(
  self : RotateDrawable,
  pivot_y : Float,
) -> Unit {
  m_rotate_drawable__set_pivot_y.invoke_void_f32(self.0, pivot_y)
}

///|
let m_rotate_drawable__set_pivot_y_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RotateDrawable", b"setPivotYRelative", b"(Z)V", false,
)

///|
/// Sets whether the Y pivot value represents a fraction of the drawable height or an absolute value in pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable#setPivotYRelative(boolean)>
pub fn RotateDrawable::set_pivot_y_relative(
  self : RotateDrawable,
  relative : Bool,
) -> Unit {
  m_rotate_drawable__set_pivot_y_relative.invoke_void_bool(self.0, relative)
}

///|
let m_rotate_drawable__set_to_degrees : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RotateDrawable", b"setToDegrees", b"(F)V", false,
)

///|
/// Sets the end angle for rotation.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable#setToDegrees(float)>
pub fn RotateDrawable::set_to_degrees(
  self : RotateDrawable,
  to_degrees : Float,
) -> Unit {
  m_rotate_drawable__set_to_degrees.invoke_void_f32(self.0, to_degrees)
}

///|
let m_rotate_drawable__to_degrees : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/RotateDrawable", b"getToDegrees", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/RotateDrawable#getToDegrees()>
pub fn RotateDrawable::to_degrees(self : RotateDrawable) -> Float {
  let value = m_rotate_drawable__to_degrees.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] RotateDrawable::cast(
  obj : T,
) -> RotateDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets the wrapped drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] RotateDrawable::set_drawable(
  self : RotateDrawable,
  dr : T?,
) -> Unit {
  self.as_drawable_wrapper().set_drawable(dr)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getDrawable()>
pub fn RotateDrawable::drawable(self : RotateDrawable) -> Drawable? {
  self.as_drawable_wrapper().drawable()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#canApplyTheme()>
pub fn RotateDrawable::can_apply_theme(self : RotateDrawable) -> Bool {
  self.as_drawable_wrapper().can_apply_theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] RotateDrawable::invalidate_drawable(
  self : RotateDrawable,
  who : T,
) -> Unit {
  self.as_drawable_wrapper().invalidate_drawable(who)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] RotateDrawable::schedule_drawable(
  self : RotateDrawable,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_drawable_wrapper().schedule_drawable(who, what, when)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] RotateDrawable::unschedule_drawable(
  self : RotateDrawable,
  who : T0,
  what : T1,
) -> Unit {
  self.as_drawable_wrapper().unschedule_drawable(who, what)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getChangingConfigurations()>
pub fn RotateDrawable::changing_configurations(self : RotateDrawable) -> Int32 {
  self.as_drawable_wrapper().changing_configurations()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RotateDrawable::get_padding(
  self : RotateDrawable,
  padding : T,
) -> Bool {
  self.as_drawable_wrapper().get_padding(padding)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getOpticalInsets()>
pub fn RotateDrawable::optical_insets(
  self : RotateDrawable,
) -> @AndroidGraphics.Insets? raise @JniRuntime.JniError {
  self.as_drawable_wrapper().optical_insets()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setHotspot(float,%20float)>
pub fn RotateDrawable::set_hotspot(
  self : RotateDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable_wrapper().set_hotspot(x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn RotateDrawable::set_hotspot_bounds(
  self : RotateDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_drawable_wrapper().set_hotspot_bounds(left, top, right, bottom)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RotateDrawable::get_hotspot_bounds(
  self : RotateDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable_wrapper().get_hotspot_bounds(out_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setVisible(boolean,%20boolean)>
pub fn RotateDrawable::set_visible(
  self : RotateDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable_wrapper().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setAlpha(int)>
pub fn RotateDrawable::set_alpha(self : RotateDrawable, alpha : Int32) -> Unit {
  self.as_drawable_wrapper().set_alpha(alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getAlpha()>
pub fn RotateDrawable::alpha(self : RotateDrawable) -> Int32 {
  self.as_drawable_wrapper().alpha()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] RotateDrawable::set_color_filter_color_filter(
  self : RotateDrawable,
  color_filter : T?,
) -> Unit {
  self.as_drawable_wrapper().set_color_filter_color_filter(color_filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getColorFilter()>
pub fn RotateDrawable::color_filter(
  self : RotateDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable_wrapper().color_filter()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] RotateDrawable::set_tint_list(
  self : RotateDrawable,
  tint : T?,
) -> Unit {
  self.as_drawable_wrapper().set_tint_list(tint)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] RotateDrawable::set_tint_blend_mode(
  self : RotateDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable_wrapper().set_tint_blend_mode(blend_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#onLayoutDirectionChanged(int)>
pub fn RotateDrawable::on_layout_direction_changed(
  self : RotateDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable_wrapper().on_layout_direction_changed(layout_direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getOpacity()>
pub fn RotateDrawable::opacity(self : RotateDrawable) -> Int32 {
  self.as_drawable_wrapper().opacity()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#isStateful()>
pub fn RotateDrawable::is_stateful(self : RotateDrawable) -> Bool {
  self.as_drawable_wrapper().is_stateful()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#hasFocusStateSpecified()>
pub fn RotateDrawable::has_focus_state_specified(
  self : RotateDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable_wrapper().has_focus_state_specified()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#onStateChange(int[])>
pub fn RotateDrawable::on_state_change(
  self : RotateDrawable,
  state : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable_wrapper().on_state_change(state)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#jumpToCurrentState()>
pub fn RotateDrawable::jump_to_current_state(self : RotateDrawable) -> Unit {
  self.as_drawable_wrapper().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RotateDrawable::on_bounds_change(
  self : RotateDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable_wrapper().on_bounds_change(bounds)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getIntrinsicWidth()>
pub fn RotateDrawable::intrinsic_width(self : RotateDrawable) -> Int32 {
  self.as_drawable_wrapper().intrinsic_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getIntrinsicHeight()>
pub fn RotateDrawable::intrinsic_height(self : RotateDrawable) -> Int32 {
  self.as_drawable_wrapper().intrinsic_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] RotateDrawable::get_outline(
  self : RotateDrawable,
  outline : T,
) -> Unit {
  self.as_drawable_wrapper().get_outline(outline)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#getConstantState()>
pub fn RotateDrawable::constant_state(
  self : RotateDrawable,
) -> Drawable_ConstantState? {
  self.as_drawable_wrapper().constant_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableWrapper#mutate()>
pub fn RotateDrawable::mutate(self : RotateDrawable) -> Drawable {
  self.as_drawable_wrapper().mutate()
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn RotateDrawable::set_bounds_int_int_int_int(
  self : RotateDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] RotateDrawable::set_bounds(
  self : RotateDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] RotateDrawable::copy_bounds_rect(
  self : RotateDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn RotateDrawable::copy_bounds(
  self : RotateDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn RotateDrawable::bounds(self : RotateDrawable) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn RotateDrawable::dirty_bounds(
  self : RotateDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn RotateDrawable::set_changing_configurations(
  self : RotateDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable dither its colors when drawn to a device with fewer than 8-bits per color component.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setDither(boolean)>
pub fn RotateDrawable::set_dither(self : RotateDrawable, dither : Bool) -> Unit {
  self.as_drawable().set_dither(dither)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn RotateDrawable::set_filter_bitmap(
  self : RotateDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn RotateDrawable::is_filter_bitmap(self : RotateDrawable) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] RotateDrawable::set_callback(
  self : RotateDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn RotateDrawable::callback(self : RotateDrawable) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn RotateDrawable::invalidate_self(self : RotateDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] RotateDrawable::schedule_self(
  self : RotateDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] RotateDrawable::unschedule_self(
  self : RotateDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn RotateDrawable::layout_direction(self : RotateDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn RotateDrawable::set_layout_direction(
  self : RotateDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] RotateDrawable::set_color_filter_int_mode(
  self : RotateDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn RotateDrawable::set_tint(
  self : RotateDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] RotateDrawable::set_tint_mode(
  self : RotateDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn RotateDrawable::clear_color_filter(self : RotateDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn RotateDrawable::is_projected(
  self : RotateDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn RotateDrawable::set_state(
  self : RotateDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn RotateDrawable::state(self : RotateDrawable) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCurrent()>
pub fn RotateDrawable::current(self : RotateDrawable) -> Drawable {
  self.as_drawable().current()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn RotateDrawable::set_level(self : RotateDrawable, level : Int32) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn RotateDrawable::level(self : RotateDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn RotateDrawable::is_visible(self : RotateDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Set whether this Drawable is automatically mirrored when its layout direction is RTL (right-to left).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setAutoMirrored(boolean)>
pub fn RotateDrawable::set_auto_mirrored(
  self : RotateDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_drawable().set_auto_mirrored(mirrored)
}

///|
/// Tells if this Drawable will be automatically mirrored when its layout direction is RTL right-to-left.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isAutoMirrored()>
pub fn RotateDrawable::is_auto_mirrored(self : RotateDrawable) -> Bool {
  self.as_drawable().is_auto_mirrored()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn RotateDrawable::transparent_region(
  self : RotateDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Returns the minimum width suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumWidth()>
pub fn RotateDrawable::minimum_width(self : RotateDrawable) -> Int32 {
  self.as_drawable().minimum_width()
}

///|
/// Returns the minimum height suggested by this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getMinimumHeight()>
pub fn RotateDrawable::minimum_height(self : RotateDrawable) -> Int32 {
  self.as_drawable().minimum_height()
}

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] RotateDrawable::inflate(
  self : RotateDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
