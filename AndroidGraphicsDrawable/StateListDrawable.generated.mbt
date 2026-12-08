///|
/// Lets you assign a number of graphic images to a single Drawable and swap out the visible item by a string ID value.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable>
/// java: android.graphics.drawable.StateListDrawable
pub struct StateListDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StateListDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StateListDrawable with fn from_jobject(obj) {
  StateListDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for StateListDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/StateListDrawable")
}

///|
pub impl Eq for StateListDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StateListDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StateListDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StateListDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StateListDrawable with Eq::{equal, not_equal}

///|
pub extend StateListDrawable with Hash::{hash_combine, hash}

///|
pub extend StateListDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for StateListDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StateListDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StateListDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsStateListDrawable {
  fn as_state_list_drawable(Self) -> StateListDrawable
}

///|
pub impl IsStateListDrawable for StateListDrawable with fn as_state_list_drawable(
  self,
) {
  self
}

///|
pub extend StateListDrawable with IsStateListDrawable::{as_state_list_drawable}

///|
pub impl IsDrawable for StateListDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend StateListDrawable with IsDrawable::{as_drawable}

///|
pub impl IsDrawable_Callback for StateListDrawable with fn as_drawable_callback(
  self,
) {
  Drawable_Callback::from_jobject(self.0)
}

///|
pub extend StateListDrawable with IsDrawable_Callback::{as_drawable_callback}

///|
pub impl IsDrawableContainer for StateListDrawable with fn as_drawable_container(
  self,
) {
  DrawableContainer::from_jobject(self.0)
}

///|
pub extend StateListDrawable with IsDrawableContainer::{as_drawable_container}

///|
pub impl @JavaLang.IsObject for StateListDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StateListDrawable with @JavaLang.IsObject::{as_object}

///|
let m_state_list_drawable__add_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/StateListDrawable", b"addState", b"([ILandroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Add a new image/string ID to the set of images.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#addState(int[],%20android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] StateListDrawable::add_state(
  self : StateListDrawable,
  state_set : @JniRuntime.JIntArray,
  drawable : T,
) -> Unit {
  m_state_list_drawable__add_state.invoke_void_obj_obj(
    self.0,
    state_set.as_jobject(),
    drawable.as_drawable().as_jobject(),
  )
}

///|
let m_state_list_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/StateListDrawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] StateListDrawable::apply_theme(
  self : StateListDrawable,
  theme : T,
) -> Unit {
  m_state_list_drawable__apply_theme.invoke_void_obj(
    self.0,
    theme.as_resources_theme().as_jobject(),
  )
}

///|
let m_state_list_drawable__find_state_drawable_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/StateListDrawable", b"findStateDrawableIndex", b"([I)I",
  false,
)

///|
/// Gets the index of the drawable with the provided state set.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#findStateDrawableIndex(int[])>
pub fn StateListDrawable::find_state_drawable_index(
  self : StateListDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_state_list_drawable__find_state_drawable_index.invoke_i32_obj(
    self.0,
    state_set.as_jobject(),
  )
  value
}

