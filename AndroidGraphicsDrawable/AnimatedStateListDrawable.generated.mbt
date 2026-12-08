///|
/// Drawable containing a set of Drawable keyframes where the currently displayed keyframe is chosen based on the current state set.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedStateListDrawable>
/// java: android.graphics.drawable.AnimatedStateListDrawable
pub struct AnimatedStateListDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimatedStateListDrawable with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimatedStateListDrawable with fn from_jobject(
  obj,
) {
  AnimatedStateListDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimatedStateListDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/AnimatedStateListDrawable")
}

///|
pub impl Eq for AnimatedStateListDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnimatedStateListDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimatedStateListDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimatedStateListDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimatedStateListDrawable with Eq::{equal, not_equal}

///|
pub extend AnimatedStateListDrawable with Hash::{hash_combine, hash}

///|
pub extend AnimatedStateListDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for AnimatedStateListDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AnimatedStateListDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimatedStateListDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimatedStateListDrawable {
  fn as_animated_state_list_drawable(Self) -> AnimatedStateListDrawable
}

///|
pub impl IsAnimatedStateListDrawable for AnimatedStateListDrawable with fn as_animated_state_list_drawable(
  self,
) {
  self
}

///|
pub extend AnimatedStateListDrawable with IsAnimatedStateListDrawable::{
  as_animated_state_list_drawable,
}

///|
pub impl IsDrawable for AnimatedStateListDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend AnimatedStateListDrawable with IsDrawable::{as_drawable}

///|
pub impl IsDrawable_Callback for AnimatedStateListDrawable with fn as_drawable_callback(
  self,
) {
  Drawable_Callback::from_jobject(self.0)
}

///|
pub extend AnimatedStateListDrawable with IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl IsDrawableContainer for AnimatedStateListDrawable with fn as_drawable_container(
  self,
) {
  DrawableContainer::from_jobject(self.0)
}

///|
pub extend AnimatedStateListDrawable with IsDrawableContainer::{
  as_drawable_container,
}

///|
pub impl IsStateListDrawable for AnimatedStateListDrawable with fn as_state_list_drawable(
  self,
) {
  StateListDrawable::from_jobject(self.0)
}

///|
pub extend AnimatedStateListDrawable with IsStateListDrawable::{
  as_state_list_drawable,
}

///|
pub impl @JavaLang.IsObject for AnimatedStateListDrawable with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimatedStateListDrawable with @JavaLang.IsObject::{as_object}

///|
let m_animated_state_list_drawable__add_state_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedStateListDrawable", b"addState", b"([ILandroid/graphics/drawable/Drawable;I)V",
  false,
)

///|
/// Add a new drawable to the set of keyframes.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedStateListDrawable#addState(int[],%20android.graphics.drawable.Drawable,%20int)>
pub fn[T : IsDrawable] AnimatedStateListDrawable::add_state_int(
  self : AnimatedStateListDrawable,
  state_set : @JniRuntime.JIntArray,
  drawable : T,
  id : Int32,
) -> Unit {
  let args = m_animated_state_list_drawable__add_state_int.borrow_args(3)
  let held0 = state_set.as_jobject()
  args.set_obj(0, held0)
  let held1 = drawable.as_drawable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, id)
  m_animated_state_list_drawable__add_state_int.invoke_void(self.0, args)
  m_animated_state_list_drawable__add_state_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_animated_state_list_drawable__add_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedStateListDrawable", b"addTransition", b"(IILandroid/graphics/drawable/Drawable;Z)V",
  false,
)

