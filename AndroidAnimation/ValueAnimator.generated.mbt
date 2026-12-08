///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator>
/// java: android.animation.ValueAnimator
pub struct ValueAnimator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ValueAnimator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ValueAnimator with fn from_jobject(obj) {
  ValueAnimator(obj)
}

///|
pub impl @JniRuntime.JavaObject for ValueAnimator with fn static_class_name() {
  Some(b"android/animation/ValueAnimator")
}

///|
pub impl Eq for ValueAnimator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ValueAnimator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ValueAnimator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ValueAnimator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ValueAnimator with Eq::{equal, not_equal}

///|
pub extend ValueAnimator with Hash::{hash_combine, hash}

///|
pub extend ValueAnimator with Show::{output, to_string}

///|
pub impl @debug.Debug for ValueAnimator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ValueAnimator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ValueAnimator with @debug.Debug::{to_repr}

///|
pub(open) trait IsValueAnimator {
  fn as_value_animator(Self) -> ValueAnimator
}

///|
pub impl IsValueAnimator for ValueAnimator with fn as_value_animator(self) {
  self
}

///|
pub extend ValueAnimator with IsValueAnimator::{as_value_animator}

///|
pub impl IsAnimator for ValueAnimator with fn as_animator(self) {
  Animator::from_jobject(self.0)
}

///|
pub extend ValueAnimator with IsAnimator::{as_animator}

///|
pub impl @JavaLang.IsCloneable for ValueAnimator with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend ValueAnimator with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for ValueAnimator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ValueAnimator with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#INFINITE>
pub const ValueAnimator_INFINITE : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#RESTART>
pub const ValueAnimator_RESTART : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#REVERSE>
pub const ValueAnimator_REVERSE : Int32 = 2

///|
let m_value_animator__add_update_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"addUpdateListener", b"(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#addUpdateListener(android.animation.ValueAnimator.AnimatorUpdateListener)>
pub fn[T : IsValueAnimator_AnimatorUpdateListener] ValueAnimator::add_update_listener(
  self : ValueAnimator,
  listener : T,
) -> Unit {
  m_value_animator__add_update_listener.invoke_void_obj(
    self.0,
    listener.as_value_animator_animator_update_listener().as_jobject(),
  )
}

///|
let m_value_animator__animated_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"getAnimatedFraction", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getAnimatedFraction()>
pub fn ValueAnimator::animated_fraction(self : ValueAnimator) -> Float {
  let value = m_value_animator__animated_fraction.invoke_f32_0(self.0)
  value
}

///|
let m_value_animator__animated_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"getAnimatedValue", b"()Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getAnimatedValue()>
pub fn ValueAnimator::animated_value(self : ValueAnimator) -> @JavaLang.Object? {
  let value = m_value_animator__animated_value.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_value_animator__are_animators_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"areAnimatorsEnabled", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#areAnimatorsEnabled()>
pub fn ValueAnimator::are_animators_enabled() -> Bool {
  let value = m_value_animator__are_animators_enabled.invoke_static_bool_0()
  value
}

///|
let m_value_animator__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"cancel", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#cancel()>
pub fn ValueAnimator::cancel(self : ValueAnimator) -> Unit {
  m_value_animator__cancel.invoke_void_0(self.0)
}

///|
let m_value_animator__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"clone", b"()Landroid/animation/ValueAnimator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#clone()>
pub fn ValueAnimator::clone(self : ValueAnimator) -> ValueAnimator? {
  let value = m_value_animator__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ValueAnimator::from_jobject(obj))
  }
}

///|
let m_value_animator__current_play_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"getCurrentPlayTime", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getCurrentPlayTime()>
pub fn ValueAnimator::current_play_time(self : ValueAnimator) -> Int64 {
  let value = m_value_animator__current_play_time.invoke_i64_0(self.0)
  value
}

///|
let m_value_animator__duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"getDuration", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getDuration()>
pub fn ValueAnimator::duration(self : ValueAnimator) -> Int64 {
  let value = m_value_animator__duration.invoke_i64_0(self.0)
  value
}

