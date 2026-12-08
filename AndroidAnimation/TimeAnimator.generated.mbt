///|
/// Docs: <https://developer.android.com/reference/android/animation/TimeAnimator>
/// java: android.animation.TimeAnimator
pub struct TimeAnimator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeAnimator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeAnimator with fn from_jobject(obj) {
  TimeAnimator(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeAnimator with fn static_class_name() {
  Some(b"android/animation/TimeAnimator")
}

///|
pub impl Eq for TimeAnimator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeAnimator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeAnimator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeAnimator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeAnimator with Eq::{equal, not_equal}

///|
pub extend TimeAnimator with Hash::{hash_combine, hash}

///|
pub extend TimeAnimator with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeAnimator with fn to_repr(self) {
  @debug.Repr::opaque_("TimeAnimator", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TimeAnimator with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeAnimator {
  fn as_time_animator(Self) -> TimeAnimator
}

///|
pub impl IsTimeAnimator for TimeAnimator with fn as_time_animator(self) {
  self
}

///|
pub extend TimeAnimator with IsTimeAnimator::{as_time_animator}

///|
pub impl IsAnimator for TimeAnimator with fn as_animator(self) {
  Animator::from_jobject(self.0)
}

///|
pub extend TimeAnimator with IsAnimator::{as_animator}

///|
pub impl IsValueAnimator for TimeAnimator with fn as_value_animator(self) {
  ValueAnimator::from_jobject(self.0)
}

///|
pub extend TimeAnimator with IsValueAnimator::{as_value_animator}

///|
pub impl @JavaLang.IsCloneable for TimeAnimator with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend TimeAnimator with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for TimeAnimator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeAnimator with @JavaLang.IsObject::{as_object}

///|
let m_time_animator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/TimeAnimator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/TimeAnimator#TimeAnimator()>
pub fn TimeAnimator::new() -> TimeAnimator {
  let made = m_time_animator__new.invoke_new_0()
  match made {
    Some(obj) => TimeAnimator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimeAnimator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_time_animator__set_current_play_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/TimeAnimator", b"setCurrentPlayTime", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/TimeAnimator#setCurrentPlayTime(long)>
pub fn TimeAnimator::set_current_play_time(
  self : TimeAnimator,
  play_time : Int64,
) -> Unit {
  m_time_animator__set_current_play_time.invoke_void_i64(self.0, play_time)
}

///|
let m_time_animator__set_time_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/TimeAnimator", b"setTimeListener", b"(Landroid/animation/TimeAnimator$TimeListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/TimeAnimator#setTimeListener(android.animation.TimeAnimator.TimeListener)>
pub fn[T : IsTimeAnimator_TimeListener] TimeAnimator::set_time_listener(
  self : TimeAnimator,
  listener : T,
) -> Unit {
  m_time_animator__set_time_listener.invoke_void_obj(
    self.0,
    listener.as_time_animator_time_listener().as_jobject(),
  )
}

///|
let m_time_animator__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/TimeAnimator", b"start", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/TimeAnimator#start()>
pub fn TimeAnimator::start(self : TimeAnimator) -> Unit {
  m_time_animator__start.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeAnimator::cast(obj : T) -> TimeAnimator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setIntValues(int[])>
pub fn TimeAnimator::set_int_values(
  self : TimeAnimator,
  values : @JniRuntime.JIntArray,
) -> Unit {
  self.as_value_animator().set_int_values(values)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setFloatValues(float[])>
pub fn TimeAnimator::set_float_values(
  self : TimeAnimator,
  values : @JniRuntime.JFloatArray,
) -> Unit {
  self.as_value_animator().set_float_values(values)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setObjectValues(java.lang.Object[])>
pub fn TimeAnimator::set_object_values(
  self : TimeAnimator,
  values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Unit {
  self.as_value_animator().set_object_values(values)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setValues(android.animation.PropertyValuesHolder[])>
pub fn TimeAnimator::set_values(
  self : TimeAnimator,
  values : @JniRuntime.JObjectArray[PropertyValuesHolder],
) -> Unit {
  self.as_value_animator().set_values(values)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getValues()>
pub fn TimeAnimator::values(
  self : TimeAnimator,
) -> @JniRuntime.JObjectArray[PropertyValuesHolder]? {
  self.as_value_animator().values()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setDuration(long)>
pub fn TimeAnimator::set_duration(
  self : TimeAnimator,
  duration : Int64,
) -> ValueAnimator? {
  self.as_value_animator().set_duration(duration)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getDuration()>
pub fn TimeAnimator::duration(self : TimeAnimator) -> Int64 {
  self.as_value_animator().duration()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getTotalDuration()>
pub fn TimeAnimator::total_duration(self : TimeAnimator) -> Int64 {
  self.as_value_animator().total_duration()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setCurrentFraction(float)>
pub fn TimeAnimator::set_current_fraction(
  self : TimeAnimator,
  fraction : Float,
) -> Unit {
  self.as_value_animator().set_current_fraction(fraction)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getCurrentPlayTime()>
pub fn TimeAnimator::current_play_time(self : TimeAnimator) -> Int64 {
  self.as_value_animator().current_play_time()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getStartDelay()>
pub fn TimeAnimator::start_delay(self : TimeAnimator) -> Int64 {
  self.as_value_animator().start_delay()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setStartDelay(long)>
pub fn TimeAnimator::set_start_delay(
  self : TimeAnimator,
  start_delay : Int64,
) -> Unit {
  self.as_value_animator().set_start_delay(start_delay)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getAnimatedValue()>
pub fn TimeAnimator::animated_value(self : TimeAnimator) -> @JavaLang.Object? {
  self.as_value_animator().animated_value()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getAnimatedValue(java.lang.String)>
pub fn TimeAnimator::get_animated_value(
  self : TimeAnimator,
  property_name : String,
) -> @JavaLang.Object? {
  self.as_value_animator().get_animated_value(property_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setRepeatCount(int)>
pub fn TimeAnimator::set_repeat_count(
  self : TimeAnimator,
  value : Int32,
) -> Unit {
  self.as_value_animator().set_repeat_count(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getRepeatCount()>
pub fn TimeAnimator::repeat_count(self : TimeAnimator) -> Int32 {
  self.as_value_animator().repeat_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setRepeatMode(int)>
pub fn TimeAnimator::set_repeat_mode(
  self : TimeAnimator,
  value : Int32,
) -> Unit {
  self.as_value_animator().set_repeat_mode(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getRepeatMode()>
pub fn TimeAnimator::repeat_mode(self : TimeAnimator) -> Int32 {
  self.as_value_animator().repeat_mode()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#addUpdateListener(android.animation.ValueAnimator.AnimatorUpdateListener)>
pub fn[T : IsValueAnimator_AnimatorUpdateListener] TimeAnimator::add_update_listener(
  self : TimeAnimator,
  listener : T,
) -> Unit {
  self.as_value_animator().add_update_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#removeAllUpdateListeners()>
pub fn TimeAnimator::remove_all_update_listeners(self : TimeAnimator) -> Unit {
  self.as_value_animator().remove_all_update_listeners()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#removeUpdateListener(android.animation.ValueAnimator.AnimatorUpdateListener)>
pub fn[T : IsValueAnimator_AnimatorUpdateListener] TimeAnimator::remove_update_listener(
  self : TimeAnimator,
  listener : T,
) -> Unit {
  self.as_value_animator().remove_update_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setInterpolator(android.animation.TimeInterpolator)>
pub fn[T : IsTimeInterpolator] TimeAnimator::set_interpolator(
  self : TimeAnimator,
  value : T,
) -> Unit {
  self.as_value_animator().set_interpolator(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getInterpolator()>
pub fn TimeAnimator::interpolator(self : TimeAnimator) -> TimeInterpolator? {
  self.as_value_animator().interpolator()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setEvaluator(android.animation.TypeEvaluator)>
pub fn[T : IsTypeEvaluator] TimeAnimator::set_evaluator(
  self : TimeAnimator,
  value : T,
) -> Unit {
  self.as_value_animator().set_evaluator(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#cancel()>
pub fn TimeAnimator::cancel(self : TimeAnimator) -> Unit {
  self.as_value_animator().cancel()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#end()>
pub fn TimeAnimator::end(self : TimeAnimator) -> Unit {
  self.as_value_animator().end()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#resume()>
pub fn TimeAnimator::resume_(self : TimeAnimator) -> Unit {
  self.as_value_animator().resume_()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#pause()>
pub fn TimeAnimator::pause(self : TimeAnimator) -> Unit {
  self.as_value_animator().pause()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#isRunning()>
pub fn TimeAnimator::is_running(self : TimeAnimator) -> Bool {
  self.as_value_animator().is_running()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#isStarted()>
pub fn TimeAnimator::is_started(self : TimeAnimator) -> Bool {
  self.as_value_animator().is_started()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#reverse()>
pub fn TimeAnimator::reverse(self : TimeAnimator) -> Unit {
  self.as_value_animator().reverse()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getAnimatedFraction()>
pub fn TimeAnimator::animated_fraction(self : TimeAnimator) -> Float {
  self.as_value_animator().animated_fraction()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#clone()>
pub fn TimeAnimator::clone(self : TimeAnimator) -> ValueAnimator? {
  self.as_value_animator().clone()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#toString()>
pub fn TimeAnimator::to_string_(self : TimeAnimator) -> String? {
  self.as_value_animator().to_string_()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#isPaused()>
pub fn TimeAnimator::is_paused(self : TimeAnimator) -> Bool {
  self.as_animator().is_paused()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#addListener(android.animation.Animator.AnimatorListener)>
pub fn[T : IsAnimator_AnimatorListener] TimeAnimator::add_listener(
  self : TimeAnimator,
  listener : T,
) -> Unit {
  self.as_animator().add_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#removeListener(android.animation.Animator.AnimatorListener)>
pub fn[T : IsAnimator_AnimatorListener] TimeAnimator::remove_listener(
  self : TimeAnimator,
  listener : T,
) -> Unit {
  self.as_animator().remove_listener(listener)
}

///|
/// signature: ()Ljava/util/ArrayList<Landroid/animation/Animator$AnimatorListener;>;
/// Docs: <https://developer.android.com/reference/android/animation/Animator#getListeners()>
pub fn TimeAnimator::listeners(
  self : TimeAnimator,
) -> @JavaUtil.ArrayList[Animator_AnimatorListener]? {
  self.as_animator().listeners()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#addPauseListener(android.animation.Animator.AnimatorPauseListener)>
pub fn[T : IsAnimator_AnimatorPauseListener] TimeAnimator::add_pause_listener(
  self : TimeAnimator,
  listener : T,
) -> Unit {
  self.as_animator().add_pause_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#removePauseListener(android.animation.Animator.AnimatorPauseListener)>
pub fn[T : IsAnimator_AnimatorPauseListener] TimeAnimator::remove_pause_listener(
  self : TimeAnimator,
  listener : T,
) -> Unit {
  self.as_animator().remove_pause_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#removeAllListeners()>
pub fn TimeAnimator::remove_all_listeners(self : TimeAnimator) -> Unit {
  self.as_animator().remove_all_listeners()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#setupStartValues()>
pub fn TimeAnimator::setup_start_values(self : TimeAnimator) -> Unit {
  self.as_animator().setup_start_values()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#setupEndValues()>
pub fn TimeAnimator::setup_end_values(self : TimeAnimator) -> Unit {
  self.as_animator().setup_end_values()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#setTarget(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TimeAnimator::set_target(
  self : TimeAnimator,
  target : T?,
) -> Unit {
  self.as_animator().set_target(target)
}