///|
/// Adds a new transition between keyframes.
/// signature: <T:Landroid/graphics/drawable/Drawable;:Landroid/graphics/drawable/Animatable;>(IITT;Z)V
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedStateListDrawable#addTransition(int,%20int,%20android.graphics.drawable.Drawable,%20boolean)>
pub fn[T : @JniRuntime.JavaObject] AnimatedStateListDrawable::add_transition(
  self : AnimatedStateListDrawable,
  from_id : Int32,
  to_id : Int32,
  transition : T,
  reversible : Bool,
) -> Unit {
  let args = m_animated_state_list_drawable__add_transition.borrow_args(4)
  args.set_i32(0, from_id)
  args.set_i32(1, to_id)
  let held2 = transition.as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, reversible)
  m_animated_state_list_drawable__add_transition.invoke_void(self.0, args)
  m_animated_state_list_drawable__add_transition.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_animated_state_list_drawable__apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedStateListDrawable", b"applyTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedStateListDrawable#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] AnimatedStateListDrawable::apply_theme(
  self : AnimatedStateListDrawable,
  theme : T?,
) -> Unit {
  let held0 = match theme {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources_theme().as_jobject()
  }
  m_animated_state_list_drawable__apply_theme.invoke_void_obj(self.0, held0)
}