///|
let m_value_animator__duration_scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"getDurationScale", b"()F", true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getDurationScale()>
pub fn ValueAnimator::duration_scale() -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_value_animator__duration_scale.invoke_static_f32_0()
  value
}

///|
pub fn ValueAnimator::duration_scale_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_value_animator__end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"end", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#end()>
pub fn ValueAnimator::end(self : ValueAnimator) -> Unit {
  m_value_animator__end.invoke_void_0(self.0)
}

///|
let m_value_animator__frame_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"getFrameDelay", b"()J", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getFrameDelay()>
pub fn ValueAnimator::frame_delay() -> Int64 {
  let value = m_value_animator__frame_delay.invoke_static_i64_0()
  value
}

///|
let m_value_animator__get_animated_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"getAnimatedValue", b"(Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getAnimatedValue(java.lang.String)>
pub fn ValueAnimator::get_animated_value(
  self : ValueAnimator,
  property_name : String,
) -> @JavaLang.Object? {
  let args = m_value_animator__get_animated_value.borrow_args(1)
  args.set_string(0, property_name)
  let value = m_value_animator__get_animated_value.invoke_obj(self.0, args)
  args.drop_locals()
  m_value_animator__get_animated_value.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_value_animator__interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"getInterpolator", b"()Landroid/animation/TimeInterpolator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getInterpolator()>
pub fn ValueAnimator::interpolator(self : ValueAnimator) -> TimeInterpolator? {
  let value = m_value_animator__interpolator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TimeInterpolator::from_jobject(obj))
  }
}

///|
let m_value_animator__is_running : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"isRunning", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#isRunning()>
pub fn ValueAnimator::is_running(self : ValueAnimator) -> Bool {
  let value = m_value_animator__is_running.invoke_bool_0(self.0)
  value
}

///|
let m_value_animator__is_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"isStarted", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#isStarted()>
pub fn ValueAnimator::is_started(self : ValueAnimator) -> Bool {
  let value = m_value_animator__is_started.invoke_bool_0(self.0)
  value
}

///|
let m_value_animator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#ValueAnimator()>
pub fn ValueAnimator::new() -> ValueAnimator {
  let made = m_value_animator__new.invoke_new_0()
  match made {
    Some(obj) => ValueAnimator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ValueAnimator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_value_animator__of_argb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"ofArgb", b"([I)Landroid/animation/ValueAnimator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#ofArgb(int[])>
pub fn ValueAnimator::of_argb(values : @JniRuntime.JIntArray) -> ValueAnimator? {
  let value = m_value_animator__of_argb.invoke_static_obj_obj(
    values.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ValueAnimator::from_jobject(obj))
  }
}

///|
let m_value_animator__of_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"ofFloat", b"([F)Landroid/animation/ValueAnimator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#ofFloat(float[])>
pub fn ValueAnimator::of_float(
  values : @JniRuntime.JFloatArray,
) -> ValueAnimator? {
  let value = m_value_animator__of_float.invoke_static_obj_obj(
    values.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ValueAnimator::from_jobject(obj))
  }
}

///|
let m_value_animator__of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"ofInt", b"([I)Landroid/animation/ValueAnimator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#ofInt(int[])>
pub fn ValueAnimator::of_int(values : @JniRuntime.JIntArray) -> ValueAnimator? {
  let value = m_value_animator__of_int.invoke_static_obj_obj(
    values.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ValueAnimator::from_jobject(obj))
  }
}

///|
let m_value_animator__of_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"ofObject", b"(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#ofObject(android.animation.TypeEvaluator,%20java.lang.Object[])>
pub fn[T : IsTypeEvaluator] ValueAnimator::of_object(
  evaluator : T,
  values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> ValueAnimator? {
  let args = m_value_animator__of_object.borrow_args(2)
  let held0 = evaluator.as_type_evaluator().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_jobject()
  args.set_obj(1, held1)
  let value = m_value_animator__of_object.invoke_static_obj(args)
  m_value_animator__of_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ValueAnimator::from_jobject(obj))
  }
}

