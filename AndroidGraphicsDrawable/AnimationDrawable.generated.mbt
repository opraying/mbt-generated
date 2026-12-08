///|
/// An object used to create frame-by-frame animations, defined by a series of Drawable objects, which can be used as a View object's background.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimationDrawable>
/// java: android.graphics.drawable.AnimationDrawable
pub struct AnimationDrawable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationDrawable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationDrawable with fn from_jobject(obj) {
  AnimationDrawable(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationDrawable with fn static_class_name() {
  Some(b"android/graphics/drawable/AnimationDrawable")
}

///|
pub impl Eq for AnimationDrawable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationDrawable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationDrawable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationDrawable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationDrawable with Eq::{equal, not_equal}

///|
pub extend AnimationDrawable with Hash::{hash_combine, hash}

///|
pub extend AnimationDrawable with Show::{output, to_string}

///|
pub impl @debug.Debug for AnimationDrawable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AnimationDrawable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationDrawable with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimationDrawable {
  fn as_animation_drawable(Self) -> AnimationDrawable
}

///|
pub impl IsAnimationDrawable for AnimationDrawable with fn as_animation_drawable(
  self,
) {
  self
}

///|
pub extend AnimationDrawable with IsAnimationDrawable::{as_animation_drawable}

///|
pub impl IsAnimatable for AnimationDrawable with fn as_animatable(self) {
  Animatable::from_jobject(self.0)
}

///|
pub extend AnimationDrawable with IsAnimatable::{as_animatable}

///|
pub impl IsDrawable for AnimationDrawable with fn as_drawable(self) {
  Drawable::from_jobject(self.0)
}

///|
pub extend AnimationDrawable with IsDrawable::{as_drawable}

///|
pub impl IsDrawable_Callback for AnimationDrawable with fn as_drawable_callback(
  self,
) {
  Drawable_Callback::from_jobject(self.0)
}

///|
pub extend AnimationDrawable with IsDrawable_Callback::{as_drawable_callback}

///|
pub impl IsDrawableContainer for AnimationDrawable with fn as_drawable_container(
  self,
) {
  DrawableContainer::from_jobject(self.0)
}

///|
pub extend AnimationDrawable with IsDrawableContainer::{as_drawable_container}

///|
pub impl @JavaLang.IsObject for AnimationDrawable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimationDrawable with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for AnimationDrawable with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.0)
}

///|
pub extend AnimationDrawable with @JavaLang.IsRunnable::{as_runnable}

///|
let m_animation_drawable__add_frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimationDrawable", b"addFrame", b"(Landroid/graphics/drawable/Drawable;I)V",
  false,
)

///|
/// Adds a frame to the animation
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimationDrawable#addFrame(android.graphics.drawable.Drawable,%20int)>
pub fn[T : IsDrawable] AnimationDrawable::add_frame(
  self : AnimationDrawable,
  frame : T,
  duration : Int32,
) -> Unit {
  m_animation_drawable__add_frame.invoke_void_obj_i32(
    self.0,
    frame.as_drawable().as_jobject(),
    duration,
  )
}

///|
let m_animation_drawable__get_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimationDrawable", b"getDuration", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimationDrawable#getDuration(int)>
pub fn AnimationDrawable::get_duration(
  self : AnimationDrawable,
  i : Int32,
) -> Int32 {
  let value = m_animation_drawable__get_duration.invoke_i32_i32(self.0, i)
  value
}