///|
let m_animated_state_list_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedStateListDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedStateListDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] AnimatedStateListDrawable::inflate_theme(
  self : AnimatedStateListDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_animated_state_list_drawable__inflate_theme.borrow_args(4)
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
  m_animated_state_list_drawable__inflate_theme.invoke_void(self.0, args)
  m_animated_state_list_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_animated_state_list_drawable__is_stateful : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedStateListDrawable", b"isStateful", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedStateListDrawable#isStateful()>
pub fn AnimatedStateListDrawable::is_stateful(
  self : AnimatedStateListDrawable,
) -> Bool {
  let value = m_animated_state_list_drawable__is_stateful.invoke_bool_0(self.0)
  value
}

///|
let m_animated_state_list_drawable__jump_to_current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedStateListDrawable", b"jumpToCurrentState",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedStateListDrawable#jumpToCurrentState()>
pub fn AnimatedStateListDrawable::jump_to_current_state(
  self : AnimatedStateListDrawable,
) -> Unit {
  m_animated_state_list_drawable__jump_to_current_state.invoke_void_0(self.0)
}

///|
let m_animated_state_list_drawable__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedStateListDrawable", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedStateListDrawable#mutate()>
pub fn AnimatedStateListDrawable::mutate(
  self : AnimatedStateListDrawable,
) -> Drawable? {
  let value = m_animated_state_list_drawable__mutate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_animated_state_list_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedStateListDrawable", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedStateListDrawable#AnimatedStateListDrawable()>
pub fn AnimatedStateListDrawable::new() -> AnimatedStateListDrawable {
  let made = m_animated_state_list_drawable__new.invoke_new_0()
  match made {
    Some(obj) => AnimatedStateListDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnimatedStateListDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_animated_state_list_drawable__on_state_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedStateListDrawable", b"onStateChange", b"([I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedStateListDrawable#onStateChange(int[])>
pub fn AnimatedStateListDrawable::on_state_change(
  self : AnimatedStateListDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  let value = m_animated_state_list_drawable__on_state_change.invoke_bool_obj(
    self.0,
    state_set.as_jobject(),
  )
  value
}

///|
let m_animated_state_list_drawable__set_constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedStateListDrawable", b"setConstantState", b"(Landroid/graphics/drawable/DrawableContainer$DrawableContainerState;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedStateListDrawable#setConstantState(android.graphics.drawable.DrawableContainer.DrawableContainerState)>
pub fn[T : IsDrawableContainer_DrawableContainerState] AnimatedStateListDrawable::set_constant_state(
  self : AnimatedStateListDrawable,
  state : T,
) -> Unit {
  m_animated_state_list_drawable__set_constant_state.invoke_void_obj(
    self.0,
    state.as_drawable_container_drawable_container_state().as_jobject(),
  )
}

///|
let m_animated_state_list_drawable__set_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimatedStateListDrawable", b"setVisible", b"(ZZ)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimatedStateListDrawable#setVisible(boolean,%20boolean)>
pub fn AnimatedStateListDrawable::set_visible(
  self : AnimatedStateListDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  let args = m_animated_state_list_drawable__set_visible.borrow_args(2)
  args.set_bool(0, visible)
  args.set_bool(1, restart)
  let value = m_animated_state_list_drawable__set_visible.invoke_bool(
    self.0,
    args,
  )
  m_animated_state_list_drawable__set_visible.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimatedStateListDrawable::cast(
  obj : T,
) -> AnimatedStateListDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Add a new image/string ID to the set of images.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#addState(int[],%20android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] AnimatedStateListDrawable::add_state(
  self : AnimatedStateListDrawable,
  state_set : @JniRuntime.JIntArray,
  drawable : T,
) -> Unit {
  self.as_state_list_drawable().add_state(state_set, drawable)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#hasFocusStateSpecified()>
pub fn AnimatedStateListDrawable::has_focus_state_specified(
  self : AnimatedStateListDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_state_list_drawable().has_focus_state_specified()
}

///|
/// Gets the number of states contained in this drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#getStateCount()>
pub fn AnimatedStateListDrawable::state_count(
  self : AnimatedStateListDrawable,
) -> Int32 raise @JniRuntime.JniError {
  self.as_state_list_drawable().state_count()
}

///|
/// Gets the state set at an index.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#getStateSet(int)>
pub fn AnimatedStateListDrawable::get_state_set(
  self : AnimatedStateListDrawable,
  index : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_state_list_drawable().get_state_set(index)
}

///|
/// Gets the drawable at an index.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#getStateDrawable(int)>
pub fn AnimatedStateListDrawable::get_state_drawable(
  self : AnimatedStateListDrawable,
  index : Int32,
) -> Drawable? raise @JniRuntime.JniError {
  self.as_state_list_drawable().get_state_drawable(index)
}

///|
/// Gets the index of the drawable with the provided state set.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/StateListDrawable#findStateDrawableIndex(int[])>
pub fn AnimatedStateListDrawable::find_state_drawable_index(
  self : AnimatedStateListDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_state_list_drawable().find_state_drawable_index(state_set)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] AnimatedStateListDrawable::draw(
  self : AnimatedStateListDrawable,
  canvas : T,
) -> Unit {
  self.as_drawable_container().draw(canvas)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getChangingConfigurations()>
pub fn AnimatedStateListDrawable::changing_configurations(
  self : AnimatedStateListDrawable,
) -> Int32 {
  self.as_drawable_container().changing_configurations()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AnimatedStateListDrawable::get_padding(
  self : AnimatedStateListDrawable,
  padding : T,
) -> Bool {
  self.as_drawable_container().get_padding(padding)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getOpticalInsets()>
pub fn AnimatedStateListDrawable::optical_insets(
  self : AnimatedStateListDrawable,
) -> @AndroidGraphics.Insets? raise @JniRuntime.JniError {
  self.as_drawable_container().optical_insets()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] AnimatedStateListDrawable::get_outline(
  self : AnimatedStateListDrawable,
  outline : T,
) -> Unit {
  self.as_drawable_container().get_outline(outline)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setAlpha(int)>
pub fn AnimatedStateListDrawable::set_alpha(
  self : AnimatedStateListDrawable,
  alpha : Int32,
) -> Unit {
  self.as_drawable_container().set_alpha(alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getAlpha()>
pub fn AnimatedStateListDrawable::alpha(
  self : AnimatedStateListDrawable,
) -> Int32 {
  self.as_drawable_container().alpha()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setDither(boolean)>
pub fn AnimatedStateListDrawable::set_dither(
  self : AnimatedStateListDrawable,
  dither : Bool,
) -> Unit {
  self.as_drawable_container().set_dither(dither)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] AnimatedStateListDrawable::set_color_filter(
  self : AnimatedStateListDrawable,
  color_filter : T,
) -> Unit {
  self.as_drawable_container().set_color_filter(color_filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] AnimatedStateListDrawable::set_tint_list(
  self : AnimatedStateListDrawable,
  tint : T,
) -> Unit {
  self.as_drawable_container().set_tint_list(tint)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] AnimatedStateListDrawable::set_tint_blend_mode(
  self : AnimatedStateListDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable_container().set_tint_blend_mode(blend_mode)
}

///|
/// Change the global fade duration when a new drawable is entering the scene.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setEnterFadeDuration(int)>
pub fn AnimatedStateListDrawable::set_enter_fade_duration(
  self : AnimatedStateListDrawable,
  ms : Int32,
) -> Unit {
  self.as_drawable_container().set_enter_fade_duration(ms)
}

///|
/// Change the global fade duration when a new drawable is leaving the scene.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setExitFadeDuration(int)>
pub fn AnimatedStateListDrawable::set_exit_fade_duration(
  self : AnimatedStateListDrawable,
  ms : Int32,
) -> Unit {
  self.as_drawable_container().set_exit_fade_duration(ms)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AnimatedStateListDrawable::on_bounds_change(
  self : AnimatedStateListDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable_container().on_bounds_change(bounds)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setAutoMirrored(boolean)>
pub fn AnimatedStateListDrawable::set_auto_mirrored(
  self : AnimatedStateListDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_drawable_container().set_auto_mirrored(mirrored)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#isAutoMirrored()>
pub fn AnimatedStateListDrawable::is_auto_mirrored(
  self : AnimatedStateListDrawable,
) -> Bool {
  self.as_drawable_container().is_auto_mirrored()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setHotspot(float,%20float)>
pub fn AnimatedStateListDrawable::set_hotspot(
  self : AnimatedStateListDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable_container().set_hotspot(x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn AnimatedStateListDrawable::set_hotspot_bounds(
  self : AnimatedStateListDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_drawable_container().set_hotspot_bounds(left, top, right, bottom)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AnimatedStateListDrawable::get_hotspot_bounds(
  self : AnimatedStateListDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable_container().get_hotspot_bounds(out_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#onLevelChange(int)>
pub fn AnimatedStateListDrawable::on_level_change(
  self : AnimatedStateListDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable_container().on_level_change(level)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#onLayoutDirectionChanged(int)>
pub fn AnimatedStateListDrawable::on_layout_direction_changed(
  self : AnimatedStateListDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable_container().on_layout_direction_changed(layout_direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getIntrinsicWidth()>
pub fn AnimatedStateListDrawable::intrinsic_width(
  self : AnimatedStateListDrawable,
) -> Int32 {
  self.as_drawable_container().intrinsic_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getIntrinsicHeight()>
pub fn AnimatedStateListDrawable::intrinsic_height(
  self : AnimatedStateListDrawable,
) -> Int32 {
  self.as_drawable_container().intrinsic_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getMinimumWidth()>
pub fn AnimatedStateListDrawable::minimum_width(
  self : AnimatedStateListDrawable,
) -> Int32 {
  self.as_drawable_container().minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getMinimumHeight()>
pub fn AnimatedStateListDrawable::minimum_height(
  self : AnimatedStateListDrawable,
) -> Int32 {
  self.as_drawable_container().minimum_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] AnimatedStateListDrawable::invalidate_drawable(
  self : AnimatedStateListDrawable,
  who : T,
) -> Unit {
  self.as_drawable_container().invalidate_drawable(who)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] AnimatedStateListDrawable::schedule_drawable(
  self : AnimatedStateListDrawable,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_drawable_container().schedule_drawable(who, what, when)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] AnimatedStateListDrawable::unschedule_drawable(
  self : AnimatedStateListDrawable,
  who : T0,
  what : T1,
) -> Unit {
  self.as_drawable_container().unschedule_drawable(who, what)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getOpacity()>
pub fn AnimatedStateListDrawable::opacity(
  self : AnimatedStateListDrawable,
) -> Int32 {
  self.as_drawable_container().opacity()
}

///|
/// Sets the currently displayed drawable by index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#selectDrawable(int)>
pub fn AnimatedStateListDrawable::select_drawable(
  self : AnimatedStateListDrawable,
  index : Int32,
) -> Bool {
  self.as_drawable_container().select_drawable(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getCurrent()>
pub fn AnimatedStateListDrawable::current(
  self : AnimatedStateListDrawable,
) -> Drawable? {
  self.as_drawable_container().current()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#canApplyTheme()>
pub fn AnimatedStateListDrawable::can_apply_theme(
  self : AnimatedStateListDrawable,
) -> Bool {
  self.as_drawable_container().can_apply_theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getConstantState()>
pub fn AnimatedStateListDrawable::constant_state(
  self : AnimatedStateListDrawable,
) -> Drawable_ConstantState? {
  self.as_drawable_container().constant_state()
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn AnimatedStateListDrawable::set_bounds_int_int_int_int(
  self : AnimatedStateListDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] AnimatedStateListDrawable::set_bounds(
  self : AnimatedStateListDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AnimatedStateListDrawable::copy_bounds_rect(
  self : AnimatedStateListDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn AnimatedStateListDrawable::copy_bounds(
  self : AnimatedStateListDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn AnimatedStateListDrawable::bounds(
  self : AnimatedStateListDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn AnimatedStateListDrawable::dirty_bounds(
  self : AnimatedStateListDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn AnimatedStateListDrawable::set_changing_configurations(
  self : AnimatedStateListDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn AnimatedStateListDrawable::set_filter_bitmap(
  self : AnimatedStateListDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn AnimatedStateListDrawable::is_filter_bitmap(
  self : AnimatedStateListDrawable,
) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] AnimatedStateListDrawable::set_callback(
  self : AnimatedStateListDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn AnimatedStateListDrawable::callback(
  self : AnimatedStateListDrawable,
) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn AnimatedStateListDrawable::invalidate_self(
  self : AnimatedStateListDrawable,
) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] AnimatedStateListDrawable::schedule_self(
  self : AnimatedStateListDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Use the current `Callback` implementation to have this Drawable unscheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AnimatedStateListDrawable::unschedule_self(
  self : AnimatedStateListDrawable,
  what : T,
) -> Unit {
  self.as_drawable().unschedule_self(what)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn AnimatedStateListDrawable::layout_direction(
  self : AnimatedStateListDrawable,
) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn AnimatedStateListDrawable::set_layout_direction(
  self : AnimatedStateListDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] AnimatedStateListDrawable::set_color_filter_int_mode(
  self : AnimatedStateListDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn AnimatedStateListDrawable::set_tint(
  self : AnimatedStateListDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] AnimatedStateListDrawable::set_tint_mode(
  self : AnimatedStateListDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Returns the current color filter, or `null` if none set.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getColorFilter()>
pub fn AnimatedStateListDrawable::color_filter(
  self : AnimatedStateListDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable().color_filter()
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn AnimatedStateListDrawable::clear_color_filter(
  self : AnimatedStateListDrawable,
) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn AnimatedStateListDrawable::is_projected(
  self : AnimatedStateListDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn AnimatedStateListDrawable::set_state(
  self : AnimatedStateListDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn AnimatedStateListDrawable::state(
  self : AnimatedStateListDrawable,
) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn AnimatedStateListDrawable::set_level(
  self : AnimatedStateListDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn AnimatedStateListDrawable::level(
  self : AnimatedStateListDrawable,
) -> Int32 {
  self.as_drawable().level()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn AnimatedStateListDrawable::is_visible(
  self : AnimatedStateListDrawable,
) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn AnimatedStateListDrawable::transparent_region(
  self : AnimatedStateListDrawable,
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
] AnimatedStateListDrawable::inflate(
  self : AnimatedStateListDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