///|
let m_value_animator__of_property_values_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"ofPropertyValuesHolder", b"([Landroid/animation/PropertyValuesHolder;)Landroid/animation/ValueAnimator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#ofPropertyValuesHolder(android.animation.PropertyValuesHolder[])>
pub fn ValueAnimator::of_property_values_holder(
  values : @JniRuntime.JObjectArray[PropertyValuesHolder],
) -> ValueAnimator? {
  let value = m_value_animator__of_property_values_holder.invoke_static_obj_obj(
    values.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ValueAnimator::from_jobject(obj))
  }
}

///|
let m_value_animator__pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"pause", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#pause()>
pub fn ValueAnimator::pause(self : ValueAnimator) -> Unit {
  m_value_animator__pause.invoke_void_0(self.0)
}

///|
let m_value_animator__register_duration_scale_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"registerDurationScaleChangeListener", b"(Landroid/animation/ValueAnimator$DurationScaleChangeListener;)Z",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#registerDurationScaleChangeListener(android.animation.ValueAnimator.DurationScaleChangeListener)>
pub fn[T : IsValueAnimator_DurationScaleChangeListener] ValueAnimator::register_duration_scale_change_listener(
  listener : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_value_animator__register_duration_scale_change_listener.invoke_static_bool_obj(
    listener.as_value_animator_duration_scale_change_listener().as_jobject(),
  )
  value
}

///|
pub fn ValueAnimator::register_duration_scale_change_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_value_animator__remove_all_update_listeners : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"removeAllUpdateListeners", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#removeAllUpdateListeners()>
pub fn ValueAnimator::remove_all_update_listeners(self : ValueAnimator) -> Unit {
  m_value_animator__remove_all_update_listeners.invoke_void_0(self.0)
}

///|
let m_value_animator__remove_update_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"removeUpdateListener", b"(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#removeUpdateListener(android.animation.ValueAnimator.AnimatorUpdateListener)>
pub fn[T : IsValueAnimator_AnimatorUpdateListener] ValueAnimator::remove_update_listener(
  self : ValueAnimator,
  listener : T,
) -> Unit {
  m_value_animator__remove_update_listener.invoke_void_obj(
    self.0,
    listener.as_value_animator_animator_update_listener().as_jobject(),
  )
}

///|
let m_value_animator__repeat_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"getRepeatCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getRepeatCount()>
pub fn ValueAnimator::repeat_count(self : ValueAnimator) -> Int32 {
  let value = m_value_animator__repeat_count.invoke_i32_0(self.0)
  value
}

///|
let m_value_animator__repeat_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"getRepeatMode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getRepeatMode()>
pub fn ValueAnimator::repeat_mode(self : ValueAnimator) -> Int32 {
  let value = m_value_animator__repeat_mode.invoke_i32_0(self.0)
  value
}

///|
let m_value_animator__resume_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"resume", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#resume()>
pub fn ValueAnimator::resume_(self : ValueAnimator) -> Unit {
  m_value_animator__resume_.invoke_void_0(self.0)
}

///|
let m_value_animator__reverse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"reverse", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#reverse()>
pub fn ValueAnimator::reverse(self : ValueAnimator) -> Unit {
  m_value_animator__reverse.invoke_void_0(self.0)
}

///|
let m_value_animator__set_current_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"setCurrentFraction", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setCurrentFraction(float)>
pub fn ValueAnimator::set_current_fraction(
  self : ValueAnimator,
  fraction : Float,
) -> Unit {
  m_value_animator__set_current_fraction.invoke_void_f32(self.0, fraction)
}

///|
let m_value_animator__set_current_play_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"setCurrentPlayTime", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setCurrentPlayTime(long)>
pub fn ValueAnimator::set_current_play_time(
  self : ValueAnimator,
  play_time : Int64,
) -> Unit {
  m_value_animator__set_current_play_time.invoke_void_i64(self.0, play_time)
}

///|
let m_value_animator__set_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"setDuration", b"(J)Landroid/animation/ValueAnimator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setDuration(long)>
pub fn ValueAnimator::set_duration(
  self : ValueAnimator,
  duration : Int64,
) -> ValueAnimator? {
  let value = m_value_animator__set_duration.invoke_obj_i64(self.0, duration)
  match value {
    None => None
    Some(obj) => Some(ValueAnimator::from_jobject(obj))
  }
}

