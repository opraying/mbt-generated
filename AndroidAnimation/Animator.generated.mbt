///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator>
/// java: android.animation.Animator
pub struct Animator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Animator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Animator with fn from_jobject(obj) {
  Animator(obj)
}

///|
pub impl @JniRuntime.JavaObject for Animator with fn static_class_name() {
  Some(b"android/animation/Animator")
}

///|
pub impl Eq for Animator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Animator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Animator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Animator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Animator with Eq::{equal, not_equal}

///|
pub extend Animator with Hash::{hash_combine, hash}

///|
pub extend Animator with Show::{output, to_string}

///|
pub impl @debug.Debug for Animator with fn to_repr(self) {
  @debug.Repr::opaque_("Animator", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Animator with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimator {
  fn as_animator(Self) -> Animator
}

///|
pub impl IsAnimator for Animator with fn as_animator(self) {
  self
}

///|
pub extend Animator with IsAnimator::{as_animator}

///|
pub impl @JavaLang.IsCloneable for Animator with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend Animator with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for Animator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Animator with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#DURATION_INFINITE>
pub const Animator_DURATION_INFINITE : Int64 = -1L

///|
let m_animator__add_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"addListener", b"(Landroid/animation/Animator$AnimatorListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#addListener(android.animation.Animator.AnimatorListener)>
pub fn[T : IsAnimator_AnimatorListener] Animator::add_listener(
  self : Animator,
  listener : T,
) -> Unit {
  m_animator__add_listener.invoke_void_obj(
    self.0,
    listener.as_animator_animator_listener().as_jobject(),
  )
}

///|
let m_animator__add_pause_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"addPauseListener", b"(Landroid/animation/Animator$AnimatorPauseListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#addPauseListener(android.animation.Animator.AnimatorPauseListener)>
pub fn[T : IsAnimator_AnimatorPauseListener] Animator::add_pause_listener(
  self : Animator,
  listener : T,
) -> Unit {
  m_animator__add_pause_listener.invoke_void_obj(
    self.0,
    listener.as_animator_animator_pause_listener().as_jobject(),
  )
}

///|
let m_animator__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"cancel", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#cancel()>
pub fn Animator::cancel(self : Animator) -> Unit {
  m_animator__cancel.invoke_void_0(self.0)
}

///|
let m_animator__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"clone", b"()Landroid/animation/Animator;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#clone()>
pub fn Animator::clone(self : Animator) -> Animator? {
  let value = m_animator__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Animator::from_jobject(obj))
  }
}

///|
let m_animator__duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"getDuration", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#getDuration()>
pub fn Animator::duration(self : Animator) -> Int64 {
  let value = m_animator__duration.invoke_i64_0(self.0)
  value
}

///|
let m_animator__end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"end", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#end()>
pub fn Animator::end(self : Animator) -> Unit {
  m_animator__end.invoke_void_0(self.0)
}

///|
let m_animator__interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"getInterpolator", b"()Landroid/animation/TimeInterpolator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#getInterpolator()>
pub fn Animator::interpolator(self : Animator) -> TimeInterpolator? {
  let value = m_animator__interpolator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TimeInterpolator::from_jobject(obj))
  }
}

///|
let m_animator__is_paused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"isPaused", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#isPaused()>
pub fn Animator::is_paused(self : Animator) -> Bool {
  let value = m_animator__is_paused.invoke_bool_0(self.0)
  value
}

///|
let m_animator__is_running : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"isRunning", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#isRunning()>
pub fn Animator::is_running(self : Animator) -> Bool {
  let value = m_animator__is_running.invoke_bool_0(self.0)
  value
}

///|
let m_animator__is_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"isStarted", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#isStarted()>
pub fn Animator::is_started(self : Animator) -> Bool {
  let value = m_animator__is_started.invoke_bool_0(self.0)
  value
}

///|
let m_animator__listeners : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"getListeners", b"()Ljava/util/ArrayList;", false,
)

