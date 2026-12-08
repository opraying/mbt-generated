///|
/// A resource that manages a number of alternate Drawables, each assigned a maximum numerical value.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LevelListDrawable>
/// java: android.graphics.drawable.LevelListDrawable
pub struct LevelListDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LevelListDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LevelListDrawable with fn from_jobject(obj) {
  LevelListDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for LevelListDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/LevelListDrawable")
}

///|
pub impl Eq for LevelListDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LevelListDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LevelListDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LevelListDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LevelListDrawable with Eq::{equal, not_equal}

///|
pub extend LevelListDrawable with Hash::{hash_combine, hash}

///|
pub extend LevelListDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for LevelListDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LevelListDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LevelListDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsLevelListDrawable {
  fn as_level_list_drawable(Self) -> LevelListDrawable
}

///|
pub impl IsLevelListDrawable for LevelListDrawable with fn as_level_list_drawable(
  self,
) {
  self
}

///|
pub extend LevelListDrawable with IsLevelListDrawable::{as_level_list_drawable}

///|
pub impl IsDrawable for LevelListDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend LevelListDrawable with IsDrawable::{as_drawable}

///|
pub impl IsDrawable_Callback for LevelListDrawable with fn as_drawable_callback(
  self,
) {
  Drawable_Callback::from_jobject(self.0)
}

///|
pub extend LevelListDrawable with IsDrawable_Callback::{as_drawable_callback}

///|
pub impl IsDrawableContainer for LevelListDrawable with fn as_drawable_container(
  self,
) {
  DrawableContainer::from_jobject(self.0)
}

///|
pub extend LevelListDrawable with IsDrawableContainer::{as_drawable_container}

///|
pub impl @JavaLang.IsObject for LevelListDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LevelListDrawable with @JavaLang.IsObject::{as_object}