///|
let m_value_animator__set_evaluator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"setEvaluator", b"(Landroid/animation/TypeEvaluator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setEvaluator(android.animation.TypeEvaluator)>
pub fn[T : IsTypeEvaluator] ValueAnimator::set_evaluator(
  self : ValueAnimator,
  value : T,
) -> Unit {
  m_value_animator__set_evaluator.invoke_void_obj(
    self.0,
    value.as_type_evaluator().as_jobject(),
  )
}

///|
let m_value_animator__set_float_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"setFloatValues", b"([F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setFloatValues(float[])>
pub fn ValueAnimator::set_float_values(
  self : ValueAnimator,
  values : @JniRuntime.JFloatArray,
) -> Unit {
  m_value_animator__set_float_values.invoke_void_obj(
    self.0,
    values.as_jobject(),
  )
}

///|
let m_value_animator__set_frame_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"setFrameDelay", b"(J)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setFrameDelay(long)>
pub fn ValueAnimator::set_frame_delay(frame_delay : Int64) -> Unit {
  let args = m_value_animator__set_frame_delay.borrow_args(1)
  args.set_i64(0, frame_delay)
  m_value_animator__set_frame_delay.invoke_static_void(args)
  m_value_animator__set_frame_delay.release_args()
}

///|
let m_value_animator__set_int_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"setIntValues", b"([I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setIntValues(int[])>
pub fn ValueAnimator::set_int_values(
  self : ValueAnimator,
  values : @JniRuntime.JIntArray,
) -> Unit {
  m_value_animator__set_int_values.invoke_void_obj(self.0, values.as_jobject())
}

///|
let m_value_animator__set_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"setInterpolator", b"(Landroid/animation/TimeInterpolator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setInterpolator(android.animation.TimeInterpolator)>
pub fn[T : IsTimeInterpolator] ValueAnimator::set_interpolator(
  self : ValueAnimator,
  value : T,
) -> Unit {
  m_value_animator__set_interpolator.invoke_void_obj(
    self.0,
    value.as_time_interpolator().as_jobject(),
  )
}