///|
pub fn StateListDrawable::find_state_drawable_index_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_state_list_drawable__get_state_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/StateListDrawable", b"getStateDrawable", b"(I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Gets the drawable at an index.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#getStateDrawable(int)>
pub fn StateListDrawable::get_state_drawable(
  self : StateListDrawable,
  index : Int32,
) -> Drawable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_state_list_drawable__get_state_drawable.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
pub fn StateListDrawable::get_state_drawable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_state_list_drawable__get_state_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/StateListDrawable", b"getStateSet", b"(I)[I", false,
)

///|
/// Gets the state set at an index.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#getStateSet(int)>
pub fn StateListDrawable::get_state_set(
  self : StateListDrawable,
  index : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_state_list_drawable__get_state_set.invoke_obj_i32(self.0, index)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn StateListDrawable::get_state_set_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_state_list_drawable__has_focus_state_specified : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/StateListDrawable", b"hasFocusStateSpecified", b"()Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#hasFocusStateSpecified()>
pub fn StateListDrawable::has_focus_state_specified(
  self : StateListDrawable,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_state_list_drawable__has_focus_state_specified.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn StateListDrawable::has_focus_state_specified_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_state_list_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/StateListDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] StateListDrawable::inflate_theme(
  self : StateListDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3,
) -> Unit raise @JniRuntime.JniError {
  let args = m_state_list_drawable__inflate_theme.borrow_args(4)
  let held0 = r.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = theme.as_resources_theme().as_jobject()
  args.set_obj(3, held3)
  m_state_list_drawable__inflate_theme.invoke_void(self.0, args)
  m_state_list_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_state_list_drawable__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/StateListDrawable", b"isStateful", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#isStateful()>
pub fn StateListDrawable::is_stateful(self : StateListDrawable) -> Bool {
  let value = m_state_list_drawable__is_stateful.invoke_bool_0(self.0)
  value
}

///|
let m_state_list_drawable__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/StateListDrawable", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#mutate()>
pub fn StateListDrawable::mutate(self : StateListDrawable) -> Drawable? {
  let value = m_state_list_drawable__mutate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_state_list_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/StateListDrawable", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#StateListDrawable()>
pub fn StateListDrawable::new() -> StateListDrawable {
  let made = m_state_list_drawable__new.invoke_new_0()
  match made {
    Some(obj) => StateListDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StateListDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_state_list_drawable__on_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/StateListDrawable", b"onStateChange", b"([I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#onStateChange(int[])>
pub fn StateListDrawable::on_state_change(
  self : StateListDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  let value = m_state_list_drawable__on_state_change.invoke_bool_obj(
    self.0,
    state_set.as_jobject(),
  )
  value
}

///|
let m_state_list_drawable__set_constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/StateListDrawable", b"setConstantState", b"(Landroid/graphics/drawable/DrawableContainer$DrawableContainerState;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#setConstantState(android.graphics.drawable.DrawableContainer.DrawableContainerState)>
pub fn[T : IsDrawableContainer_DrawableContainerState] StateListDrawable::set_constant_state(
  self : StateListDrawable,
  state : T,
) -> Unit {
  m_state_list_drawable__set_constant_state.invoke_void_obj(
    self.0,
    state.as_drawable_container_drawable_container_state().as_jobject(),
  )
}

///|
let m_state_list_drawable__state_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/StateListDrawable", b"getStateCount", b"()I", false,
)

///|
/// Gets the number of states contained in this drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#getStateCount()>
pub fn StateListDrawable::state_count(
  self : StateListDrawable,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_state_list_drawable__state_count.invoke_i32_0(self.0)
  value
}

///|
pub fn StateListDrawable::state_count_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] StateListDrawable::cast(
  obj : T,
) -> StateListDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] StateListDrawable::draw(
  self : StateListDrawable,
  canvas : T,
) -> Unit {
  self.as_drawable_container().draw(canvas)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getChangingConfigurations()>
pub fn StateListDrawable::changing_configurations(
  self : StateListDrawable,
) -> Int32 {
  self.as_drawable_container().changing_configurations()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] StateListDrawable::get_padding(
  self : StateListDrawable,
  padding : T,
) -> Bool {
  self.as_drawable_container().get_padding(padding)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getOpticalInsets()>
pub fn StateListDrawable::optical_insets(
  self : StateListDrawable,
) -> @AndroidGraphics.Insets? raise @JniRuntime.JniError {
  self.as_drawable_container().optical_insets()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] StateListDrawable::get_outline(
  self : StateListDrawable,
  outline : T,
) -> Unit {
  self.as_drawable_container().get_outline(outline)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setAlpha(int)>
pub fn StateListDrawable::set_alpha(
  self : StateListDrawable,
  alpha : Int32,
) -> Unit {
  self.as_drawable_container().set_alpha(alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getAlpha()>
pub fn StateListDrawable::alpha(self : StateListDrawable) -> Int32 {
  self.as_drawable_container().alpha()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setDither(boolean)>
pub fn StateListDrawable::set_dither(
  self : StateListDrawable,
  dither : Bool,
) -> Unit {
  self.as_drawable_container().set_dither(dither)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] StateListDrawable::set_color_filter(
  self : StateListDrawable,
  color_filter : T,
) -> Unit {
  self.as_drawable_container().set_color_filter(color_filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] StateListDrawable::set_tint_list(
  self : StateListDrawable,
  tint : T,
) -> Unit {
  self.as_drawable_container().set_tint_list(tint)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] StateListDrawable::set_tint_blend_mode(
  self : StateListDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable_container().set_tint_blend_mode(blend_mode)
}

///|
/// Change the global fade duration when a new drawable is entering the scene.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setEnterFadeDuration(int)>
pub fn StateListDrawable::set_enter_fade_duration(
  self : StateListDrawable,
  ms : Int32,
) -> Unit {
  self.as_drawable_container().set_enter_fade_duration(ms)
}

///|
/// Change the global fade duration when a new drawable is leaving the scene.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setExitFadeDuration(int)>
pub fn StateListDrawable::set_exit_fade_duration(
  self : StateListDrawable,
  ms : Int32,
) -> Unit {
  self.as_drawable_container().set_exit_fade_duration(ms)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] StateListDrawable::on_bounds_change(
  self : StateListDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable_container().on_bounds_change(bounds)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setAutoMirrored(boolean)>
pub fn StateListDrawable::set_auto_mirrored(
  self : StateListDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_drawable_container().set_auto_mirrored(mirrored)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#isAutoMirrored()>
pub fn StateListDrawable::is_auto_mirrored(self : StateListDrawable) -> Bool {
  self.as_drawable_container().is_auto_mirrored()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#jumpToCurrentState()>
pub fn StateListDrawable::jump_to_current_state(
  self : StateListDrawable,
) -> Unit {
  self.as_drawable_container().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setHotspot(float,%20float)>
pub fn StateListDrawable::set_hotspot(
  self : StateListDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable_container().set_hotspot(x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn StateListDrawable::set_hotspot_bounds(
  self : StateListDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_drawable_container().set_hotspot_bounds(left, top, right, bottom)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] StateListDrawable::get_hotspot_bounds(
  self : StateListDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable_container().get_hotspot_bounds(out_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#onLevelChange(int)>
pub fn StateListDrawable::on_level_change(
  self : StateListDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable_container().on_level_change(level)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#onLayoutDirectionChanged(int)>
pub fn StateListDrawable::on_layout_direction_changed(
  self : StateListDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable_container().on_layout_direction_changed(layout_direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getIntrinsicWidth()>
pub fn StateListDrawable::intrinsic_width(self : StateListDrawable) -> Int32 {
  self.as_drawable_container().intrinsic_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getIntrinsicHeight()>
pub fn StateListDrawable::intrinsic_height(self : StateListDrawable) -> Int32 {
  self.as_drawable_container().intrinsic_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getMinimumWidth()>
pub fn StateListDrawable::minimum_width(self : StateListDrawable) -> Int32 {
  self.as_drawable_container().minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getMinimumHeight()>
pub fn StateListDrawable::minimum_height(self : StateListDrawable) -> Int32 {
  self.as_drawable_container().minimum_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] StateListDrawable::invalidate_drawable(
  self : StateListDrawable,
  who : T,
) -> Unit {
  self.as_drawable_container().invalidate_drawable(who)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] StateListDrawable::schedule_drawable(
  self : StateListDrawable,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_drawable_container().schedule_drawable(who, what, when)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] StateListDrawable::unschedule_drawable(
  self : StateListDrawable,
  who : T0,
  what : T1,
) -> Unit {
  self.as_drawable_container().unschedule_drawable(who, what)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setVisible(boolean,%20boolean)>
pub fn StateListDrawable::set_visible(
  self : StateListDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  self.as_drawable_container().set_visible(visible, restart)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getOpacity()>
pub fn StateListDrawable::opacity(self : StateListDrawable) -> Int32 {
  self.as_drawable_container().opacity()
}

///|
/// Sets the currently displayed drawable by index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#selectDrawable(int)>
pub fn StateListDrawable::select_drawable(
  self : StateListDrawable,
  index : Int32,
) -> Bool {
  self.as_drawable_container().select_drawable(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getCurrent()>
pub fn StateListDrawable::current(self : StateListDrawable) -> Drawable? {
  self.as_drawable_container().current()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#canApplyTheme()>
pub fn StateListDrawable::can_apply_theme(self : StateListDrawable) -> Bool {
  self.as_drawable_container().can_apply_theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getConstantState()>
pub fn StateListDrawable::constant_state(
  self : StateListDrawable,
) -> Drawable_ConstantState? {
  self.as_drawable_container().constant_state()
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn StateListDrawable::set_bounds_int_int_int_int(
  self : StateListDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] StateListDrawable::set_bounds(
  self : StateListDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] StateListDrawable::copy_bounds_rect(
  self : StateListDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn StateListDrawable::copy_bounds(
  self : StateListDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn StateListDrawable::bounds(
  self : StateListDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn StateListDrawable::dirty_bounds(
  self : StateListDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn StateListDrawable::set_changing_configurations(
  self : StateListDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn StateListDrawable::set_filter_bitmap(
  self : StateListDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn StateListDrawable::is_filter_bitmap(self : StateListDrawable) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] StateListDrawable::set_callback(
  self : StateListDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn StateListDrawable::callback(
  self : StateListDrawable,
) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn StateListDrawable::invalidate_self(self : StateListDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] StateListDrawable::schedule_self(
  self : StateListDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] StateListDrawable::unschedule_self(
  self : StateListDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn StateListDrawable::layout_direction(self : StateListDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn StateListDrawable::set_layout_direction(
  self : StateListDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] StateListDrawable::set_color_filter_int_mode(
  self : StateListDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn StateListDrawable::set_tint(
  self : StateListDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] StateListDrawable::set_tint_mode(
  self : StateListDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Returns the current color filter, or `null` if none set.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getColorFilter()>
pub fn StateListDrawable::color_filter(
  self : StateListDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable().color_filter()
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn StateListDrawable::clear_color_filter(self : StateListDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn StateListDrawable::is_projected(
  self : StateListDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn StateListDrawable::set_state(
  self : StateListDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn StateListDrawable::state(
  self : StateListDrawable,
) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn StateListDrawable::set_level(
  self : StateListDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn StateListDrawable::level(self : StateListDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn StateListDrawable::is_visible(self : StateListDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn StateListDrawable::transparent_region(
  self : StateListDrawable,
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
] StateListDrawable::inflate(
  self : StateListDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
