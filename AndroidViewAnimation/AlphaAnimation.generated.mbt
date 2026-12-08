///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AlphaAnimation>
/// java: android.view.animation.AlphaAnimation
pub struct AlphaAnimation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlphaAnimation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlphaAnimation with fn from_jobject(obj) {
  AlphaAnimation(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlphaAnimation with fn static_class_name() {
  Some(b"android/view/animation/AlphaAnimation")
}

///|
pub impl Eq for AlphaAnimation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlphaAnimation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlphaAnimation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlphaAnimation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlphaAnimation with Eq::{equal, not_equal}

///|
pub extend AlphaAnimation with Hash::{hash_combine, hash}

///|
pub extend AlphaAnimation with Show::{output, to_string}

///|
pub impl @debug.Debug for AlphaAnimation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlphaAnimation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlphaAnimation with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlphaAnimation {
  fn as_alpha_animation(Self) -> AlphaAnimation
}

///|
pub impl IsAlphaAnimation for AlphaAnimation with fn as_alpha_animation(self) {
  self
}

///|
pub extend AlphaAnimation with IsAlphaAnimation::{as_alpha_animation}

///|
pub impl IsAnimation for AlphaAnimation with fn as_animation(self) {
  Animation::from_jobject(self.0)
}

///|
pub extend AlphaAnimation with IsAnimation::{as_animation}

///|
pub impl @JavaLang.IsCloneable for AlphaAnimation with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend AlphaAnimation with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for AlphaAnimation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlphaAnimation with @JavaLang.IsObject::{as_object}

///|
let m_alpha_animation__apply_transformation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AlphaAnimation", b"applyTransformation", b"(FLandroid/view/animation/Transformation;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AlphaAnimation#applyTransformation(float,%20android.view.animation.Transformation)>
pub fn[T : IsTransformation] AlphaAnimation::apply_transformation(
  self : AlphaAnimation,
  interpolated_time : Float,
  t : T,
) -> Unit {
  let args = m_alpha_animation__apply_transformation.borrow_args(2)
  args.set_f32(0, interpolated_time)
  let held1 = t.as_transformation().as_jobject()
  args.set_obj(1, held1)
  m_alpha_animation__apply_transformation.invoke_void(self.0, args)
  m_alpha_animation__apply_transformation.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_alpha_animation__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AlphaAnimation", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AlphaAnimation#AlphaAnimation(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AlphaAnimation::new(
  context : T0,
  attrs : T1,
) -> AlphaAnimation {
  let args = m_alpha_animation__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_alpha_animation__new.invoke_new(args)
  m_alpha_animation__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AlphaAnimation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlphaAnimation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_alpha_animation__new_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AlphaAnimation", b"<init>", b"(FF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AlphaAnimation#AlphaAnimation(float,%20float)>
pub fn AlphaAnimation::new_float_float(
  from_alpha : Float,
  to_alpha : Float,
) -> AlphaAnimation {
  let args = m_alpha_animation__new_float_float.borrow_args(2)
  args.set_f32(0, from_alpha)
  args.set_f32(1, to_alpha)
  let made = m_alpha_animation__new_float_float.invoke_new(args)
  m_alpha_animation__new_float_float.release_args()
  match made {
    Some(obj) => AlphaAnimation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlphaAnimation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_alpha_animation__will_change_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AlphaAnimation", b"willChangeBounds", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AlphaAnimation#willChangeBounds()>
pub fn AlphaAnimation::will_change_bounds(self : AlphaAnimation) -> Bool {
  let value = m_alpha_animation__will_change_bounds.invoke_bool_0(self.0)
  value
}

///|
let m_alpha_animation__will_change_transformation_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AlphaAnimation", b"willChangeTransformationMatrix", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AlphaAnimation#willChangeTransformationMatrix()>
pub fn AlphaAnimation::will_change_transformation_matrix(
  self : AlphaAnimation,
) -> Bool {
  let value = m_alpha_animation__will_change_transformation_matrix.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AlphaAnimation::cast(
  obj : T,
) -> AlphaAnimation? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#clone()>
pub fn AlphaAnimation::clone(
  self : AlphaAnimation,
) -> Animation? raise @JniRuntime.JniError {
  self.as_animation().clone()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#reset()>
pub fn AlphaAnimation::reset(self : AlphaAnimation) -> Unit {
  self.as_animation().reset()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#cancel()>
pub fn AlphaAnimation::cancel(self : AlphaAnimation) -> Unit {
  self.as_animation().cancel()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#isInitialized()>
pub fn AlphaAnimation::is_initialized(self : AlphaAnimation) -> Bool {
  self.as_animation().is_initialized()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#initialize(int,%20int,%20int,%20int)>
pub fn AlphaAnimation::initialize(
  self : AlphaAnimation,
  width : Int32,
  height : Int32,
  parent_width : Int32,
  parent_height : Int32,
) -> Unit {
  self.as_animation().initialize(width, height, parent_width, parent_height)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setInterpolator(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] AlphaAnimation::set_interpolator_context_int(
  self : AlphaAnimation,
  context : T,
  res_id : Int32,
) -> Unit {
  self.as_animation().set_interpolator_context_int(context, res_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setInterpolator(android.view.animation.Interpolator)>
pub fn[T : IsInterpolator] AlphaAnimation::set_interpolator(
  self : AlphaAnimation,
  i : T,
) -> Unit {
  self.as_animation().set_interpolator(i)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setStartOffset(long)>
pub fn AlphaAnimation::set_start_offset(
  self : AlphaAnimation,
  start_offset : Int64,
) -> Unit {
  self.as_animation().set_start_offset(start_offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setDuration(long)>
pub fn AlphaAnimation::set_duration(
  self : AlphaAnimation,
  duration_millis : Int64,
) -> Unit {
  self.as_animation().set_duration(duration_millis)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#restrictDuration(long)>
pub fn AlphaAnimation::restrict_duration(
  self : AlphaAnimation,
  duration_millis : Int64,
) -> Unit {
  self.as_animation().restrict_duration(duration_millis)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#scaleCurrentDuration(float)>
pub fn AlphaAnimation::scale_current_duration(
  self : AlphaAnimation,
  scale : Float,
) -> Unit {
  self.as_animation().scale_current_duration(scale)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setStartTime(long)>
pub fn AlphaAnimation::set_start_time(
  self : AlphaAnimation,
  start_time_millis : Int64,
) -> Unit {
  self.as_animation().set_start_time(start_time_millis)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#start()>
pub fn AlphaAnimation::start(self : AlphaAnimation) -> Unit {
  self.as_animation().start()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#startNow()>
pub fn AlphaAnimation::start_now(self : AlphaAnimation) -> Unit {
  self.as_animation().start_now()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setRepeatMode(int)>
pub fn AlphaAnimation::set_repeat_mode(
  self : AlphaAnimation,
  repeat_mode : Int32,
) -> Unit {
  self.as_animation().set_repeat_mode(repeat_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setRepeatCount(int)>
pub fn AlphaAnimation::set_repeat_count(
  self : AlphaAnimation,
  repeat_count : Int32,
) -> Unit {
  self.as_animation().set_repeat_count(repeat_count)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#isFillEnabled()>
pub fn AlphaAnimation::is_fill_enabled(self : AlphaAnimation) -> Bool {
  self.as_animation().is_fill_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setFillEnabled(boolean)>
pub fn AlphaAnimation::set_fill_enabled(
  self : AlphaAnimation,
  fill_enabled : Bool,
) -> Unit {
  self.as_animation().set_fill_enabled(fill_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setFillBefore(boolean)>
pub fn AlphaAnimation::set_fill_before(
  self : AlphaAnimation,
  fill_before : Bool,
) -> Unit {
  self.as_animation().set_fill_before(fill_before)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setFillAfter(boolean)>
pub fn AlphaAnimation::set_fill_after(
  self : AlphaAnimation,
  fill_after : Bool,
) -> Unit {
  self.as_animation().set_fill_after(fill_after)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setZAdjustment(int)>
pub fn AlphaAnimation::set_z_adjustment(
  self : AlphaAnimation,
  z_adjustment : Int32,
) -> Unit {
  self.as_animation().set_z_adjustment(z_adjustment)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setBackgroundColor(int)>
pub fn AlphaAnimation::set_background_color(
  self : AlphaAnimation,
  bg : Int32,
) -> Unit {
  self.as_animation().set_background_color(bg)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getScaleFactor()>
pub fn AlphaAnimation::scale_factor(self : AlphaAnimation) -> Float {
  self.as_animation().scale_factor()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setDetachWallpaper(boolean)>
pub fn AlphaAnimation::set_detach_wallpaper(
  self : AlphaAnimation,
  detach_wallpaper : Bool,
) -> Unit {
  self.as_animation().set_detach_wallpaper(detach_wallpaper)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setShowBackdrop(boolean)>
pub fn AlphaAnimation::set_show_backdrop(
  self : AlphaAnimation,
  show_backdrop : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_animation().set_show_backdrop(show_backdrop)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setBackdropColor(int)>
pub fn AlphaAnimation::set_backdrop_color(
  self : AlphaAnimation,
  backdrop_color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_animation().set_backdrop_color(backdrop_color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getInterpolator()>
pub fn AlphaAnimation::interpolator(self : AlphaAnimation) -> Interpolator? {
  self.as_animation().interpolator()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getStartTime()>
pub fn AlphaAnimation::start_time(self : AlphaAnimation) -> Int64 {
  self.as_animation().start_time()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getDuration()>
pub fn AlphaAnimation::duration(self : AlphaAnimation) -> Int64 {
  self.as_animation().duration()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getStartOffset()>
pub fn AlphaAnimation::start_offset(self : AlphaAnimation) -> Int64 {
  self.as_animation().start_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getRepeatMode()>
pub fn AlphaAnimation::repeat_mode(self : AlphaAnimation) -> Int32 {
  self.as_animation().repeat_mode()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getRepeatCount()>
pub fn AlphaAnimation::repeat_count(self : AlphaAnimation) -> Int32 {
  self.as_animation().repeat_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getFillBefore()>
pub fn AlphaAnimation::fill_before(self : AlphaAnimation) -> Bool {
  self.as_animation().fill_before()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getFillAfter()>
pub fn AlphaAnimation::fill_after(self : AlphaAnimation) -> Bool {
  self.as_animation().fill_after()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getZAdjustment()>
pub fn AlphaAnimation::z_adjustment(self : AlphaAnimation) -> Int32 {
  self.as_animation().z_adjustment()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getBackgroundColor()>
pub fn AlphaAnimation::background_color(self : AlphaAnimation) -> Int32 {
  self.as_animation().background_color()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getDetachWallpaper()>
pub fn AlphaAnimation::detach_wallpaper(self : AlphaAnimation) -> Bool {
  self.as_animation().detach_wallpaper()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getShowBackdrop()>
pub fn AlphaAnimation::show_backdrop(
  self : AlphaAnimation,
) -> Bool raise @JniRuntime.JniError {
  self.as_animation().show_backdrop()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getBackdropColor()>
pub fn AlphaAnimation::backdrop_color(
  self : AlphaAnimation,
) -> Int32 raise @JniRuntime.JniError {
  self.as_animation().backdrop_color()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setAnimationListener(android.view.animation.Animation.AnimationListener)>
pub fn[T : IsAnimation_AnimationListener] AlphaAnimation::set_animation_listener(
  self : AlphaAnimation,
  listener : T,
) -> Unit {
  self.as_animation().set_animation_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#ensureInterpolator()>
pub fn AlphaAnimation::ensure_interpolator(self : AlphaAnimation) -> Unit {
  self.as_animation().ensure_interpolator()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#computeDurationHint()>
pub fn AlphaAnimation::compute_duration_hint(self : AlphaAnimation) -> Int64 {
  self.as_animation().compute_duration_hint()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getTransformation(long,%20android.view.animation.Transformation)>
pub fn[T : IsTransformation] AlphaAnimation::get_transformation(
  self : AlphaAnimation,
  current_time : Int64,
  out_transformation : T,
) -> Bool {
  self.as_animation().get_transformation(current_time, out_transformation)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getTransformation(long,%20android.view.animation.Transformation,%20float)>
pub fn[T : IsTransformation] AlphaAnimation::get_transformation_float(
  self : AlphaAnimation,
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
pub fn AlphaAnimation::has_started(self : AlphaAnimation) -> Bool {
  self.as_animation().has_started()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#hasEnded()>
pub fn AlphaAnimation::has_ended(self : AlphaAnimation) -> Bool {
  self.as_animation().has_ended()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#resolveSize(int,%20float,%20int,%20int)>
pub fn AlphaAnimation::resolve_size(
  self : AlphaAnimation,
  type_ : Int32,
  value : Float,
  size : Int32,
  parent_size : Int32,
) -> Float {
  self.as_animation().resolve_size(type_, value, size, parent_size)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#finalize()>
pub fn AlphaAnimation::finalize(
  self : AlphaAnimation,
) -> Unit raise @JniRuntime.JniError {
  self.as_animation().finalize()
}
