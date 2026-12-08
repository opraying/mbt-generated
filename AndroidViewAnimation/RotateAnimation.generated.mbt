///|
/// Docs: <https://developer.android.com/reference/android/view/animation/RotateAnimation>
/// java: android.view.animation.RotateAnimation
pub struct RotateAnimation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RotateAnimation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RotateAnimation with fn from_jobject(obj) {
  RotateAnimation(obj)
}

///|
pub impl @JniRuntime.JavaObject for RotateAnimation with fn static_class_name() {
  Some(b"android/view/animation/RotateAnimation")
}

///|
pub impl Eq for RotateAnimation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RotateAnimation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RotateAnimation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RotateAnimation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RotateAnimation with Eq::{equal, not_equal}

///|
pub extend RotateAnimation with Hash::{hash_combine, hash}

///|
pub extend RotateAnimation with Show::{output, to_string}

///|
pub impl @debug.Debug for RotateAnimation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RotateAnimation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RotateAnimation with @debug.Debug::{to_repr}

///|
pub(open) trait IsRotateAnimation {
  fn as_rotate_animation(Self) -> RotateAnimation
}

///|
pub impl IsRotateAnimation for RotateAnimation with fn as_rotate_animation(self) {
  self
}

///|
pub extend RotateAnimation with IsRotateAnimation::{as_rotate_animation}

///|
pub impl IsAnimation for RotateAnimation with fn as_animation(self) {
  Animation::from_jobject(self.0)
}

///|
pub extend RotateAnimation with IsAnimation::{as_animation}

///|
pub impl @JavaLang.IsCloneable for RotateAnimation with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend RotateAnimation with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for RotateAnimation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RotateAnimation with @JavaLang.IsObject::{as_object}