///|
let m_animation_drawable__get_frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimationDrawable", b"getFrame", b"(I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimationDrawable#getFrame(int)>
pub fn AnimationDrawable::get_frame(
  self : AnimationDrawable,
  index : Int32,
) -> Drawable? {
  let value = m_animation_drawable__get_frame.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_animation_drawable__inflate_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimationDrawable", b"inflate", b"(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimationDrawable#inflate(android.content.res.Resources,%20org.xmlpull.v1.XmlPullParser,%20android.util.AttributeSet,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @OrgXmlpullV1.IsXmlPullParser,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsResources_Theme,
] AnimationDrawable::inflate_theme(
  self : AnimationDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
  theme : T3,
) -> Unit raise @JniRuntime.JniError {
  let args = m_animation_drawable__inflate_theme.borrow_args(4)
  let held0 = r.as_resources().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = theme.as_resources_theme().as_jobject()
  args.set_obj(3, held3)
  m_animation_drawable__inflate_theme.invoke_void(self.0, args)
  m_animation_drawable__inflate_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_animation_drawable__is_one_shot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimationDrawable", b"isOneShot", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimationDrawable#isOneShot()>
pub fn AnimationDrawable::is_one_shot(self : AnimationDrawable) -> Bool {
  let value = m_animation_drawable__is_one_shot.invoke_bool_0(self.0)
  value
}

///|
let m_animation_drawable__is_running : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimationDrawable", b"isRunning", b"()Z", false,
)

///|
/// Indicates whether the animation is currently running or not.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimationDrawable#isRunning()>
pub fn AnimationDrawable::is_running(self : AnimationDrawable) -> Bool {
  let value = m_animation_drawable__is_running.invoke_bool_0(self.0)
  value
}

///|
let m_animation_drawable__mutate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimationDrawable", b"mutate", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimationDrawable#mutate()>
pub fn AnimationDrawable::mutate(self : AnimationDrawable) -> Drawable {
  let value = m_animation_drawable__mutate.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Drawable::from_jobject(obj)
  }
}

///|
let m_animation_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimationDrawable", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimationDrawable#AnimationDrawable()>
pub fn AnimationDrawable::new() -> AnimationDrawable {
  let made = m_animation_drawable__new.invoke_new_0()
  match made {
    Some(obj) => AnimationDrawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnimationDrawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_animation_drawable__number_of_frames : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimationDrawable", b"getNumberOfFrames", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimationDrawable#getNumberOfFrames()>
pub fn AnimationDrawable::number_of_frames(self : AnimationDrawable) -> Int32 {
  let value = m_animation_drawable__number_of_frames.invoke_i32_0(self.0)
  value
}

///|
let m_animation_drawable__run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimationDrawable", b"run", b"()V", false,
)

///|
/// This method exists for implementation purpose only and should not be called directly.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimationDrawable#run()>
pub fn AnimationDrawable::run(self : AnimationDrawable) -> Unit {
  m_animation_drawable__run.invoke_void_0(self.0)
}

///|
let m_animation_drawable__set_constant_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimationDrawable", b"setConstantState", b"(Landroid/graphics/drawable/DrawableContainer$DrawableContainerState;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimationDrawable#setConstantState(android.graphics.drawable.DrawableContainer.DrawableContainerState)>
pub fn[T : IsDrawableContainer_DrawableContainerState] AnimationDrawable::set_constant_state(
  self : AnimationDrawable,
  state : T,
) -> Unit {
  m_animation_drawable__set_constant_state.invoke_void_obj(
    self.0,
    state.as_drawable_container_drawable_container_state().as_jobject(),
  )
}

///|
let m_animation_drawable__set_one_shot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimationDrawable", b"setOneShot", b"(Z)V", false,
)

///|
/// Sets whether the animation should play once or repeat.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimationDrawable#setOneShot(boolean)>
pub fn AnimationDrawable::set_one_shot(
  self : AnimationDrawable,
  one_shot : Bool,
) -> Unit {
  m_animation_drawable__set_one_shot.invoke_void_bool(self.0, one_shot)
}

///|
let m_animation_drawable__set_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimationDrawable", b"setVisible", b"(ZZ)Z", false,
)

///|
/// Sets whether this AnimationDrawable is visible.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimationDrawable#setVisible(boolean,%20boolean)>
pub fn AnimationDrawable::set_visible(
  self : AnimationDrawable,
  visible : Bool,
  restart : Bool,
) -> Bool {
  let args = m_animation_drawable__set_visible.borrow_args(2)
  args.set_bool(0, visible)
  args.set_bool(1, restart)
  let value = m_animation_drawable__set_visible.invoke_bool(self.0, args)
  m_animation_drawable__set_visible.release_args()
  value
}

///|
let m_animation_drawable__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimationDrawable", b"start", b"()V", false,
)

///|
/// Starts the animation from the first frame, looping if necessary.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimationDrawable#start()>
pub fn AnimationDrawable::start(self : AnimationDrawable) -> Unit {
  m_animation_drawable__start.invoke_void_0(self.0)
}

///|
let m_animation_drawable__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimationDrawable", b"stop", b"()V", false,
)

///|
/// Stops the animation at the current frame.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimationDrawable#stop()>
pub fn AnimationDrawable::stop(self : AnimationDrawable) -> Unit {
  m_animation_drawable__stop.invoke_void_0(self.0)
}

