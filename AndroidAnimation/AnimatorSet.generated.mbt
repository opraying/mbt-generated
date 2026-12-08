///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet>
/// java: android.animation.AnimatorSet
pub struct AnimatorSet(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimatorSet with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimatorSet with fn from_jobject(obj) {
  AnimatorSet(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimatorSet with fn static_class_name() {
  Some(b"android/animation/AnimatorSet")
}

///|
pub impl Eq for AnimatorSet with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnimatorSet with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimatorSet with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimatorSet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimatorSet with Eq::{equal, not_equal}

///|
pub extend AnimatorSet with Hash::{hash_combine, hash}

///|
pub extend AnimatorSet with Show::{output, to_string}

///|
pub impl @debug.Debug for AnimatorSet with fn to_repr(self) {
  @debug.Repr::opaque_("AnimatorSet", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AnimatorSet with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimatorSet {
  fn as_animator_set(Self) -> AnimatorSet
}

///|
pub impl IsAnimatorSet for AnimatorSet with fn as_animator_set(self) {
  self
}

///|
pub extend AnimatorSet with IsAnimatorSet::{as_animator_set}

///|
pub impl IsAnimator for AnimatorSet with fn as_animator(self) {
  Animator::from_jobject(self.0)
}

///|
pub extend AnimatorSet with IsAnimator::{as_animator}

///|
pub impl @JavaLang.IsCloneable for AnimatorSet with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend AnimatorSet with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for AnimatorSet with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimatorSet with @JavaLang.IsObject::{as_object}

///|
let m_animator_set__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"cancel", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#cancel()>
pub fn AnimatorSet::cancel(self : AnimatorSet) -> Unit {
  m_animator_set__cancel.invoke_void_0(self.0)
}

///|
let m_animator_set__child_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"getChildAnimations", b"()Ljava/util/ArrayList;",
  false,
)

///|
/// signature: ()Ljava/util/ArrayList<Landroid/animation/Animator;>;
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#getChildAnimations()>
pub fn AnimatorSet::child_animations(
  self : AnimatorSet,
) -> @JavaUtil.ArrayList[Animator]? {
  let value = m_animator_set__child_animations.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
let m_animator_set__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"clone", b"()Landroid/animation/AnimatorSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#clone()>
pub fn AnimatorSet::clone(self : AnimatorSet) -> AnimatorSet? {
  let value = m_animator_set__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AnimatorSet::from_jobject(obj))
  }
}

///|
let m_animator_set__current_play_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"getCurrentPlayTime", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#getCurrentPlayTime()>
pub fn AnimatorSet::current_play_time(self : AnimatorSet) -> Int64 {
  let value = m_animator_set__current_play_time.invoke_i64_0(self.0)
  value
}

///|
let m_animator_set__duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"getDuration", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#getDuration()>
pub fn AnimatorSet::duration(self : AnimatorSet) -> Int64 {
  let value = m_animator_set__duration.invoke_i64_0(self.0)
  value
}

///|
let m_animator_set__end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"end", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#end()>
pub fn AnimatorSet::end(self : AnimatorSet) -> Unit {
  m_animator_set__end.invoke_void_0(self.0)
}

///|
let m_animator_set__interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"getInterpolator", b"()Landroid/animation/TimeInterpolator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#getInterpolator()>
pub fn AnimatorSet::interpolator(self : AnimatorSet) -> TimeInterpolator? {
  let value = m_animator_set__interpolator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TimeInterpolator::from_jobject(obj))
  }
}

///|
let m_animator_set__is_running : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"isRunning", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#isRunning()>
pub fn AnimatorSet::is_running(self : AnimatorSet) -> Bool {
  let value = m_animator_set__is_running.invoke_bool_0(self.0)
  value
}

///|
let m_animator_set__is_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"isStarted", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#isStarted()>
pub fn AnimatorSet::is_started(self : AnimatorSet) -> Bool {
  let value = m_animator_set__is_started.invoke_bool_0(self.0)
  value
}

///|
let m_animator_set__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#AnimatorSet()>
pub fn AnimatorSet::new() -> AnimatorSet {
  let made = m_animator_set__new.invoke_new_0()
  match made {
    Some(obj) => AnimatorSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnimatorSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_animator_set__pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"pause", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#pause()>
pub fn AnimatorSet::pause(self : AnimatorSet) -> Unit {
  m_animator_set__pause.invoke_void_0(self.0)
}

///|
let m_animator_set__play : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"play", b"(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#play(android.animation.Animator)>
pub fn[T : IsAnimator] AnimatorSet::play(
  self : AnimatorSet,
  anim : T,
) -> AnimatorSet_Builder? {
  let value = m_animator_set__play.invoke_obj_obj(
    self.0,
    anim.as_animator().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(AnimatorSet_Builder::from_jobject(obj))
  }
}

///|
let m_animator_set__play_sequentially : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"playSequentially", b"(Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/animation/Animator;>;)V
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#playSequentially(java.util.List)>
pub fn[T : @JavaUtil.IsList] AnimatorSet::play_sequentially(
  self : AnimatorSet,
  items : T,
) -> Unit {
  m_animator_set__play_sequentially.invoke_void_obj(
    self.0,
    items.as_list().as_jobject(),
  )
}

///|
let m_animator_set__play_sequentially_array_animator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"playSequentially", b"([Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#playSequentially(android.animation.Animator[])>
pub fn AnimatorSet::play_sequentially_array_animator(
  self : AnimatorSet,
  items : @JniRuntime.JObjectArray[Animator],
) -> Unit {
  m_animator_set__play_sequentially_array_animator.invoke_void_obj(
    self.0,
    items.as_jobject(),
  )
}

///|
let m_animator_set__play_together : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"playTogether", b"(Ljava/util/Collection;)V",
  false,
)

///|
/// signature: (Ljava/util/Collection<Landroid/animation/Animator;>;)V
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#playTogether(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] AnimatorSet::play_together(
  self : AnimatorSet,
  items : T,
) -> Unit {
  m_animator_set__play_together.invoke_void_obj(
    self.0,
    items.as_collection().as_jobject(),
  )
}

///|
let m_animator_set__play_together_array_animator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"playTogether", b"([Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#playTogether(android.animation.Animator[])>
pub fn AnimatorSet::play_together_array_animator(
  self : AnimatorSet,
  items : @JniRuntime.JObjectArray[Animator],
) -> Unit {
  m_animator_set__play_together_array_animator.invoke_void_obj(
    self.0,
    items.as_jobject(),
  )
}

///|
let m_animator_set__resume_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"resume", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#resume()>
pub fn AnimatorSet::resume_(self : AnimatorSet) -> Unit {
  m_animator_set__resume_.invoke_void_0(self.0)
}

///|
let m_animator_set__reverse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"reverse", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#reverse()>
pub fn AnimatorSet::reverse(self : AnimatorSet) -> Unit {
  m_animator_set__reverse.invoke_void_0(self.0)
}

///|
let m_animator_set__set_current_play_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"setCurrentPlayTime", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#setCurrentPlayTime(long)>
pub fn AnimatorSet::set_current_play_time(
  self : AnimatorSet,
  play_time : Int64,
) -> Unit {
  m_animator_set__set_current_play_time.invoke_void_i64(self.0, play_time)
}

///|
let m_animator_set__set_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"setDuration", b"(J)Landroid/animation/AnimatorSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#setDuration(long)>
pub fn AnimatorSet::set_duration(
  self : AnimatorSet,
  duration : Int64,
) -> AnimatorSet? {
  let value = m_animator_set__set_duration.invoke_obj_i64(self.0, duration)
  match value {
    None => None
    Some(obj) => Some(AnimatorSet::from_jobject(obj))
  }
}

///|
let m_animator_set__set_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"setInterpolator", b"(Landroid/animation/TimeInterpolator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#setInterpolator(android.animation.TimeInterpolator)>
pub fn[T : IsTimeInterpolator] AnimatorSet::set_interpolator(
  self : AnimatorSet,
  interpolator : T,
) -> Unit {
  m_animator_set__set_interpolator.invoke_void_obj(
    self.0,
    interpolator.as_time_interpolator().as_jobject(),
  )
}

///|
let m_animator_set__set_start_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"setStartDelay", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#setStartDelay(long)>
pub fn AnimatorSet::set_start_delay(
  self : AnimatorSet,
  start_delay : Int64,
) -> Unit {
  m_animator_set__set_start_delay.invoke_void_i64(self.0, start_delay)
}

///|
let m_animator_set__set_target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"setTarget", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#setTarget(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AnimatorSet::set_target(
  self : AnimatorSet,
  target : T,
) -> Unit {
  m_animator_set__set_target.invoke_void_obj(
    self.0,
    target.as_object().as_jobject(),
  )
}

