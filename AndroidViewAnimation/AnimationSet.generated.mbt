///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet>
/// java: android.view.animation.AnimationSet
pub struct AnimationSet(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationSet with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationSet with fn from_jobject(obj) {
  AnimationSet(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationSet with fn static_class_name() {
  Some(b"android/view/animation/AnimationSet")
}

///|
pub impl Eq for AnimationSet with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationSet with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationSet with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationSet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationSet with Eq::{equal, not_equal}

///|
pub extend AnimationSet with Hash::{hash_combine, hash}

///|
pub extend AnimationSet with Show::{output, to_string}

///|
pub impl @debug.Debug for AnimationSet with fn to_repr(self) {
  @debug.Repr::opaque_("AnimationSet", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AnimationSet with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimationSet {
  fn as_animation_set(Self) -> AnimationSet
}

///|
pub impl IsAnimationSet for AnimationSet with fn as_animation_set(self) {
  self
}

///|
pub extend AnimationSet with IsAnimationSet::{as_animation_set}

///|
pub impl IsAnimation for AnimationSet with fn as_animation(self) {
  Animation::from_jobject(self.0)
}

///|
pub extend AnimationSet with IsAnimation::{as_animation}

///|
pub impl @JavaLang.IsCloneable for AnimationSet with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend AnimationSet with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for AnimationSet with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimationSet with @JavaLang.IsObject::{as_object}

///|
let m_animation_set__add_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"addAnimation", b"(Landroid/view/animation/Animation;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#addAnimation(android.view.animation.Animation)>
pub fn[T : IsAnimation] AnimationSet::add_animation(
  self : AnimationSet,
  a : T,
) -> Unit {
  m_animation_set__add_animation.invoke_void_obj(
    self.0,
    a.as_animation().as_jobject(),
  )
}

///|
let m_animation_set__animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"getAnimations", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/view/animation/Animation;>;
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#getAnimations()>
pub fn AnimationSet::animations(
  self : AnimationSet,
) -> @JavaUtil.List[Animation]? {
  let value = m_animation_set__animations.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_animation_set__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"clone", b"()Landroid/view/animation/AnimationSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#clone()>
pub fn AnimationSet::clone(
  self : AnimationSet,
) -> AnimationSet? raise @JniRuntime.JniError {
  let value = m_animation_set__clone.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(AnimationSet::from_jobject(obj))
  }
}

///|
let m_animation_set__compute_duration_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"computeDurationHint", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#computeDurationHint()>
pub fn AnimationSet::compute_duration_hint(self : AnimationSet) -> Int64 {
  let value = m_animation_set__compute_duration_hint.invoke_i64_0(self.0)
  value
}

///|
let m_animation_set__duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"getDuration", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#getDuration()>
pub fn AnimationSet::duration(self : AnimationSet) -> Int64 {
  let value = m_animation_set__duration.invoke_i64_0(self.0)
  value
}

///|
let m_animation_set__get_transformation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"getTransformation", b"(JLandroid/view/animation/Transformation;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#getTransformation(long,%20android.view.animation.Transformation)>
pub fn[T : IsTransformation] AnimationSet::get_transformation(
  self : AnimationSet,
  current_time : Int64,
  t : T,
) -> Bool {
  let args = m_animation_set__get_transformation.borrow_args(2)
  args.set_i64(0, current_time)
  let held1 = t.as_transformation().as_jobject()
  args.set_obj(1, held1)
  let value = m_animation_set__get_transformation.invoke_bool(self.0, args)
  m_animation_set__get_transformation.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_animation_set__initialize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"initialize", b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#initialize(int,%20int,%20int,%20int)>
pub fn AnimationSet::initialize(
  self : AnimationSet,
  width : Int32,
  height : Int32,
  parent_width : Int32,
  parent_height : Int32,
) -> Unit {
  m_animation_set__initialize.invoke_void_i32_i32_i32_i32(
    self.0,
    width,
    height,
    parent_width,
    parent_height,
  )
}

///|
let m_animation_set__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"<init>", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#AnimationSet(boolean)>
pub fn AnimationSet::new(share_interpolator : Bool) -> AnimationSet {
  let args = m_animation_set__new.borrow_args(1)
  args.set_bool(0, share_interpolator)
  let made = m_animation_set__new.invoke_new(args)
  m_animation_set__new.release_args()
  match made {
    Some(obj) => AnimationSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnimationSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_animation_set__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#AnimationSet(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AnimationSet::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> AnimationSet {
  let args = m_animation_set__new_context_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_animation_set__new_context_attribute_set.invoke_new(args)
  m_animation_set__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AnimationSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnimationSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_animation_set__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#reset()>
pub fn AnimationSet::reset(self : AnimationSet) -> Unit {
  m_animation_set__reset.invoke_void_0(self.0)
}

///|
let m_animation_set__restrict_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"restrictDuration", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#restrictDuration(long)>
pub fn AnimationSet::restrict_duration(
  self : AnimationSet,
  duration_millis : Int64,
) -> Unit {
  m_animation_set__restrict_duration.invoke_void_i64(self.0, duration_millis)
}

///|
let m_animation_set__scale_current_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"scaleCurrentDuration", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#scaleCurrentDuration(float)>
pub fn AnimationSet::scale_current_duration(
  self : AnimationSet,
  scale : Float,
) -> Unit {
  m_animation_set__scale_current_duration.invoke_void_f32(self.0, scale)
}

///|
let m_animation_set__set_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"setDuration", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#setDuration(long)>
pub fn AnimationSet::set_duration(
  self : AnimationSet,
  duration_millis : Int64,
) -> Unit {
  m_animation_set__set_duration.invoke_void_i64(self.0, duration_millis)
}

///|
let m_animation_set__set_fill_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"setFillAfter", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#setFillAfter(boolean)>
pub fn AnimationSet::set_fill_after(
  self : AnimationSet,
  fill_after : Bool,
) -> Unit {
  m_animation_set__set_fill_after.invoke_void_bool(self.0, fill_after)
}

///|
let m_animation_set__set_fill_before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"setFillBefore", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#setFillBefore(boolean)>
pub fn AnimationSet::set_fill_before(
  self : AnimationSet,
  fill_before : Bool,
) -> Unit {
  m_animation_set__set_fill_before.invoke_void_bool(self.0, fill_before)
}

///|
let m_animation_set__set_repeat_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"setRepeatMode", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#setRepeatMode(int)>
pub fn AnimationSet::set_repeat_mode(
  self : AnimationSet,
  repeat_mode : Int32,
) -> Unit {
  m_animation_set__set_repeat_mode.invoke_void_i32(self.0, repeat_mode)
}

///|
let m_animation_set__set_start_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"setStartOffset", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#setStartOffset(long)>
pub fn AnimationSet::set_start_offset(
  self : AnimationSet,
  start_offset : Int64,
) -> Unit {
  m_animation_set__set_start_offset.invoke_void_i64(self.0, start_offset)
}

///|
let m_animation_set__set_start_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"setStartTime", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#setStartTime(long)>
pub fn AnimationSet::set_start_time(
  self : AnimationSet,
  start_time_millis : Int64,
) -> Unit {
  m_animation_set__set_start_time.invoke_void_i64(self.0, start_time_millis)
}

///|
let m_animation_set__start_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"getStartTime", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#getStartTime()>
pub fn AnimationSet::start_time(self : AnimationSet) -> Int64 {
  let value = m_animation_set__start_time.invoke_i64_0(self.0)
  value
}

///|
let m_animation_set__will_change_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"willChangeBounds", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#willChangeBounds()>
pub fn AnimationSet::will_change_bounds(self : AnimationSet) -> Bool {
  let value = m_animation_set__will_change_bounds.invoke_bool_0(self.0)
  value
}

///|
let m_animation_set__will_change_transformation_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationSet", b"willChangeTransformationMatrix", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationSet#willChangeTransformationMatrix()>
pub fn AnimationSet::will_change_transformation_matrix(
  self : AnimationSet,
) -> Bool {
  let value = m_animation_set__will_change_transformation_matrix.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimationSet::cast(obj : T) -> AnimationSet? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#cancel()>
pub fn AnimationSet::cancel(self : AnimationSet) -> Unit {
  self.as_animation().cancel()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#isInitialized()>
pub fn AnimationSet::is_initialized(self : AnimationSet) -> Bool {
  self.as_animation().is_initialized()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setInterpolator(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] AnimationSet::set_interpolator_context_int(
  self : AnimationSet,
  context : T,
  res_id : Int32,
) -> Unit {
  self.as_animation().set_interpolator_context_int(context, res_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setInterpolator(android.view.animation.Interpolator)>
pub fn[T : IsInterpolator] AnimationSet::set_interpolator(
  self : AnimationSet,
  i : T,
) -> Unit {
  self.as_animation().set_interpolator(i)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#start()>
pub fn AnimationSet::start(self : AnimationSet) -> Unit {
  self.as_animation().start()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#startNow()>
pub fn AnimationSet::start_now(self : AnimationSet) -> Unit {
  self.as_animation().start_now()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setRepeatCount(int)>
pub fn AnimationSet::set_repeat_count(
  self : AnimationSet,
  repeat_count : Int32,
) -> Unit {
  self.as_animation().set_repeat_count(repeat_count)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#isFillEnabled()>
pub fn AnimationSet::is_fill_enabled(self : AnimationSet) -> Bool {
  self.as_animation().is_fill_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setFillEnabled(boolean)>
pub fn AnimationSet::set_fill_enabled(
  self : AnimationSet,
  fill_enabled : Bool,
) -> Unit {
  self.as_animation().set_fill_enabled(fill_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setZAdjustment(int)>
pub fn AnimationSet::set_z_adjustment(
  self : AnimationSet,
  z_adjustment : Int32,
) -> Unit {
  self.as_animation().set_z_adjustment(z_adjustment)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setBackgroundColor(int)>
pub fn AnimationSet::set_background_color(
  self : AnimationSet,
  bg : Int32,
) -> Unit {
  self.as_animation().set_background_color(bg)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getScaleFactor()>
pub fn AnimationSet::scale_factor(self : AnimationSet) -> Float {
  self.as_animation().scale_factor()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setDetachWallpaper(boolean)>
pub fn AnimationSet::set_detach_wallpaper(
  self : AnimationSet,
  detach_wallpaper : Bool,
) -> Unit {
  self.as_animation().set_detach_wallpaper(detach_wallpaper)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setShowBackdrop(boolean)>
pub fn AnimationSet::set_show_backdrop(
  self : AnimationSet,
  show_backdrop : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_animation().set_show_backdrop(show_backdrop)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setBackdropColor(int)>
pub fn AnimationSet::set_backdrop_color(
  self : AnimationSet,
  backdrop_color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_animation().set_backdrop_color(backdrop_color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getInterpolator()>
pub fn AnimationSet::interpolator(self : AnimationSet) -> Interpolator? {
  self.as_animation().interpolator()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getStartOffset()>
pub fn AnimationSet::start_offset(self : AnimationSet) -> Int64 {
  self.as_animation().start_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getRepeatMode()>
pub fn AnimationSet::repeat_mode(self : AnimationSet) -> Int32 {
  self.as_animation().repeat_mode()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getRepeatCount()>
pub fn AnimationSet::repeat_count(self : AnimationSet) -> Int32 {
  self.as_animation().repeat_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getFillBefore()>
pub fn AnimationSet::fill_before(self : AnimationSet) -> Bool {
  self.as_animation().fill_before()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getFillAfter()>
pub fn AnimationSet::fill_after(self : AnimationSet) -> Bool {
  self.as_animation().fill_after()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getZAdjustment()>
pub fn AnimationSet::z_adjustment(self : AnimationSet) -> Int32 {
  self.as_animation().z_adjustment()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getBackgroundColor()>
pub fn AnimationSet::background_color(self : AnimationSet) -> Int32 {
  self.as_animation().background_color()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getDetachWallpaper()>
pub fn AnimationSet::detach_wallpaper(self : AnimationSet) -> Bool {
  self.as_animation().detach_wallpaper()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getShowBackdrop()>
pub fn AnimationSet::show_backdrop(
  self : AnimationSet,
) -> Bool raise @JniRuntime.JniError {
  self.as_animation().show_backdrop()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getBackdropColor()>
pub fn AnimationSet::backdrop_color(
  self : AnimationSet,
) -> Int32 raise @JniRuntime.JniError {
  self.as_animation().backdrop_color()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setAnimationListener(android.view.animation.Animation.AnimationListener)>
pub fn[T : IsAnimation_AnimationListener] AnimationSet::set_animation_listener(
  self : AnimationSet,
  listener : T,
) -> Unit {
  self.as_animation().set_animation_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#ensureInterpolator()>
pub fn AnimationSet::ensure_interpolator(self : AnimationSet) -> Unit {
  self.as_animation().ensure_interpolator()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getTransformation(long,%20android.view.animation.Transformation,%20float)>
pub fn[T : IsTransformation] AnimationSet::get_transformation_float(
  self : AnimationSet,
  current_time : Int64,
  out_transformation : T,
  scale : Float,
) -> Bool {
  self
  .as_animation()
  .get_transformation_float(current_time, out_transformation, scale)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#hasStarted()>
pub fn AnimationSet::has_started(self : AnimationSet) -> Bool {
  self.as_animation().has_started()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#hasEnded()>
pub fn AnimationSet::has_ended(self : AnimationSet) -> Bool {
  self.as_animation().has_ended()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#applyTransformation(float,%20android.view.animation.Transformation)>
pub fn[T : IsTransformation] AnimationSet::apply_transformation(
  self : AnimationSet,
  interpolated_time : Float,
  t : T,
) -> Unit {
  self.as_animation().apply_transformation(interpolated_time, t)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#resolveSize(int,%20float,%20int,%20int)>
pub fn AnimationSet::resolve_size(
  self : AnimationSet,
  type_ : Int32,
  value : Float,
  size : Int32,
  parent_size : Int32,
) -> Float {
  self.as_animation().resolve_size(type_, value, size, parent_size)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#finalize()>
pub fn AnimationSet::finalize(
  self : AnimationSet,
) -> Unit raise @JniRuntime.JniError {
  self.as_animation().finalize()
}