///|
let m_rotate_animation__apply_transformation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/RotateAnimation", b"applyTransformation", b"(FLandroid/view/animation/Transformation;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/RotateAnimation#applyTransformation(float,%20android.view.animation.Transformation)>
pub fn[T : IsTransformation] RotateAnimation::apply_transformation(
  self : RotateAnimation,
  interpolated_time : Float,
  t : T,
) -> Unit {
  let args = m_rotate_animation__apply_transformation.borrow_args(2)
  args.set_f32(0, interpolated_time)
  let held1 = t.as_transformation().as_jobject()
  args.set_obj(1, held1)
  m_rotate_animation__apply_transformation.invoke_void(self.0, args)
  m_rotate_animation__apply_transformation.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_rotate_animation__initialize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/RotateAnimation", b"initialize", b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/RotateAnimation#initialize(int,%20int,%20int,%20int)>
pub fn RotateAnimation::initialize(
  self : RotateAnimation,
  width : Int32,
  height : Int32,
  parent_width : Int32,
  parent_height : Int32,
) -> Unit {
  m_rotate_animation__initialize.invoke_void_i32_i32_i32_i32(
    self.0,
    width,
    height,
    parent_width,
    parent_height,
  )
}

///|
let m_rotate_animation__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/RotateAnimation", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/RotateAnimation#RotateAnimation(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] RotateAnimation::new(
  context : T0,
  attrs : T1,
) -> RotateAnimation {
  let args = m_rotate_animation__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_rotate_animation__new.invoke_new(args)
  m_rotate_animation__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => RotateAnimation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RotateAnimation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rotate_animation__new_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/RotateAnimation", b"<init>", b"(FF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/RotateAnimation#RotateAnimation(float,%20float)>
pub fn RotateAnimation::new_float_float(
  from_degrees : Float,
  to_degrees : Float,
) -> RotateAnimation {
  let args = m_rotate_animation__new_float_float.borrow_args(2)
  args.set_f32(0, from_degrees)
  args.set_f32(1, to_degrees)
  let made = m_rotate_animation__new_float_float.invoke_new(args)
  m_rotate_animation__new_float_float.release_args()
  match made {
    Some(obj) => RotateAnimation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RotateAnimation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rotate_animation__new_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/RotateAnimation", b"<init>", b"(FFFF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/RotateAnimation#RotateAnimation(float,%20float,%20float,%20float)>
pub fn RotateAnimation::new_float_float_float_float(
  from_degrees : Float,
  to_degrees : Float,
  pivot_x : Float,
  pivot_y : Float,
) -> RotateAnimation {
  let args = m_rotate_animation__new_float_float_float_float.borrow_args(4)
  args.set_f32(0, from_degrees)
  args.set_f32(1, to_degrees)
  args.set_f32(2, pivot_x)
  args.set_f32(3, pivot_y)
  let made = m_rotate_animation__new_float_float_float_float.invoke_new(args)
  m_rotate_animation__new_float_float_float_float.release_args()
  match made {
    Some(obj) => RotateAnimation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RotateAnimation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_rotate_animation__new_float_float_int_float_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/RotateAnimation", b"<init>", b"(FFIFIF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/RotateAnimation#RotateAnimation(float,%20float,%20int,%20float,%20int,%20float)>
pub fn RotateAnimation::new_float_float_int_float_int_float(
  from_degrees : Float,
  to_degrees : Float,
  pivot_x_type : Int32,
  pivot_x_value : Float,
  pivot_y_type : Int32,
  pivot_y_value : Float,
) -> RotateAnimation {
  let args = m_rotate_animation__new_float_float_int_float_int_float.borrow_args(
    6,
  )
  args.set_f32(0, from_degrees)
  args.set_f32(1, to_degrees)
  args.set_i32(2, pivot_x_type)
  args.set_f32(3, pivot_x_value)
  args.set_i32(4, pivot_y_type)
  args.set_f32(5, pivot_y_value)
  let made = m_rotate_animation__new_float_float_int_float_int_float.invoke_new(
    args,
  )
  m_rotate_animation__new_float_float_int_float_int_float.release_args()
  match made {
    Some(obj) => RotateAnimation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RotateAnimation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RotateAnimation::cast(
  obj : T,
) -> RotateAnimation? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#clone()>
pub fn RotateAnimation::clone(
  self : RotateAnimation,
) -> Animation? raise @JniRuntime.JniError {
  self.as_animation().clone()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#reset()>
pub fn RotateAnimation::reset(self : RotateAnimation) -> Unit {
  self.as_animation().reset()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#cancel()>
pub fn RotateAnimation::cancel(self : RotateAnimation) -> Unit {
  self.as_animation().cancel()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#isInitialized()>
pub fn RotateAnimation::is_initialized(self : RotateAnimation) -> Bool {
  self.as_animation().is_initialized()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setInterpolator(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] RotateAnimation::set_interpolator_context_int(
  self : RotateAnimation,
  context : T,
  res_id : Int32,
) -> Unit {
  self.as_animation().set_interpolator_context_int(context, res_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setInterpolator(android.view.animation.Interpolator)>
pub fn[T : IsInterpolator] RotateAnimation::set_interpolator(
  self : RotateAnimation,
  i : T,
) -> Unit {
  self.as_animation().set_interpolator(i)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setStartOffset(long)>
pub fn RotateAnimation::set_start_offset(
  self : RotateAnimation,
  start_offset : Int64,
) -> Unit {
  self.as_animation().set_start_offset(start_offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setDuration(long)>
pub fn RotateAnimation::set_duration(
  self : RotateAnimation,
  duration_millis : Int64,
) -> Unit {
  self.as_animation().set_duration(duration_millis)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#restrictDuration(long)>
pub fn RotateAnimation::restrict_duration(
  self : RotateAnimation,
  duration_millis : Int64,
) -> Unit {
  self.as_animation().restrict_duration(duration_millis)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#scaleCurrentDuration(float)>
pub fn RotateAnimation::scale_current_duration(
  self : RotateAnimation,
  scale : Float,
) -> Unit {
  self.as_animation().scale_current_duration(scale)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setStartTime(long)>
pub fn RotateAnimation::set_start_time(
  self : RotateAnimation,
  start_time_millis : Int64,
) -> Unit {
  self.as_animation().set_start_time(start_time_millis)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#start()>
pub fn RotateAnimation::start(self : RotateAnimation) -> Unit {
  self.as_animation().start()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#startNow()>
pub fn RotateAnimation::start_now(self : RotateAnimation) -> Unit {
  self.as_animation().start_now()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setRepeatMode(int)>
pub fn RotateAnimation::set_repeat_mode(
  self : RotateAnimation,
  repeat_mode : Int32,
) -> Unit {
  self.as_animation().set_repeat_mode(repeat_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setRepeatCount(int)>
pub fn RotateAnimation::set_repeat_count(
  self : RotateAnimation,
  repeat_count : Int32,
) -> Unit {
  self.as_animation().set_repeat_count(repeat_count)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#isFillEnabled()>
pub fn RotateAnimation::is_fill_enabled(self : RotateAnimation) -> Bool {
  self.as_animation().is_fill_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setFillEnabled(boolean)>
pub fn RotateAnimation::set_fill_enabled(
  self : RotateAnimation,
  fill_enabled : Bool,
) -> Unit {
  self.as_animation().set_fill_enabled(fill_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setFillBefore(boolean)>
pub fn RotateAnimation::set_fill_before(
  self : RotateAnimation,
  fill_before : Bool,
) -> Unit {
  self.as_animation().set_fill_before(fill_before)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setFillAfter(boolean)>
pub fn RotateAnimation::set_fill_after(
  self : RotateAnimation,
  fill_after : Bool,
) -> Unit {
  self.as_animation().set_fill_after(fill_after)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setZAdjustment(int)>
pub fn RotateAnimation::set_z_adjustment(
  self : RotateAnimation,
  z_adjustment : Int32,
) -> Unit {
  self.as_animation().set_z_adjustment(z_adjustment)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setBackgroundColor(int)>
pub fn RotateAnimation::set_background_color(
  self : RotateAnimation,
  bg : Int32,
) -> Unit {
  self.as_animation().set_background_color(bg)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getScaleFactor()>
pub fn RotateAnimation::scale_factor(self : RotateAnimation) -> Float {
  self.as_animation().scale_factor()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setDetachWallpaper(boolean)>
pub fn RotateAnimation::set_detach_wallpaper(
  self : RotateAnimation,
  detach_wallpaper : Bool,
) -> Unit {
  self.as_animation().set_detach_wallpaper(detach_wallpaper)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setShowBackdrop(boolean)>
pub fn RotateAnimation::set_show_backdrop(
  self : RotateAnimation,
  show_backdrop : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_animation().set_show_backdrop(show_backdrop)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setBackdropColor(int)>
pub fn RotateAnimation::set_backdrop_color(
  self : RotateAnimation,
  backdrop_color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_animation().set_backdrop_color(backdrop_color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getInterpolator()>
pub fn RotateAnimation::interpolator(self : RotateAnimation) -> Interpolator? {
  self.as_animation().interpolator()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getStartTime()>
pub fn RotateAnimation::start_time(self : RotateAnimation) -> Int64 {
  self.as_animation().start_time()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getDuration()>
pub fn RotateAnimation::duration(self : RotateAnimation) -> Int64 {
  self.as_animation().duration()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getStartOffset()>
pub fn RotateAnimation::start_offset(self : RotateAnimation) -> Int64 {
  self.as_animation().start_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getRepeatMode()>
pub fn RotateAnimation::repeat_mode(self : RotateAnimation) -> Int32 {
  self.as_animation().repeat_mode()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getRepeatCount()>
pub fn RotateAnimation::repeat_count(self : RotateAnimation) -> Int32 {
  self.as_animation().repeat_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getFillBefore()>
pub fn RotateAnimation::fill_before(self : RotateAnimation) -> Bool {
  self.as_animation().fill_before()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getFillAfter()>
pub fn RotateAnimation::fill_after(self : RotateAnimation) -> Bool {
  self.as_animation().fill_after()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getZAdjustment()>
pub fn RotateAnimation::z_adjustment(self : RotateAnimation) -> Int32 {
  self.as_animation().z_adjustment()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getBackgroundColor()>
pub fn RotateAnimation::background_color(self : RotateAnimation) -> Int32 {
  self.as_animation().background_color()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getDetachWallpaper()>
pub fn RotateAnimation::detach_wallpaper(self : RotateAnimation) -> Bool {
  self.as_animation().detach_wallpaper()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getShowBackdrop()>
pub fn RotateAnimation::show_backdrop(
  self : RotateAnimation,
) -> Bool raise @JniRuntime.JniError {
  self.as_animation().show_backdrop()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getBackdropColor()>
pub fn RotateAnimation::backdrop_color(
  self : RotateAnimation,
) -> Int32 raise @JniRuntime.JniError {
  self.as_animation().backdrop_color()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#willChangeTransformationMatrix()>
pub fn RotateAnimation::will_change_transformation_matrix(
  self : RotateAnimation,
) -> Bool {
  self.as_animation().will_change_transformation_matrix()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#willChangeBounds()>
pub fn RotateAnimation::will_change_bounds(self : RotateAnimation) -> Bool {
  self.as_animation().will_change_bounds()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setAnimationListener(android.view.animation.Animation.AnimationListener)>
pub fn[T : IsAnimation_AnimationListener] RotateAnimation::set_animation_listener(
  self : RotateAnimation,
  listener : T,
) -> Unit {
  self.as_animation().set_animation_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#ensureInterpolator()>
pub fn RotateAnimation::ensure_interpolator(self : RotateAnimation) -> Unit {
  self.as_animation().ensure_interpolator()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#computeDurationHint()>
pub fn RotateAnimation::compute_duration_hint(self : RotateAnimation) -> Int64 {
  self.as_animation().compute_duration_hint()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getTransformation(long,%20android.view.animation.Transformation)>
pub fn[T : IsTransformation] RotateAnimation::get_transformation(
  self : RotateAnimation,
  current_time : Int64,
  out_transformation : T,
) -> Bool {
  self.as_animation().get_transformation(current_time, out_transformation)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getTransformation(long,%20android.view.animation.Transformation,%20float)>
pub fn[T : IsTransformation] RotateAnimation::get_transformation_float(
  self : RotateAnimation,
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
pub fn RotateAnimation::has_started(self : RotateAnimation) -> Bool {
  self.as_animation().has_started()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#hasEnded()>
pub fn RotateAnimation::has_ended(self : RotateAnimation) -> Bool {
  self.as_animation().has_ended()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#resolveSize(int,%20float,%20int,%20int)>
pub fn RotateAnimation::resolve_size(
  self : RotateAnimation,
  type_ : Int32,
  value : Float,
  size : Int32,
  parent_size : Int32,
) -> Float {
  self.as_animation().resolve_size(type_, value, size, parent_size)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#finalize()>
pub fn RotateAnimation::finalize(
  self : RotateAnimation,
) -> Unit raise @JniRuntime.JniError {
  self.as_animation().finalize()
}