///|
let m_animator_set__setup_end_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"setupEndValues", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#setupEndValues()>
pub fn AnimatorSet::setup_end_values(self : AnimatorSet) -> Unit {
  m_animator_set__setup_end_values.invoke_void_0(self.0)
}

///|
let m_animator_set__setup_start_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"setupStartValues", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#setupStartValues()>
pub fn AnimatorSet::setup_start_values(self : AnimatorSet) -> Unit {
  m_animator_set__setup_start_values.invoke_void_0(self.0)
}

///|
let m_animator_set__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"start", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#start()>
pub fn AnimatorSet::start(self : AnimatorSet) -> Unit {
  m_animator_set__start.invoke_void_0(self.0)
}

///|
let m_animator_set__start_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"getStartDelay", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#getStartDelay()>
pub fn AnimatorSet::start_delay(self : AnimatorSet) -> Int64 {
  let value = m_animator_set__start_delay.invoke_i64_0(self.0)
  value
}

///|
let m_animator_set__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#toString()>
pub fn AnimatorSet::to_string_(self : AnimatorSet) -> String? {
  let value = m_animator_set__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_animator_set__total_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet", b"getTotalDuration", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet#getTotalDuration()>
pub fn AnimatorSet::total_duration(self : AnimatorSet) -> Int64 {
  let value = m_animator_set__total_duration.invoke_i64_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimatorSet::cast(obj : T) -> AnimatorSet? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#isPaused()>
pub fn AnimatorSet::is_paused(self : AnimatorSet) -> Bool {
  self.as_animator().is_paused()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#addListener(android.animation.Animator.AnimatorListener)>
pub fn[T : IsAnimator_AnimatorListener] AnimatorSet::add_listener(
  self : AnimatorSet,
  listener : T,
) -> Unit {
  self.as_animator().add_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#removeListener(android.animation.Animator.AnimatorListener)>
pub fn[T : IsAnimator_AnimatorListener] AnimatorSet::remove_listener(
  self : AnimatorSet,
  listener : T,
) -> Unit {
  self.as_animator().remove_listener(listener)
}

///|
/// signature: ()Ljava/util/ArrayList<Landroid/animation/Animator$AnimatorListener;>;
/// Docs: <https://developer.android.com/reference/android/animation/Animator#getListeners()>
pub fn AnimatorSet::listeners(
  self : AnimatorSet,
) -> @JavaUtil.ArrayList[Animator_AnimatorListener]? {
  self.as_animator().listeners()
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#addPauseListener(android.animation.Animator.AnimatorPauseListener)>
pub fn[T : IsAnimator_AnimatorPauseListener] AnimatorSet::add_pause_listener(
  self : AnimatorSet,
  listener : T,
) -> Unit {
  self.as_animator().add_pause_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#removePauseListener(android.animation.Animator.AnimatorPauseListener)>
pub fn[T : IsAnimator_AnimatorPauseListener] AnimatorSet::remove_pause_listener(
  self : AnimatorSet,
  listener : T,
) -> Unit {
  self.as_animator().remove_pause_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator#removeAllListeners()>
pub fn AnimatorSet::remove_all_listeners(self : AnimatorSet) -> Unit {
  self.as_animator().remove_all_listeners()
}
