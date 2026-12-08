///|
/// Docs: <https://developer.android.com/reference/android/view/animation/ScaleAnimation>
/// java: android.view.animation.ScaleAnimation
pub struct ScaleAnimation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScaleAnimation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScaleAnimation with fn from_jobject(obj) {
  ScaleAnimation(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScaleAnimation with fn static_class_name() {
  Some(b"android/view/animation/ScaleAnimation")
}

///|
pub impl Eq for ScaleAnimation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScaleAnimation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScaleAnimation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScaleAnimation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScaleAnimation with Eq::{equal, not_equal}

///|
pub extend ScaleAnimation with Hash::{hash_combine, hash}

///|
pub extend ScaleAnimation with Show::{output, to_string}

///|
pub impl @debug.Debug for ScaleAnimation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScaleAnimation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScaleAnimation with @debug.Debug::{to_repr}

///|
pub(open) trait IsScaleAnimation {
  fn as_scale_animation(Self) -> ScaleAnimation
}

///|
pub impl IsScaleAnimation for ScaleAnimation with fn as_scale_animation(self) {
  self
}

///|
pub extend ScaleAnimation with IsScaleAnimation::{as_scale_animation}

///|
pub impl IsAnimation for ScaleAnimation with fn as_animation(self) {
  Animation::from_jobject(self.0)
}

///|
pub extend ScaleAnimation with IsAnimation::{as_animation}

///|
pub impl @JavaLang.IsCloneable for ScaleAnimation with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend ScaleAnimation with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for ScaleAnimation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScaleAnimation with @JavaLang.IsObject::{as_object}

///|
let m_scale_animation__apply_transformation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/ScaleAnimation", b"applyTransformation", b"(FLandroid/view/animation/Transformation;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/ScaleAnimation#applyTransformation(float,%20android.view.animation.Transformation)>
pub fn[T : IsTransformation] ScaleAnimation::apply_transformation(
  self : ScaleAnimation,
  interpolated_time : Float,
  t : T,
) -> Unit {
  let args = m_scale_animation__apply_transformation.borrow_args(2)
  args.set_f32(0, interpolated_time)
  let held1 = t.as_transformation().as_jobject()
  args.set_obj(1, held1)
  m_scale_animation__apply_transformation.invoke_void(self.0, args)
  m_scale_animation__apply_transformation.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_scale_animation__initialize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/ScaleAnimation", b"initialize", b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/ScaleAnimation#initialize(int,%20int,%20int,%20int)>
pub fn ScaleAnimation::initialize(
  self : ScaleAnimation,
  width : Int32,
  height : Int32,
  parent_width : Int32,
  parent_height : Int32,
) -> Unit {
  m_scale_animation__initialize.invoke_void_i32_i32_i32_i32(
    self.0,
    width,
    height,
    parent_width,
    parent_height,
  )
}

///|
let m_scale_animation__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/ScaleAnimation", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/ScaleAnimation#ScaleAnimation(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ScaleAnimation::new(
  context : T0,
  attrs : T1,
) -> ScaleAnimation {
  let args = m_scale_animation__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_scale_animation__new.invoke_new(args)
  m_scale_animation__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ScaleAnimation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScaleAnimation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scale_animation__new_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/ScaleAnimation", b"<init>", b"(FFFF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/ScaleAnimation#ScaleAnimation(float,%20float,%20float,%20float)>
pub fn ScaleAnimation::new_float_float_float_float(
  from_x : Float,
  to_x : Float,
  from_y : Float,
  to_y : Float,
) -> ScaleAnimation {
  let args = m_scale_animation__new_float_float_float_float.borrow_args(4)
  args.set_f32(0, from_x)
  args.set_f32(1, to_x)
  args.set_f32(2, from_y)
  args.set_f32(3, to_y)
  let made = m_scale_animation__new_float_float_float_float.invoke_new(args)
  m_scale_animation__new_float_float_float_float.release_args()
  match made {
    Some(obj) => ScaleAnimation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScaleAnimation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scale_animation__new_float_float_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/ScaleAnimation", b"<init>", b"(FFFFFF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/ScaleAnimation#ScaleAnimation(float,%20float,%20float,%20float,%20float,%20float)>
pub fn ScaleAnimation::new_float_float_float_float_float_float(
  from_x : Float,
  to_x : Float,
  from_y : Float,
  to_y : Float,
  pivot_x : Float,
  pivot_y : Float,
) -> ScaleAnimation {
  let args = m_scale_animation__new_float_float_float_float_float_float.borrow_args(
    6,
  )
  args.set_f32(0, from_x)
  args.set_f32(1, to_x)
  args.set_f32(2, from_y)
  args.set_f32(3, to_y)
  args.set_f32(4, pivot_x)
  args.set_f32(5, pivot_y)
  let made = m_scale_animation__new_float_float_float_float_float_float.invoke_new(
    args,
  )
  m_scale_animation__new_float_float_float_float_float_float.release_args()
  match made {
    Some(obj) => ScaleAnimation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScaleAnimation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scale_animation__new_float_float_float_float_int_float_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/ScaleAnimation", b"<init>", b"(FFFFIFIF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/ScaleAnimation#ScaleAnimation(float,%20float,%20float,%20float,%20int,%20float,%20int,%20float)>
pub fn ScaleAnimation::new_float_float_float_float_int_float_int_float(
  from_x : Float,
  to_x : Float,
  from_y : Float,
  to_y : Float,
  pivot_x_type : Int32,
  pivot_x_value : Float,
  pivot_y_type : Int32,
  pivot_y_value : Float,
) -> ScaleAnimation {
  let args = m_scale_animation__new_float_float_float_float_int_float_int_float.borrow_args(
    8,
  )
  args.set_f32(0, from_x)
  args.set_f32(1, to_x)
  args.set_f32(2, from_y)
  args.set_f32(3, to_y)
  args.set_i32(4, pivot_x_type)
  args.set_f32(5, pivot_x_value)
  args.set_i32(6, pivot_y_type)
  args.set_f32(7, pivot_y_value)
  let made = m_scale_animation__new_float_float_float_float_int_float_int_float.invoke_new(
    args,
  )
  m_scale_animation__new_float_float_float_float_int_float_int_float.release_args()
  match made {
    Some(obj) => ScaleAnimation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScaleAnimation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ScaleAnimation::cast(
  obj : T,
) -> ScaleAnimation? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#clone()>
pub fn ScaleAnimation::clone(
  self : ScaleAnimation,
) -> Animation? raise @JniRuntime.JniError {
  self.as_animation().clone()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#reset()>
pub fn ScaleAnimation::reset(self : ScaleAnimation) -> Unit {
  self.as_animation().reset()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#cancel()>
pub fn ScaleAnimation::cancel(self : ScaleAnimation) -> Unit {
  self.as_animation().cancel()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#isInitialized()>
pub fn ScaleAnimation::is_initialized(self : ScaleAnimation) -> Bool {
  self.as_animation().is_initialized()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setInterpolator(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ScaleAnimation::set_interpolator_context_int(
  self : ScaleAnimation,
  context : T,
  res_id : Int32,
) -> Unit {
  self.as_animation().set_interpolator_context_int(context, res_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setInterpolator(android.view.animation.Interpolator)>
pub fn[T : IsInterpolator] ScaleAnimation::set_interpolator(
  self : ScaleAnimation,
  i : T,
) -> Unit {
  self.as_animation().set_interpolator(i)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setStartOffset(long)>
pub fn ScaleAnimation::set_start_offset(
  self : ScaleAnimation,
  start_offset : Int64,
) -> Unit {
  self.as_animation().set_start_offset(start_offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setDuration(long)>
pub fn ScaleAnimation::set_duration(
  self : ScaleAnimation,
  duration_millis : Int64,
) -> Unit {
  self.as_animation().set_duration(duration_millis)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#restrictDuration(long)>
pub fn ScaleAnimation::restrict_duration(
  self : ScaleAnimation,
  duration_millis : Int64,
) -> Unit {
  self.as_animation().restrict_duration(duration_millis)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#scaleCurrentDuration(float)>
pub fn ScaleAnimation::scale_current_duration(
  self : ScaleAnimation,
  scale : Float,
) -> Unit {
  self.as_animation().scale_current_duration(scale)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setStartTime(long)>
pub fn ScaleAnimation::set_start_time(
  self : ScaleAnimation,
  start_time_millis : Int64,
) -> Unit {
  self.as_animation().set_start_time(start_time_millis)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#start()>
pub fn ScaleAnimation::start(self : ScaleAnimation) -> Unit {
  self.as_animation().start()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#startNow()>
pub fn ScaleAnimation::start_now(self : ScaleAnimation) -> Unit {
  self.as_animation().start_now()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setRepeatMode(int)>
pub fn ScaleAnimation::set_repeat_mode(
  self : ScaleAnimation,
  repeat_mode : Int32,
) -> Unit {
  self.as_animation().set_repeat_mode(repeat_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setRepeatCount(int)>
pub fn ScaleAnimation::set_repeat_count(
  self : ScaleAnimation,
  repeat_count : Int32,
) -> Unit {
  self.as_animation().set_repeat_count(repeat_count)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#isFillEnabled()>
pub fn ScaleAnimation::is_fill_enabled(self : ScaleAnimation) -> Bool {
  self.as_animation().is_fill_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setFillEnabled(boolean)>
pub fn ScaleAnimation::set_fill_enabled(
  self : ScaleAnimation,
  fill_enabled : Bool,
) -> Unit {
  self.as_animation().set_fill_enabled(fill_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setFillBefore(boolean)>
pub fn ScaleAnimation::set_fill_before(
  self : ScaleAnimation,
  fill_before : Bool,
) -> Unit {
  self.as_animation().set_fill_before(fill_before)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setFillAfter(boolean)>
pub fn ScaleAnimation::set_fill_after(
  self : ScaleAnimation,
  fill_after : Bool,
) -> Unit {
  self.as_animation().set_fill_after(fill_after)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setZAdjustment(int)>
pub fn ScaleAnimation::set_z_adjustment(
  self : ScaleAnimation,
  z_adjustment : Int32,
) -> Unit {
  self.as_animation().set_z_adjustment(z_adjustment)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setBackgroundColor(int)>
pub fn ScaleAnimation::set_background_color(
  self : ScaleAnimation,
  bg : Int32,
) -> Unit {
  self.as_animation().set_background_color(bg)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getScaleFactor()>
pub fn ScaleAnimation::scale_factor(self : ScaleAnimation) -> Float {
  self.as_animation().scale_factor()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setDetachWallpaper(boolean)>
pub fn ScaleAnimation::set_detach_wallpaper(
  self : ScaleAnimation,
  detach_wallpaper : Bool,
) -> Unit {
  self.as_animation().set_detach_wallpaper(detach_wallpaper)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setShowBackdrop(boolean)>
pub fn ScaleAnimation::set_show_backdrop(
  self : ScaleAnimation,
  show_backdrop : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_animation().set_show_backdrop(show_backdrop)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setBackdropColor(int)>
pub fn ScaleAnimation::set_backdrop_color(
  self : ScaleAnimation,
  backdrop_color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_animation().set_backdrop_color(backdrop_color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getInterpolator()>
pub fn ScaleAnimation::interpolator(self : ScaleAnimation) -> Interpolator? {
  self.as_animation().interpolator()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getStartTime()>
pub fn ScaleAnimation::start_time(self : ScaleAnimation) -> Int64 {
  self.as_animation().start_time()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getDuration()>
pub fn ScaleAnimation::duration(self : ScaleAnimation) -> Int64 {
  self.as_animation().duration()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getStartOffset()>
pub fn ScaleAnimation::start_offset(self : ScaleAnimation) -> Int64 {
  self.as_animation().start_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getRepeatMode()>
pub fn ScaleAnimation::repeat_mode(self : ScaleAnimation) -> Int32 {
  self.as_animation().repeat_mode()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getRepeatCount()>
pub fn ScaleAnimation::repeat_count(self : ScaleAnimation) -> Int32 {
  self.as_animation().repeat_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getFillBefore()>
pub fn ScaleAnimation::fill_before(self : ScaleAnimation) -> Bool {
  self.as_animation().fill_before()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getFillAfter()>
pub fn ScaleAnimation::fill_after(self : ScaleAnimation) -> Bool {
  self.as_animation().fill_after()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getZAdjustment()>
pub fn ScaleAnimation::z_adjustment(self : ScaleAnimation) -> Int32 {
  self.as_animation().z_adjustment()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getBackgroundColor()>
pub fn ScaleAnimation::background_color(self : ScaleAnimation) -> Int32 {
  self.as_animation().background_color()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getDetachWallpaper()>
pub fn ScaleAnimation::detach_wallpaper(self : ScaleAnimation) -> Bool {
  self.as_animation().detach_wallpaper()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getShowBackdrop()>
pub fn ScaleAnimation::show_backdrop(
  self : ScaleAnimation,
) -> Bool raise @JniRuntime.JniError {
  self.as_animation().show_backdrop()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getBackdropColor()>
pub fn ScaleAnimation::backdrop_color(
  self : ScaleAnimation,
) -> Int32 raise @JniRuntime.JniError {
  self.as_animation().backdrop_color()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#willChangeTransformationMatrix()>
pub fn ScaleAnimation::will_change_transformation_matrix(
  self : ScaleAnimation,
) -> Bool {
  self.as_animation().will_change_transformation_matrix()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#willChangeBounds()>
pub fn ScaleAnimation::will_change_bounds(self : ScaleAnimation) -> Bool {
  self.as_animation().will_change_bounds()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setAnimationListener(android.view.animation.Animation.AnimationListener)>
pub fn[T : IsAnimation_AnimationListener] ScaleAnimation::set_animation_listener(
  self : ScaleAnimation,
  listener : T,
) -> Unit {
  self.as_animation().set_animation_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#ensureInterpolator()>
pub fn ScaleAnimation::ensure_interpolator(self : ScaleAnimation) -> Unit {
  self.as_animation().ensure_interpolator()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#computeDurationHint()>
pub fn ScaleAnimation::compute_duration_hint(self : ScaleAnimation) -> Int64 {
  self.as_animation().compute_duration_hint()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getTransformation(long,%20android.view.animation.Transformation)>
pub fn[T : IsTransformation] ScaleAnimation::get_transformation(
  self : ScaleAnimation,
  current_time : Int64,
  out_transformation : T,
) -> Bool {
  self.as_animation().get_transformation(current_time, out_transformation)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getTransformation(long,%20android.view.animation.Transformation,%20float)>
pub fn[T : IsTransformation] ScaleAnimation::get_transformation_float(
  self : ScaleAnimation,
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
pub fn ScaleAnimation::has_started(self : ScaleAnimation) -> Bool {
  self.as_animation().has_started()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#hasEnded()>
pub fn ScaleAnimation::has_ended(self : ScaleAnimation) -> Bool {
  self.as_animation().has_ended()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#resolveSize(int,%20float,%20int,%20int)>
pub fn ScaleAnimation::resolve_size(
  self : ScaleAnimation,
  type_ : Int32,
  value : Float,
  size : Int32,
  parent_size : Int32,
) -> Float {
  self.as_animation().resolve_size(type_, value, size, parent_size)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#finalize()>
pub fn ScaleAnimation::finalize(
  self : ScaleAnimation,
) -> Unit raise @JniRuntime.JniError {
  self.as_animation().finalize()
}