///|
let m_animation_drawable__unschedule_self : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/AnimationDrawable", b"unscheduleSelf", b"(Ljava/lang/Runnable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/AnimationDrawable#unscheduleSelf(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AnimationDrawable::unschedule_self(
  self : AnimationDrawable,
  what : T,
) -> Unit {
  m_animation_drawable__unschedule_self.invoke_void_obj(
    self.0,
    what.as_runnable().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimationDrawable::cast(
  obj : T,
) -> AnimationDrawable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] AnimationDrawable::draw(
  self : AnimationDrawable,
  canvas : T,
) -> Unit {
  self.as_drawable_container().draw(canvas)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getChangingConfigurations()>
pub fn AnimationDrawable::changing_configurations(
  self : AnimationDrawable,
) -> Int32 {
  self.as_drawable_container().changing_configurations()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getPadding(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AnimationDrawable::get_padding(
  self : AnimationDrawable,
  padding : T,
) -> Bool {
  self.as_drawable_container().get_padding(padding)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getOpticalInsets()>
pub fn AnimationDrawable::optical_insets(
  self : AnimationDrawable,
) -> @AndroidGraphics.Insets? raise @JniRuntime.JniError {
  self.as_drawable_container().optical_insets()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getOutline(android.graphics.Outline)>
pub fn[T : @AndroidGraphics.IsOutline] AnimationDrawable::get_outline(
  self : AnimationDrawable,
  outline : T,
) -> Unit {
  self.as_drawable_container().get_outline(outline)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setAlpha(int)>
pub fn AnimationDrawable::set_alpha(
  self : AnimationDrawable,
  alpha : Int32,
) -> Unit {
  self.as_drawable_container().set_alpha(alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getAlpha()>
pub fn AnimationDrawable::alpha(self : AnimationDrawable) -> Int32 {
  self.as_drawable_container().alpha()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setDither(boolean)>
pub fn AnimationDrawable::set_dither(
  self : AnimationDrawable,
  dither : Bool,
) -> Unit {
  self.as_drawable_container().set_dither(dither)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] AnimationDrawable::set_color_filter(
  self : AnimationDrawable,
  color_filter : T,
) -> Unit {
  self.as_drawable_container().set_color_filter(color_filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] AnimationDrawable::set_tint_list(
  self : AnimationDrawable,
  tint : T,
) -> Unit {
  self.as_drawable_container().set_tint_list(tint)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] AnimationDrawable::set_tint_blend_mode(
  self : AnimationDrawable,
  blend_mode : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable_container().set_tint_blend_mode(blend_mode)
}

///|
/// Change the global fade duration when a new drawable is entering the scene.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setEnterFadeDuration(int)>
pub fn AnimationDrawable::set_enter_fade_duration(
  self : AnimationDrawable,
  ms : Int32,
) -> Unit {
  self.as_drawable_container().set_enter_fade_duration(ms)
}

///|
/// Change the global fade duration when a new drawable is leaving the scene.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setExitFadeDuration(int)>
pub fn AnimationDrawable::set_exit_fade_duration(
  self : AnimationDrawable,
  ms : Int32,
) -> Unit {
  self.as_drawable_container().set_exit_fade_duration(ms)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#onBoundsChange(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AnimationDrawable::on_bounds_change(
  self : AnimationDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable_container().on_bounds_change(bounds)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#isStateful()>
pub fn AnimationDrawable::is_stateful(self : AnimationDrawable) -> Bool {
  self.as_drawable_container().is_stateful()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#hasFocusStateSpecified()>
pub fn AnimationDrawable::has_focus_state_specified(
  self : AnimationDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable_container().has_focus_state_specified()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setAutoMirrored(boolean)>
pub fn AnimationDrawable::set_auto_mirrored(
  self : AnimationDrawable,
  mirrored : Bool,
) -> Unit {
  self.as_drawable_container().set_auto_mirrored(mirrored)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#isAutoMirrored()>
pub fn AnimationDrawable::is_auto_mirrored(self : AnimationDrawable) -> Bool {
  self.as_drawable_container().is_auto_mirrored()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#jumpToCurrentState()>
pub fn AnimationDrawable::jump_to_current_state(
  self : AnimationDrawable,
) -> Unit {
  self.as_drawable_container().jump_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setHotspot(float,%20float)>
pub fn AnimationDrawable::set_hotspot(
  self : AnimationDrawable,
  x : Float,
  y : Float,
) -> Unit {
  self.as_drawable_container().set_hotspot(x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#setHotspotBounds(int,%20int,%20int,%20int)>
pub fn AnimationDrawable::set_hotspot_bounds(
  self : AnimationDrawable,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_drawable_container().set_hotspot_bounds(left, top, right, bottom)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getHotspotBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AnimationDrawable::get_hotspot_bounds(
  self : AnimationDrawable,
  out_rect : T,
) -> Unit {
  self.as_drawable_container().get_hotspot_bounds(out_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#onStateChange(int[])>
pub fn AnimationDrawable::on_state_change(
  self : AnimationDrawable,
  state : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable_container().on_state_change(state)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#onLevelChange(int)>
pub fn AnimationDrawable::on_level_change(
  self : AnimationDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable_container().on_level_change(level)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#onLayoutDirectionChanged(int)>
pub fn AnimationDrawable::on_layout_direction_changed(
  self : AnimationDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable_container().on_layout_direction_changed(layout_direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getIntrinsicWidth()>
pub fn AnimationDrawable::intrinsic_width(self : AnimationDrawable) -> Int32 {
  self.as_drawable_container().intrinsic_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getIntrinsicHeight()>
pub fn AnimationDrawable::intrinsic_height(self : AnimationDrawable) -> Int32 {
  self.as_drawable_container().intrinsic_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getMinimumWidth()>
pub fn AnimationDrawable::minimum_width(self : AnimationDrawable) -> Int32 {
  self.as_drawable_container().minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getMinimumHeight()>
pub fn AnimationDrawable::minimum_height(self : AnimationDrawable) -> Int32 {
  self.as_drawable_container().minimum_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] AnimationDrawable::invalidate_drawable(
  self : AnimationDrawable,
  who : T,
) -> Unit {
  self.as_drawable_container().invalidate_drawable(who)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] AnimationDrawable::schedule_drawable(
  self : AnimationDrawable,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_drawable_container().schedule_drawable(who, what, when)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] AnimationDrawable::unschedule_drawable(
  self : AnimationDrawable,
  who : T0,
  what : T1,
) -> Unit {
  self.as_drawable_container().unschedule_drawable(who, what)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getOpacity()>
pub fn AnimationDrawable::opacity(self : AnimationDrawable) -> Int32 {
  self.as_drawable_container().opacity()
}

///|
/// Sets the currently displayed drawable by index.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#selectDrawable(int)>
pub fn AnimationDrawable::select_drawable(
  self : AnimationDrawable,
  index : Int32,
) -> Bool {
  self.as_drawable_container().select_drawable(index)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getCurrent()>
pub fn AnimationDrawable::current(self : AnimationDrawable) -> Drawable? {
  self.as_drawable_container().current()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#applyTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] AnimationDrawable::apply_theme(
  self : AnimationDrawable,
  theme : T,
) -> Unit {
  self.as_drawable_container().apply_theme(theme)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#canApplyTheme()>
pub fn AnimationDrawable::can_apply_theme(self : AnimationDrawable) -> Bool {
  self.as_drawable_container().can_apply_theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/DrawableContainer#getConstantState()>
pub fn AnimationDrawable::constant_state(
  self : AnimationDrawable,
) -> Drawable_ConstantState? {
  self.as_drawable_container().constant_state()
}

///|
/// Specify a bounding rectangle for the Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setBounds(int,%20int,%20int,%20int)>
pub fn AnimationDrawable::set_bounds_int_int_int_int(
  self : AnimationDrawable,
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
pub fn[T : @AndroidGraphics.IsRect] AnimationDrawable::set_bounds(
  self : AnimationDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().set_bounds(bounds)
}

///|
/// Return a copy of the drawable's bounds in the specified Rect (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AnimationDrawable::copy_bounds_rect(
  self : AnimationDrawable,
  bounds : T,
) -> Unit {
  self.as_drawable().copy_bounds_rect(bounds)
}

///|
/// Return a copy of the drawable's bounds in a new Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#copyBounds()>
pub fn AnimationDrawable::copy_bounds(
  self : AnimationDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().copy_bounds()
}

///|
/// Return the drawable's bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getBounds()>
pub fn AnimationDrawable::bounds(
  self : AnimationDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().bounds()
}

///|
/// Return the drawable's dirty bounds Rect.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getDirtyBounds()>
pub fn AnimationDrawable::dirty_bounds(
  self : AnimationDrawable,
) -> @AndroidGraphics.Rect {
  self.as_drawable().dirty_bounds()
}

///|
/// Set a mask of the configuration parameters for which this drawable may change, requiring that it be re-created.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setChangingConfigurations(int)>
pub fn AnimationDrawable::set_changing_configurations(
  self : AnimationDrawable,
  configs : Int32,
) -> Unit {
  self.as_drawable().set_changing_configurations(configs)
}

///|
/// Set to true to have the drawable filter its bitmaps with bilinear sampling when they are scaled or rotated.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setFilterBitmap(boolean)>
pub fn AnimationDrawable::set_filter_bitmap(
  self : AnimationDrawable,
  filter : Bool,
) -> Unit {
  self.as_drawable().set_filter_bitmap(filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isFilterBitmap()>
pub fn AnimationDrawable::is_filter_bitmap(self : AnimationDrawable) -> Bool {
  self.as_drawable().is_filter_bitmap()
}

///|
/// Bind a `Callback` object to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setCallback(android.graphics.drawable.Drawable.Callback)>
pub fn[T : IsDrawable_Callback] AnimationDrawable::set_callback(
  self : AnimationDrawable,
  cb : T?,
) -> Unit {
  self.as_drawable().set_callback(cb)
}

///|
/// Return the current `Callback` implementation attached to this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getCallback()>
pub fn AnimationDrawable::callback(
  self : AnimationDrawable,
) -> Drawable_Callback? {
  self.as_drawable().callback()
}

///|
/// Use the current `Callback` implementation to have this Drawable redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#invalidateSelf()>
pub fn AnimationDrawable::invalidate_self(self : AnimationDrawable) -> Unit {
  self.as_drawable().invalidate_self()
}

///|
/// Use the current `Callback` implementation to have this Drawable scheduled.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#scheduleSelf(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] AnimationDrawable::schedule_self(
  self : AnimationDrawable,
  what : T,
  when : Int64,
) -> Unit {
  self.as_drawable().schedule_self(what, when)
}

///|
/// Returns the resolved layout direction for this Drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLayoutDirection()>
pub fn AnimationDrawable::layout_direction(self : AnimationDrawable) -> Int32 {
  self.as_drawable().layout_direction()
}

///|
/// Set the layout direction for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLayoutDirection(int)>
pub fn AnimationDrawable::set_layout_direction(
  self : AnimationDrawable,
  layout_direction : Int32,
) -> Bool {
  self.as_drawable().set_layout_direction(layout_direction)
}

///|
/// Specify a color and Porter-Duff mode to be the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] AnimationDrawable::set_color_filter_int_mode(
  self : AnimationDrawable,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_drawable().set_color_filter_int_mode(color, mode)
}

///|
/// Specifies tint color for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTint(int)>
pub fn AnimationDrawable::set_tint(
  self : AnimationDrawable,
  tint_color : Int32,
) -> Unit {
  self.as_drawable().set_tint(tint_color)
}

///|
/// Specifies a tint blending mode for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] AnimationDrawable::set_tint_mode(
  self : AnimationDrawable,
  tint_mode : T?,
) -> Unit {
  self.as_drawable().set_tint_mode(tint_mode)
}

///|
/// Returns the current color filter, or `null` if none set.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getColorFilter()>
pub fn AnimationDrawable::color_filter(
  self : AnimationDrawable,
) -> @AndroidGraphics.ColorFilter? {
  self.as_drawable().color_filter()
}

///|
/// Removes the color filter for this drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#clearColorFilter()>
pub fn AnimationDrawable::clear_color_filter(self : AnimationDrawable) -> Unit {
  self.as_drawable().clear_color_filter()
}

///|
/// Whether this drawable requests projection.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isProjected()>
pub fn AnimationDrawable::is_projected(
  self : AnimationDrawable,
) -> Bool raise @JniRuntime.JniError {
  self.as_drawable().is_projected()
}

///|
/// Specify a set of states for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setState(int[])>
pub fn AnimationDrawable::set_state(
  self : AnimationDrawable,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  self.as_drawable().set_state(state_set)
}

///|
/// Describes the current state, as a union of primitive states, such as `android.R.attr#state_focused`, `android.R.attr#state_selected`, etc.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getState()>
pub fn AnimationDrawable::state(
  self : AnimationDrawable,
) -> @JniRuntime.JIntArray {
  self.as_drawable().state()
}

///|
/// Specify the level for the drawable.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#setLevel(int)>
pub fn AnimationDrawable::set_level(
  self : AnimationDrawable,
  level : Int32,
) -> Bool {
  self.as_drawable().set_level(level)
}

///|
/// Retrieve the current level.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getLevel()>
pub fn AnimationDrawable::level(self : AnimationDrawable) -> Int32 {
  self.as_drawable().level()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#isVisible()>
pub fn AnimationDrawable::is_visible(self : AnimationDrawable) -> Bool {
  self.as_drawable().is_visible()
}

///|
/// Returns a Region representing the part of the Drawable that is completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable#getTransparentRegion()>
pub fn AnimationDrawable::transparent_region(
  self : AnimationDrawable,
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
] AnimationDrawable::inflate(
  self : AnimationDrawable,
  r : T0,
  parser : T1,
  attrs : T2,
) -> Unit raise @JniRuntime.JniError {
  self.as_drawable().inflate(r, parser, attrs)
}
