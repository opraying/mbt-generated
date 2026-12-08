///|
/// Docs: <https://developer.android.com/reference/android/view/animation/TranslateAnimation>
/// java: android.view.animation.TranslateAnimation
pub struct TranslateAnimation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TranslateAnimation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TranslateAnimation with fn from_jobject(obj) {
  TranslateAnimation(obj)
}

///|
pub impl @JniRuntime.JavaObject for TranslateAnimation with fn static_class_name() {
  Some(b"android/view/animation/TranslateAnimation")
}

///|
pub impl Eq for TranslateAnimation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TranslateAnimation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TranslateAnimation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TranslateAnimation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TranslateAnimation with Eq::{equal, not_equal}

///|
pub extend TranslateAnimation with Hash::{hash_combine, hash}

///|
pub extend TranslateAnimation with Show::{output, to_string}

///|
pub impl @debug.Debug for TranslateAnimation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TranslateAnimation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TranslateAnimation with @debug.Debug::{to_repr}

///|
pub(open) trait IsTranslateAnimation {
  fn as_translate_animation(Self) -> TranslateAnimation
}

///|
pub impl IsTranslateAnimation for TranslateAnimation with fn as_translate_animation(
  self,
) {
  self
}

///|
pub extend TranslateAnimation with IsTranslateAnimation::{
  as_translate_animation,
}

///|
pub impl IsAnimation for TranslateAnimation with fn as_animation(self) {
  Animation::from_jobject(self.0)
}

///|
pub extend TranslateAnimation with IsAnimation::{as_animation}

///|
pub impl @JavaLang.IsCloneable for TranslateAnimation with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend TranslateAnimation with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for TranslateAnimation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TranslateAnimation with @JavaLang.IsObject::{as_object}