///|
let m_level_list_drawable__add_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LevelListDrawable", b"addLevel", b"(IILandroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LevelListDrawable#addLevel(int,%20int,%20android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] LevelListDrawable::add_level(
  self : LevelListDrawable,
  low : Int32,
  high : Int32,
  drawable : T,
) -> Unit {
  let args = m_level_list_drawable__add_level.borrow_args(3)
  args.set_i32(0, low)
  args.set_i32(1, high)
  let held2 = drawable.as_drawable().as_jobject()
  args.set_obj(2, held2)
  m_level_list_drawable__add_level.invoke_void(self.0, args)
  m_level_list_drawable__add_level.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_level_list_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LevelListDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LevelListDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] LevelListDrawable::inflate_theme(
  self : LevelListDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3,
) -> Unit raise @JniRuntime.JniError {
  let args = m_level_list_drawable__inflate_theme.borrow_args(4)
  let held0 = r.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = theme.as_resources_theme().as_jobject()
  args.set_obj(3, held3)
  m_level_list_drawable__inflate_theme.invoke_void(self.0, args)
  m_level_list_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_level_list_drawable__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LevelListDrawable", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LevelListDrawable#mutate()>
pub fn LevelListDrawable::mutate(self : LevelListDrawable) -> Drawable? {
  let value = m_level_list_drawable__mutate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_level_list_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LevelListDrawable", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LevelListDrawable#LevelListDrawable()>
pub fn LevelListDrawable::new() -> LevelListDrawable {
  let made = m_level_list_drawable__new.invoke_new_0()
  match made {
    Some(obj) => LevelListDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LevelListDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_level_list_drawable__on_level_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LevelListDrawable", b"onLevelChange", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LevelListDrawable#onLevelChange(int)>
pub fn LevelListDrawable::on_level_change(
  self : LevelListDrawable,
  level : Int32,
) -> Bool {
  let value = m_level_list_drawable__on_level_change.invoke_bool_i32(
    self.0,
    level,
  )
  value
}

///|
let m_level_list_drawable__set_constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/LevelListDrawable", b"setConstantState", b"(Landroid/graphics/drawable/DrawableContainer$DrawableContainerState;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/LevelListDrawable#setConstantState(android.graphics.drawable.DrawableContainer.DrawableContainerState)>
pub fn[T : IsDrawableContainer_DrawableContainerState] LevelListDrawable::set_constant_state(
  self : LevelListDrawable,
  state : T,
) -> Unit {
  m_level_list_drawable__set_constant_state.invoke_void_obj(
    self.0,
    state.as_drawable_container_drawable_container_state().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] LevelListDrawable::cast(
  obj : T,
) -> LevelListDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] LevelListDrawable::draw(
  self : LevelListDrawable,
  canvas : T,
) -> Unit {
  self.as_drawable_container().draw(canvas)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getChangingConfigurations()>
pub fn LevelListDrawable::changing_configurations(
  self : LevelListDrawable,
) -> Int32 {
  self.as_drawable_container().changing_configurations()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] LevelListDrawable::get_padding(
  self : LevelListDrawable,
  padding : T,
) -> Bool {
  self.as_drawable_container().get_padding(padding)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getOpticalInsets()>
pub fn LevelListDrawable::optical_insets(
  self : LevelListDrawable,
) -> @AndroidGraphics.Insets? raise @JniRuntime.JniError {
  self.as_drawable_container().optical_insets()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] LevelListDrawable::get_outline(
  self : LevelListDrawable,
  outline : T,
) -> Unit {
  self.as_drawable_container().get_outline(outline)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setAlpha(int)>
pub fn LevelListDrawable::set_alpha(
  self : LevelListDrawable,
  alpha : Int32,
) -> Unit {
  self.as_drawable_container().set_alpha(alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getAlpha()>
pub fn LevelListDrawable::alpha(self : LevelListDrawable) -> Int32 {
  self.as_drawable_container().alpha()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setDither(boolean)>
pub fn LevelListDrawable::set_dither(
  self : LevelListDrawable,
  dither : Bool,
) -> Unit {
  self.as_drawable_container().set_dither(dither)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] LevelListDrawable::set_color_filter(
  self : LevelListDrawable,
  color_filter : T,
) -> Unit {
  self.as_drawable_container().set_color_filter(color_filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] LevelListDrawable::set_tint_list(
  self : LevelListDrawable,
  tint : T,
) -> Unit {
  self.as_drawable_container().set_tint_list(tint)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] LevelListDrawable::set_tint_blend_mode(
  self : LevelListDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable_container().set_tint_blend_mode(blend_mode)
}

///|
/// Change the global fade duration when a new drawable is entering the scene.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setEnterFadeDuration(int)>
pub fn LevelListDrawable::set_enter_fade_duration(
  self : LevelListDrawable,
  ms : Int32,
) -> Unit {
  self.as_drawable_container().set_enter_fade_duration(ms)
}

///|
/// Change the global fade duration when a new drawable is leaving the scene.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setExitFadeDuration(int)>
pub fn LevelListDrawable::set_exit_fade_duration(
  self : LevelListDrawable,
  ms : Int32,
) -> Unit {
  self.as_drawable_container().set_exit_fade_duration(ms)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] LevelListDrawable::on_bounds_change(
  self : LevelListDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable_container().on_bounds_change(bounds)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#isStateful()>
pub fn LevelListDrawable::is_stateful(self : LevelListDrawable) -> Bool {
  self.as_drawable_container().is_stateful()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#hasFocusStateSpecified()>
pub fn LevelListDrawable::has_focus_state_specified(
  self : LevelListDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable_container().has_focus_state_specified()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setAutoMirrored(boolean)>
pub fn LevelListDrawable::set_auto_mirrored(
  self : LevelListDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_drawable_container().set_auto_mirrored(mirrored)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#isAutoMirrored()>
pub fn LevelListDrawable::is_auto_mirrored(self : LevelListDrawable) -> Bool {
  self.as_drawable_container().is_auto_mirrored()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#jumpToCurrentState()>
pub fn LevelListDrawable::jump_to_current_state(
  self : LevelListDrawable,
) -> Unit {
  self.as_drawable_container().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setHotspot(float,%20float)>
pub fn LevelListDrawable::set_hotspot(
  self : LevelListDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable_container().set_hotspot(x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn LevelListDrawable::set_hotspot_bounds(
  self : LevelListDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_drawable_container().set_hotspot_bounds(left, top, right, bottom)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] LevelListDrawable::get_hotspot_bounds(
  self : LevelListDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable_container().get_hotspot_bounds(out_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#onStateChange(int[])>
pub fn LevelListDrawable::on_state_change(
  self : LevelListDrawable,
  state : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable_container().on_state_change(state)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#onLayoutDirectionChanged(int)>
pub fn LevelListDrawable::on_layout_direction_changed(
  self : LevelListDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable_container().on_layout_direction_changed(layout_direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getIntrinsicWidth()>
pub fn LevelListDrawable::intrinsic_width(self : LevelListDrawable) -> Int32 {
  self.as_drawable_container().intrinsic_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getIntrinsicHeight()>
pub fn LevelListDrawable::intrinsic_height(self : LevelListDrawable) -> Int32 {
  self.as_drawable_container().intrinsic_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getMinimumWidth()>
pub fn LevelListDrawable::minimum_width(self : LevelListDrawable) -> Int32 {
  self.as_drawable_container().minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getMinimumHeight()>
pub fn LevelListDrawable::minimum_height(self : LevelListDrawable) -> Int32 {
  self.as_drawable_container().minimum_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] LevelListDrawable::invalidate_drawable(
  self : LevelListDrawable,
  who : T,
) -> Unit {
  self.as_drawable_container().invalidate_drawable(who)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] LevelListDrawable::schedule_drawable(
  self : LevelListDrawable,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_drawable_container().schedule_drawable(who, what, when)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] LevelListDrawable::unschedule_drawable(
  self : LevelListDrawable,
  who : T0,
  what : T1,
) -> Unit {
  self.as_drawable_container().unschedule_drawable(who, what)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setVisible(boolean,%20boolean)>
pub fn LevelListDrawable::set_visible(
  self : LevelListDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable_container().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getOpacity()>
pub fn LevelListDrawable::opacity(self : LevelListDrawable) -> Int32 {
  self.as_drawable_container().opacity()
}

///|
/// Sets the currently displayed drawable by index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#selectDrawable(int)>
pub fn LevelListDrawable::select_drawable(
  self : LevelListDrawable,
  index : Int32,
) -> Bool {
  self.as_drawable_container().select_drawable(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getCurrent()>
pub fn LevelListDrawable::current(self : LevelListDrawable) -> Drawable? {
  self.as_drawable_container().current()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] LevelListDrawable::apply_theme(
  self : LevelListDrawable,
  theme : T,
) -> Unit {
  self.as_drawable_container().apply_theme(theme)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#canApplyTheme()>
pub fn LevelListDrawable::can_apply_theme(self : LevelListDrawable) -> Bool {
  self.as_drawable_container().can_apply_theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getConstantState()>
pub fn LevelListDrawable::constant_state(
  self : LevelListDrawable,
) -> Drawable_ConstantState? {
  self.as_drawable_container().constant_state()
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn LevelListDrawable::set_bounds_int_int_int_int(
  self : LevelListDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] LevelListDrawable::set_bounds(
  self : LevelListDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] LevelListDrawable::copy_bounds_rect(
  self : LevelListDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn LevelListDrawable::copy_bounds(
  self : LevelListDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn LevelListDrawable::bounds(
  self : LevelListDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn LevelListDrawable::dirty_bounds(
  self : LevelListDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn LevelListDrawable::set_changing_configurations(
  self : LevelListDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn LevelListDrawable::set_filter_bitmap(
  self : LevelListDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn LevelListDrawable::is_filter_bitmap(self : LevelListDrawable) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] LevelListDrawable::set_callback(
  self : LevelListDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn LevelListDrawable::callback(
  self : LevelListDrawable,
) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn LevelListDrawable::invalidate_self(self : LevelListDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] LevelListDrawable::schedule_self(
  self : LevelListDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] LevelListDrawable::unschedule_self(
  self : LevelListDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn LevelListDrawable::layout_direction(self : LevelListDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn LevelListDrawable::set_layout_direction(
  self : LevelListDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] LevelListDrawable::set_color_filter_int_mode(
  self : LevelListDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn LevelListDrawable::set_tint(
  self : LevelListDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] LevelListDrawable::set_tint_mode(
  self : LevelListDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Returns the current color filter, or `null` if none set.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getColorFilter()>
pub fn LevelListDrawable::color_filter(
  self : LevelListDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable().color_filter()
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn LevelListDrawable::clear_color_filter(self : LevelListDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn LevelListDrawable::is_projected(
  self : LevelListDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn LevelListDrawable::set_state(
  self : LevelListDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn LevelListDrawable::state(
  self : LevelListDrawable,
) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn LevelListDrawable::set_level(
  self : LevelListDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn LevelListDrawable::level(self : LevelListDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn LevelListDrawable::is_visible(self : LevelListDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn LevelListDrawable::transparent_region(
  self : LevelListDrawable,
) -> @AndroidGraphics.Region? {
  self.as_drawable().transparent_region()
}

///|
/// Inflate this Drawable from an XML resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
] LevelListDrawable::inflate(
  self : LevelListDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