///|
let m_value_animator__set_object_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"setObjectValues", b"([Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setObjectValues(java.lang.Object[])>
pub fn ValueAnimator::set_object_values(
  self : ValueAnimator,
  values : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Unit {
  m_value_animator__set_object_values.invoke_void_obj(
    self.0,
    values.as_jobject(),
  )
}

///|
let m_value_animator__set_repeat_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"setRepeatCount", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setRepeatCount(int)>
pub fn ValueAnimator::set_repeat_count(
  self : ValueAnimator,
  value : Int32,
) -> Unit {
  m_value_animator__set_repeat_count.invoke_void_i32(self.0, value)
}

///|
let m_value_animator__set_repeat_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"setRepeatMode", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setRepeatMode(int)>
pub fn ValueAnimator::set_repeat_mode(
  self : ValueAnimator,
  value : Int32,
) -> Unit {
  m_value_animator__set_repeat_mode.invoke_void_i32(self.0, value)
}

///|
let m_value_animator__set_start_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"setStartDelay", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setStartDelay(long)>
pub fn ValueAnimator::set_start_delay(
  self : ValueAnimator,
  start_delay : Int64,
) -> Unit {
  m_value_animator__set_start_delay.invoke_void_i64(self.0, start_delay)
}

///|
let m_value_animator__set_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"setValues", b"([Landroid/animation/PropertyValuesHolder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#setValues(android.animation.PropertyValuesHolder[])>
pub fn ValueAnimator::set_values(
  self : ValueAnimator,
  values : @JniRuntime.JObjectArray[PropertyValuesHolder],
) -> Unit {
  m_value_animator__set_values.invoke_void_obj(self.0, values.as_jobject())
}

///|
let m_value_animator__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"start", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#start()>
pub fn ValueAnimator::start(self : ValueAnimator) -> Unit {
  m_value_animator__start.invoke_void_0(self.0)
}

///|
let m_value_animator__start_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"getStartDelay", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getStartDelay()>
pub fn ValueAnimator::start_delay(self : ValueAnimator) -> Int64 {
  let value = m_value_animator__start_delay.invoke_i64_0(self.0)
  value
}

///|
let m_value_animator__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#toString()>
pub fn ValueAnimator::to_string_(self : ValueAnimator) -> String? {
  let value = m_value_animator__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_value_animator__total_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"getTotalDuration", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getTotalDuration()>
pub fn ValueAnimator::total_duration(self : ValueAnimator) -> Int64 {
  let value = m_value_animator__total_duration.invoke_i64_0(self.0)
  value
}

///|
let m_value_animator__unregister_duration_scale_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"unregisterDurationScaleChangeListener", b"(Landroid/animation/ValueAnimator$DurationScaleChangeListener;)Z",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#unregisterDurationScaleChangeListener(android.animation.ValueAnimator.DurationScaleChangeListener)>
pub fn[T : IsValueAnimator_DurationScaleChangeListener] ValueAnimator::unregister_duration_scale_change_listener(
  listener : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_value_animator__unregister_duration_scale_change_listener.invoke_static_bool_obj(
    listener.as_value_animator_duration_scale_change_listener().as_jobject(),
  )
  value
}

///|
pub fn ValueAnimator::unregister_duration_scale_change_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_value_animator__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator", b"getValues", b"()[Landroid/animation/PropertyValuesHolder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator#getValues()>
pub fn ValueAnimator::values(
  self : ValueAnimator,
) -> @JniRuntime.JObjectArray[PropertyValuesHolder]? {
  let value = m_value_animator__values.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ValueAnimator::cast(
  obj : T,
) -> ValueAnimator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#isPaused()>
pub fn ValueAnimator::is_paused(self : ValueAnimator) -> Bool {
  self.as_animator().is_paused()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#addListener(android.animation.Animator.AnimatorListener)>
pub fn[T : IsAnimator_AnimatorListener] ValueAnimator::add_listener(
  self : ValueAnimator,
  listener : T,
) -> Unit {
  self.as_animator().add_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#removeListener(android.animation.Animator.AnimatorListener)>
pub fn[T : IsAnimator_AnimatorListener] ValueAnimator::remove_listener(
  self : ValueAnimator,
  listener : T,
) -> Unit {
  self.as_animator().remove_listener(listener)
}

///|
/// signature: ()Ljava/util/ArrayList<Landroid/animation/Animator$AnimatorListener;>;
/// Docs: <https://developer.android.com/reference/android/animation/Animator#getListeners()>
pub fn ValueAnimator::listeners(
  self : ValueAnimator,
) -> @JavaUtil.ArrayList[Animator_AnimatorListener]? {
  self.as_animator().listeners()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#addPauseListener(android.animation.Animator.AnimatorPauseListener)>
pub fn[T : IsAnimator_AnimatorPauseListener] ValueAnimator::add_pause_listener(
  self : ValueAnimator,
  listener : T,
) -> Unit {
  self.as_animator().add_pause_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#removePauseListener(android.animation.Animator.AnimatorPauseListener)>
pub fn[T : IsAnimator_AnimatorPauseListener] ValueAnimator::remove_pause_listener(
  self : ValueAnimator,
  listener : T,
) -> Unit {
  self.as_animator().remove_pause_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#removeAllListeners()>
pub fn ValueAnimator::remove_all_listeners(self : ValueAnimator) -> Unit {
  self.as_animator().remove_all_listeners()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#setupStartValues()>
pub fn ValueAnimator::setup_start_values(self : ValueAnimator) -> Unit {
  self.as_animator().setup_start_values()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#setupEndValues()>
pub fn ValueAnimator::setup_end_values(self : ValueAnimator) -> Unit {
  self.as_animator().setup_end_values()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#setTarget(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ValueAnimator::set_target(
  self : ValueAnimator,
  target : T?,
) -> Unit {
  self.as_animator().set_target(target)
}