///|
/// signature: ()Ljava/util/ArrayList<Landroid/animation/Animator$AnimatorListener;>;
/// Docs: <https://developer.android.com/reference/android/animation/Animator#getListeners()>
pub fn Animator::listeners(
  self : Animator,
) -> @JavaUtil.ArrayList[Animator_AnimatorListener]? {
  let value = m_animator__listeners.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
let m_animator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#Animator()>
pub fn Animator::new() -> Animator {
  let made = m_animator__new.invoke_new_0()
  match made {
    Some(obj) => Animator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Animator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_animator__pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"pause", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#pause()>
pub fn Animator::pause(self : Animator) -> Unit {
  m_animator__pause.invoke_void_0(self.0)
}

///|
let m_animator__remove_all_listeners : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"removeAllListeners", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#removeAllListeners()>
pub fn Animator::remove_all_listeners(self : Animator) -> Unit {
  m_animator__remove_all_listeners.invoke_void_0(self.0)
}

///|
let m_animator__remove_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"removeListener", b"(Landroid/animation/Animator$AnimatorListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#removeListener(android.animation.Animator.AnimatorListener)>
pub fn[T : IsAnimator_AnimatorListener] Animator::remove_listener(
  self : Animator,
  listener : T,
) -> Unit {
  m_animator__remove_listener.invoke_void_obj(
    self.0,
    listener.as_animator_animator_listener().as_jobject(),
  )
}

///|
let m_animator__remove_pause_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"removePauseListener", b"(Landroid/animation/Animator$AnimatorPauseListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#removePauseListener(android.animation.Animator.AnimatorPauseListener)>
pub fn[T : IsAnimator_AnimatorPauseListener] Animator::remove_pause_listener(
  self : Animator,
  listener : T,
) -> Unit {
  m_animator__remove_pause_listener.invoke_void_obj(
    self.0,
    listener.as_animator_animator_pause_listener().as_jobject(),
  )
}

///|
let m_animator__resume_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"resume", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#resume()>
pub fn Animator::resume_(self : Animator) -> Unit {
  m_animator__resume_.invoke_void_0(self.0)
}

///|
let m_animator__set_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"setDuration", b"(J)Landroid/animation/Animator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#setDuration(long)>
pub fn Animator::set_duration(self : Animator, arg0 : Int64) -> Animator? {
  let value = m_animator__set_duration.invoke_obj_i64(self.0, arg0)
  match value {
    None => None
    Some(obj) => Some(Animator::from_jobject(obj))
  }
}

///|
let m_animator__set_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"setInterpolator", b"(Landroid/animation/TimeInterpolator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#setInterpolator(android.animation.TimeInterpolator)>
pub fn[T : IsTimeInterpolator] Animator::set_interpolator(
  self : Animator,
  interpolator : T,
) -> Unit {
  m_animator__set_interpolator.invoke_void_obj(
    self.0,
    interpolator.as_time_interpolator().as_jobject(),
  )
}

///|
let m_animator__set_start_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"setStartDelay", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#setStartDelay(long)>
pub fn Animator::set_start_delay(self : Animator, start_delay : Int64) -> Unit {
  m_animator__set_start_delay.invoke_void_i64(self.0, start_delay)
}

///|
let m_animator__set_target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"setTarget", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#setTarget(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Animator::set_target(
  self : Animator,
  target : T?,
) -> Unit {
  let held0 = match target {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  m_animator__set_target.invoke_void_obj(self.0, held0)
}

///|
let m_animator__setup_end_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"setupEndValues", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#setupEndValues()>
pub fn Animator::setup_end_values(self : Animator) -> Unit {
  m_animator__setup_end_values.invoke_void_0(self.0)
}

///|
let m_animator__setup_start_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"setupStartValues", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#setupStartValues()>
pub fn Animator::setup_start_values(self : Animator) -> Unit {
  m_animator__setup_start_values.invoke_void_0(self.0)
}

///|
let m_animator__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"start", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#start()>
pub fn Animator::start(self : Animator) -> Unit {
  m_animator__start.invoke_void_0(self.0)
}

///|
let m_animator__start_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"getStartDelay", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#getStartDelay()>
pub fn Animator::start_delay(self : Animator) -> Int64 {
  let value = m_animator__start_delay.invoke_i64_0(self.0)
  value
}

///|
let m_animator__total_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator", b"getTotalDuration", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#getTotalDuration()>
pub fn Animator::total_duration(self : Animator) -> Int64 {
  let value = m_animator__total_duration.invoke_i64_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Animator::cast(obj : T) -> Animator? {
  @JniRuntime.cast(obj.as_jobject())
}