///|
let m_translate_animation__apply_transformation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/TranslateAnimation", b"applyTransformation", b"(FLandroid/view/animation/Transformation;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/TranslateAnimation#applyTransformation(float,%20android.view.animation.Transformation)>
pub fn[T : IsTransformation] TranslateAnimation::apply_transformation(
  self : TranslateAnimation,
  interpolated_time : Float,
  t : T,
) -> Unit {
  let args = m_translate_animation__apply_transformation.borrow_args(2)
  args.set_f32(0, interpolated_time)
  let held1 = t.as_transformation().as_jobject()
  args.set_obj(1, held1)
  m_translate_animation__apply_transformation.invoke_void(self.0, args)
  m_translate_animation__apply_transformation.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_translate_animation__initialize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/TranslateAnimation", b"initialize", b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/TranslateAnimation#initialize(int,%20int,%20int,%20int)>
pub fn TranslateAnimation::initialize(
  self : TranslateAnimation,
  width : Int32,
  height : Int32,
  parent_width : Int32,
  parent_height : Int32,
) -> Unit {
  m_translate_animation__initialize.invoke_void_i32_i32_i32_i32(
    self.0,
    width,
    height,
    parent_width,
    parent_height,
  )
}

///|
let m_translate_animation__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/TranslateAnimation", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/TranslateAnimation#TranslateAnimation(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] TranslateAnimation::new(
  context : T0,
  attrs : T1,
) -> TranslateAnimation {
  let args = m_translate_animation__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_translate_animation__new.invoke_new(args)
  m_translate_animation__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TranslateAnimation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TranslateAnimation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_translate_animation__new_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/TranslateAnimation", b"<init>", b"(FFFF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/TranslateAnimation#TranslateAnimation(float,%20float,%20float,%20float)>
pub fn TranslateAnimation::new_float_float_float_float(
  from_x_delta : Float,
  to_x_delta : Float,
  from_y_delta : Float,
  to_y_delta : Float,
) -> TranslateAnimation {
  let args = m_translate_animation__new_float_float_float_float.borrow_args(4)
  args.set_f32(0, from_x_delta)
  args.set_f32(1, to_x_delta)
  args.set_f32(2, from_y_delta)
  args.set_f32(3, to_y_delta)
  let made = m_translate_animation__new_float_float_float_float.invoke_new(args)
  m_translate_animation__new_float_float_float_float.release_args()
  match made {
    Some(obj) => TranslateAnimation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TranslateAnimation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_translate_animation__new_int_float_int_float_int_float_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/TranslateAnimation", b"<init>", b"(IFIFIFIF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/TranslateAnimation#TranslateAnimation(int,%20float,%20int,%20float,%20int,%20float,%20int,%20float)>
pub fn TranslateAnimation::new_int_float_int_float_int_float_int_float(
  from_x_type : Int32,
  from_x_value : Float,
  to_x_type : Int32,
  to_x_value : Float,
  from_y_type : Int32,
  from_y_value : Float,
  to_y_type : Int32,
  to_y_value : Float,
) -> TranslateAnimation {
  let args = m_translate_animation__new_int_float_int_float_int_float_int_float.borrow_args(
    8,
  )
  args.set_i32(0, from_x_type)
  args.set_f32(1, from_x_value)
  args.set_i32(2, to_x_type)
  args.set_f32(3, to_x_value)
  args.set_i32(4, from_y_type)
  args.set_f32(5, from_y_value)
  args.set_i32(6, to_y_type)
  args.set_f32(7, to_y_value)
  let made = m_translate_animation__new_int_float_int_float_int_float_int_float.invoke_new(
    args,
  )
  m_translate_animation__new_int_float_int_float_int_float_int_float.release_args()
  match made {
    Some(obj) => TranslateAnimation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TranslateAnimation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TranslateAnimation::cast(
  obj : T,
) -> TranslateAnimation? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#clone()>
pub fn TranslateAnimation::clone(
  self : TranslateAnimation,
) -> Animation? raise @JniRuntime.JniError {
  self.as_animation().clone()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#reset()>
pub fn TranslateAnimation::reset(self : TranslateAnimation) -> Unit {
  self.as_animation().reset()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#cancel()>
pub fn TranslateAnimation::cancel(self : TranslateAnimation) -> Unit {
  self.as_animation().cancel()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#isInitialized()>
pub fn TranslateAnimation::is_initialized(self : TranslateAnimation) -> Bool {
  self.as_animation().is_initialized()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setInterpolator(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] TranslateAnimation::set_interpolator_context_int(
  self : TranslateAnimation,
  context : T,
  res_id : Int32,
) -> Unit {
  self.as_animation().set_interpolator_context_int(context, res_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setInterpolator(android.view.animation.Interpolator)>
pub fn[T : IsInterpolator] TranslateAnimation::set_interpolator(
  self : TranslateAnimation,
  i : T,
) -> Unit {
  self.as_animation().set_interpolator(i)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setStartOffset(long)>
pub fn TranslateAnimation::set_start_offset(
  self : TranslateAnimation,
  start_offset : Int64,
) -> Unit {
  self.as_animation().set_start_offset(start_offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setDuration(long)>
pub fn TranslateAnimation::set_duration(
  self : TranslateAnimation,
  duration_millis : Int64,
) -> Unit {
  self.as_animation().set_duration(duration_millis)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#restrictDuration(long)>
pub fn TranslateAnimation::restrict_duration(
  self : TranslateAnimation,
  duration_millis : Int64,
) -> Unit {
  self.as_animation().restrict_duration(duration_millis)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#scaleCurrentDuration(float)>
pub fn TranslateAnimation::scale_current_duration(
  self : TranslateAnimation,
  scale : Float,
) -> Unit {
  self.as_animation().scale_current_duration(scale)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setStartTime(long)>
pub fn TranslateAnimation::set_start_time(
  self : TranslateAnimation,
  start_time_millis : Int64,
) -> Unit {
  self.as_animation().set_start_time(start_time_millis)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#start()>
pub fn TranslateAnimation::start(self : TranslateAnimation) -> Unit {
  self.as_animation().start()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#startNow()>
pub fn TranslateAnimation::start_now(self : TranslateAnimation) -> Unit {
  self.as_animation().start_now()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setRepeatMode(int)>
pub fn TranslateAnimation::set_repeat_mode(
  self : TranslateAnimation,
  repeat_mode : Int32,
) -> Unit {
  self.as_animation().set_repeat_mode(repeat_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setRepeatCount(int)>
pub fn TranslateAnimation::set_repeat_count(
  self : TranslateAnimation,
  repeat_count : Int32,
) -> Unit {
  self.as_animation().set_repeat_count(repeat_count)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#isFillEnabled()>
pub fn TranslateAnimation::is_fill_enabled(self : TranslateAnimation) -> Bool {
  self.as_animation().is_fill_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setFillEnabled(boolean)>
pub fn TranslateAnimation::set_fill_enabled(
  self : TranslateAnimation,
  fill_enabled : Bool,
) -> Unit {
  self.as_animation().set_fill_enabled(fill_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setFillBefore(boolean)>
pub fn TranslateAnimation::set_fill_before(
  self : TranslateAnimation,
  fill_before : Bool,
) -> Unit {
  self.as_animation().set_fill_before(fill_before)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setFillAfter(boolean)>
pub fn TranslateAnimation::set_fill_after(
  self : TranslateAnimation,
  fill_after : Bool,
) -> Unit {
  self.as_animation().set_fill_after(fill_after)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setZAdjustment(int)>
pub fn TranslateAnimation::set_z_adjustment(
  self : TranslateAnimation,
  z_adjustment : Int32,
) -> Unit {
  self.as_animation().set_z_adjustment(z_adjustment)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setBackgroundColor(int)>
pub fn TranslateAnimation::set_background_color(
  self : TranslateAnimation,
  bg : Int32,
) -> Unit {
  self.as_animation().set_background_color(bg)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getScaleFactor()>
pub fn TranslateAnimation::scale_factor(self : TranslateAnimation) -> Float {
  self.as_animation().scale_factor()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setDetachWallpaper(boolean)>
pub fn TranslateAnimation::set_detach_wallpaper(
  self : TranslateAnimation,
  detach_wallpaper : Bool,
) -> Unit {
  self.as_animation().set_detach_wallpaper(detach_wallpaper)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setShowBackdrop(boolean)>
pub fn TranslateAnimation::set_show_backdrop(
  self : TranslateAnimation,
  show_backdrop : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_animation().set_show_backdrop(show_backdrop)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setBackdropColor(int)>
pub fn TranslateAnimation::set_backdrop_color(
  self : TranslateAnimation,
  backdrop_color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_animation().set_backdrop_color(backdrop_color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getInterpolator()>
pub fn TranslateAnimation::interpolator(
  self : TranslateAnimation,
) -> Interpolator? {
  self.as_animation().interpolator()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getStartTime()>
pub fn TranslateAnimation::start_time(self : TranslateAnimation) -> Int64 {
  self.as_animation().start_time()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getDuration()>
pub fn TranslateAnimation::duration(self : TranslateAnimation) -> Int64 {
  self.as_animation().duration()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getStartOffset()>
pub fn TranslateAnimation::start_offset(self : TranslateAnimation) -> Int64 {
  self.as_animation().start_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getRepeatMode()>
pub fn TranslateAnimation::repeat_mode(self : TranslateAnimation) -> Int32 {
  self.as_animation().repeat_mode()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getRepeatCount()>
pub fn TranslateAnimation::repeat_count(self : TranslateAnimation) -> Int32 {
  self.as_animation().repeat_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getFillBefore()>
pub fn TranslateAnimation::fill_before(self : TranslateAnimation) -> Bool {
  self.as_animation().fill_before()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getFillAfter()>
pub fn TranslateAnimation::fill_after(self : TranslateAnimation) -> Bool {
  self.as_animation().fill_after()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getZAdjustment()>
pub fn TranslateAnimation::z_adjustment(self : TranslateAnimation) -> Int32 {
  self.as_animation().z_adjustment()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getBackgroundColor()>
pub fn TranslateAnimation::background_color(self : TranslateAnimation) -> Int32 {
  self.as_animation().background_color()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getDetachWallpaper()>
pub fn TranslateAnimation::detach_wallpaper(self : TranslateAnimation) -> Bool {
  self.as_animation().detach_wallpaper()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getShowBackdrop()>
pub fn TranslateAnimation::show_backdrop(
  self : TranslateAnimation,
) -> Bool raise @JniRuntime.JniError {
  self.as_animation().show_backdrop()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getBackdropColor()>
pub fn TranslateAnimation::backdrop_color(
  self : TranslateAnimation,
) -> Int32 raise @JniRuntime.JniError {
  self.as_animation().backdrop_color()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#willChangeTransformationMatrix()>
pub fn TranslateAnimation::will_change_transformation_matrix(
  self : TranslateAnimation,
) -> Bool {
  self.as_animation().will_change_transformation_matrix()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#willChangeBounds()>
pub fn TranslateAnimation::will_change_bounds(
  self : TranslateAnimation,
) -> Bool {
  self.as_animation().will_change_bounds()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#setAnimationListener(android.view.animation.Animation.AnimationListener)>
pub fn[T : IsAnimation_AnimationListener] TranslateAnimation::set_animation_listener(
  self : TranslateAnimation,
  listener : T,
) -> Unit {
  self.as_animation().set_animation_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#ensureInterpolator()>
pub fn TranslateAnimation::ensure_interpolator(
  self : TranslateAnimation,
) -> Unit {
  self.as_animation().ensure_interpolator()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#computeDurationHint()>
pub fn TranslateAnimation::compute_duration_hint(
  self : TranslateAnimation,
) -> Int64 {
  self.as_animation().compute_duration_hint()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getTransformation(long,%20android.view.animation.Transformation)>
pub fn[T : IsTransformation] TranslateAnimation::get_transformation(
  self : TranslateAnimation,
  current_time : Int64,
  out_transformation : T,
) -> Bool {
  self.as_animation().get_transformation(current_time, out_transformation)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#getTransformation(long,%20android.view.animation.Transformation,%20float)>
pub fn[T : IsTransformation] TranslateAnimation::get_transformation_float(
  self : TranslateAnimation,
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
pub fn TranslateAnimation::has_started(self : TranslateAnimation) -> Bool {
  self.as_animation().has_started()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#hasEnded()>
pub fn TranslateAnimation::has_ended(self : TranslateAnimation) -> Bool {
  self.as_animation().has_ended()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#resolveSize(int,%20float,%20int,%20int)>
pub fn TranslateAnimation::resolve_size(
  self : TranslateAnimation,
  type_ : Int32,
  value : Float,
  size : Int32,
  parent_size : Int32,
) -> Float {
  self.as_animation().resolve_size(type_, value, size, parent_size)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation#finalize()>
pub fn TranslateAnimation::finalize(
  self : TranslateAnimation,
) -> Unit raise @JniRuntime.JniError {
  self.as_animation().finalize()
}
